"""Read-only guard for SaaSFactory's checker agents (finding H5).

Called by checker-readonly.sh as a PreToolUse hook. Reads the hook input JSON
on stdin. For the Reviewer, Auditor and Security agents (identified by the
agent_type field Claude Code sets, never by the agent):

- tools that can write (Write, Edit, PowerShell, Monitor, REPL, ...) are refused;
- a shell command is allowed only if every part of it is on a read-only
  ALLOW-LIST (git reads, test and lint runners, gh reads, file viewers). Anything
  the guard does not understand is refused. This is the opposite of the
  existing hooks, which look for bad words and let everything else through
  (finding H1): here, a trick spelling just isn't on the list.

Exit codes: 0 = no objection (normal permission rules then apply; nothing is
auto-approved), 2 = refused (reason printed on stdout), 3 = input not JSON.
"""
import json
import re
import sys

CHECKERS = {"reviewer", "auditor", "security"}
SHELL_CHECKERS = {"reviewer", "auditor"}          # Security has no shell at all
READ_TOOLS = {"Read", "Grep", "Glob", "WebFetch", "WebSearch", "SubagentHandback",
              "LSP", "ToolSearch", "TodoWrite"}


class Bad(Exception):
    pass


def role_of(agent_type):
    name = str(agent_type or "").split(":")[-1].strip().lower()   # plugin-scoped: saasfactory:reviewer
    return name if name in CHECKERS else None


# ---------------------------------------------------------------- lexer
def lex(cmd):
    """Split a command into words, operators and redirections, like a POSIX
    shell would, refusing every construct that could run or expand something
    hidden: $..., backticks, (...), unquoted wildcards, more than one line,
    background &, here-documents."""
    toks, cur, i, n = [], None, 0, len(cmd)

    def flush():
        nonlocal cur
        if cur is not None:
            toks.append(("w", cur))
            cur = None

    while i < n:
        c = cmd[i]
        if c == "'":
            j = cmd.find("'", i + 1)
            if j < 0:
                raise Bad("unclosed quote")
            cur = (cur or "") + cmd[i + 1:j]
            i = j + 1
        elif c == '"':
            j, buf = i + 1, ""
            while j < n and cmd[j] != '"':
                if cmd[j] in "$`":
                    raise Bad("shell expansion ($ or backtick) inside double quotes")
                if cmd[j] == "\\" and j + 1 < n and cmd[j + 1] in '"\\$`':
                    buf += cmd[j + 1]
                    j += 2
                    continue
                if cmd[j] in "\r\n":
                    raise Bad("more than one line")
                buf += cmd[j]
                j += 1
            if j >= n:
                raise Bad("unclosed quote")
            cur = (cur or "") + buf
            i = j + 1
        elif c == "\\":
            if i + 1 >= n or cmd[i + 1] in "\r\n":
                raise Bad("line continuation")
            cur = (cur or "") + cmd[i + 1]
            i += 2
        elif c in " \t":
            flush()
            i += 1
        elif c in "\r\n":
            raise Bad("more than one line")
        elif c in "$`":
            raise Bad("shell expansion ($ or backtick)")
        elif c in "()":
            raise Bad("subshell or process substitution")
        elif c in "*?[":
            raise Bad("unquoted wildcard (quote it, or use the Glob tool)")
        elif c == "#" and cur is None:
            raise Bad("shell comment")
        elif c in "<>":
            fd = cur if (cur is not None and cur.isdigit()) else None
            if fd is not None:
                cur = None
            else:
                flush()
            op = c
            i += 1
            while i < n and cmd[i] in "<>&|":
                op += cmd[i]
                i += 1
            toks.append(("r", (fd or "", op)))
        elif c == "&":
            flush()
            if cmd[i:i + 2] == "&&":
                toks.append(("op", "&&"))
                i += 2
            elif cmd[i:i + 2] == "&>":
                op = "&>>" if cmd[i:i + 3] == "&>>" else "&>"
                toks.append(("r", ("", op)))
                i += len(op)
            else:
                raise Bad("running in the background (&)")
        elif c == "|":
            flush()
            if cmd[i:i + 2] == "||":
                toks.append(("op", "||"))
                i += 2
            elif cmd[i:i + 2] == "|&":
                raise Bad("|& pipe")
            else:
                toks.append(("op", "|"))
                i += 1
        elif c == ";":
            flush()
            toks.append(("op", ";"))
            i += 1
        else:
            cur = (cur or "") + c
            i += 1
    flush()
    return toks


def segments(cmd):
    """Return the list of simple commands (lists of words). Only harmless
    redirections are accepted: output thrown away (>/dev/null, 2>/dev/null,
    &>/dev/null) or stderr joined to stdout (2>&1)."""
    segs, words, toks, k = [], [], lex(cmd), 0
    while k < len(toks):
        kind, val = toks[k]
        if kind == "w":
            words.append(val)
        elif kind == "op":
            if not words:
                raise Bad("empty command")
            segs.append(words)
            words = []
        else:
            fd, op = val
            if k + 1 >= len(toks) or toks[k + 1][0] != "w":
                raise Bad("redirection without a target")
            target = toks[k + 1][1]
            k += 1
            harmless = (op in (">", ">>", "&>", "&>>") and fd in ("", "1", "2") and target == "/dev/null") \
                or (op == ">&" and (fd, target) in (("2", "1"), ("1", "2")))
            if not harmless:
                raise Bad("writing to a file with a redirection (only >/dev/null and 2>&1 are allowed)")
        k += 1
    if not words:
        raise Bad("empty command")
    segs.append(words)
    return segs


# ---------------------------------------------------------------- rules
def flag_in(args, names):
    """True if any argument is one of names, or name=..., or a short flag
    with its value attached (-ofile)."""
    for a in args:
        for f in names:
            if a == f or a.startswith(f + "="):
                return a
            if len(f) == 2 and f[0] == "-" and f[1] != "-" and a.startswith(f) and not a.startswith("--"):
                return a
    return None


RUNNER_WRITE_FLAGS = ["--fix", "--fix-type", "--write", "-w", "-u", "--update", "--updateSnapshot",
                      "--update-snapshots", "--output", "--outputFile", "--output-file", "-o",
                      "--outDir", "--outFile", "--watch", "--watchAll", "--ui", "--init"]


def no_runner_writes(args, what):
    a = flag_in(args, RUNNER_WRITE_FLAGS)
    if a:
        raise Bad(f"'{a}' makes {what} write or change files")


GIT_READ = {"status", "diff", "log", "show", "blame", "annotate", "ls-files", "ls-tree", "rev-parse",
            "cat-file", "grep", "shortlog", "describe", "merge-base", "rev-list", "show-ref",
            "for-each-ref", "name-rev", "whatchanged", "range-diff", "diff-tree", "diff-index",
            "diff-files", "check-ignore", "check-attr", "count-objects", "show-branch", "cherry"}
GIT_GLOBAL_OK = {"--no-pager", "-P", "--no-optional-locks", "--literal-pathspecs"}


def check_git(w):
    i = 1
    while i < len(w) and w[i].startswith("-"):
        if w[i] == "-C":
            if i + 1 >= len(w):
                raise Bad("git -C without a folder")
            i += 2
        elif w[i] in GIT_GLOBAL_OK:
            i += 1
        else:
            raise Bad(f"git option '{w[i]}' (only -C <folder> and --no-pager are allowed before the subcommand)")
    if i >= len(w):
        raise Bad("git with no subcommand")
    sub, args = w[i], w[i + 1:]
    bad = flag_in(args, ["--output", "--ext-diff", "--open-files-in-pager"])
    if bad:
        raise Bad(f"git '{bad}' writes a file or runs another program")
    if sub in GIT_READ:
        if sub == "grep" and flag_in(args, ["-O"]):
            raise Bad("git grep -O runs another program")
        return
    if sub == "branch" and set(args) <= {"--list", "-l", "-a", "--all", "-r", "--remotes", "-v", "-vv",
                                         "--verbose", "--show-current", "--no-color"}:
        return
    if sub == "remote" and (set(args) <= {"-v", "--verbose"} or args[:1] in (["show"], ["get-url"])):
        return
    tag_writes = {"-d", "--delete", "-a", "--annotate", "-s", "--sign", "-u", "--local-user", "-f",
                  "--force", "-m", "--message", "-F", "--file", "-e", "--edit"}
    if sub == "tag" and (not args or args[0] in ("-l", "--list")) and not (set(args) & tag_writes):
        return
    if sub in ("stash",) and args[:1] in (["list"], ["show"]):
        return
    if sub == "worktree" and args[:1] == ["list"]:
        return
    if sub == "config":
        writes = {"--unset", "--unset-all", "--add", "--replace-all", "--rename-section", "--remove-section",
                  "--edit", "-e", "set", "unset", "rename-section", "remove-section", "edit"}
        reads = {"--get", "--get-all", "--get-regexp", "--get-urlmatch", "--list", "-l"}
        if not (set(args) & writes) and (set(args) & reads or args[:1] in (["get"], ["list"])):
            return
    raise Bad(f"'git {sub}{' ' + ' '.join(args) if args else ''}' is not a read-only git command")


GH_READ = {("pr", "view"), ("pr", "diff"), ("pr", "checks"), ("pr", "list"), ("pr", "status"),
           ("run", "view"), ("run", "list"), ("auth", "status"), ("repo", "view"), ("issue", "view"),
           ("issue", "list"), ("release", "list"), ("release", "view"), ("workflow", "list"),
           ("workflow", "view")}


def check_gh(w, role):
    if len(w) < 2:
        raise Bad("gh with no command")
    if w[1] == "api":
        bad = flag_in(w[2:], ["-X", "--method", "-f", "-F", "--field", "--raw-field", "--input"])
        if bad:
            raise Bad(f"gh api '{bad}' sends a change to GitHub (only reads are allowed)")
        return
    pair = tuple(w[1:3])
    if pair in GH_READ:
        return
    if pair == ("pr", "review"):
        if role != "reviewer":
            raise Bad("only the Reviewer submits pull-request reviews")
        args, k, verdicts, positional = w[3:], 0, 0, 0
        while k < len(args):
            a = args[k]
            if a in ("--approve", "-a", "--request-changes", "-r", "--comment", "-c"):
                verdicts += 1
            elif a in ("--body", "-b", "--body-file", "-F", "--repo", "-R"):
                k += 1
                if k >= len(args):
                    raise Bad(f"gh pr review {a} without a value")
            elif a.startswith(("--body=", "--body-file=", "--repo=")):
                pass
            elif a.startswith("-"):
                raise Bad(f"gh pr review option '{a}' is not allowed")
            else:
                positional += 1
            k += 1
        if verdicts != 1 or positional > 1:
            raise Bad("gh pr review needs exactly one of --approve, --request-changes or --comment")
        return
    raise Bad(f"'gh {' '.join(w[1:3])}' is not a read-only gh command")


SCRIPT_OK = re.compile(r"^(test|lint|typecheck|type-check|check|e2e|a11y|audit|format:check|prettier:check)(:[a-z0-9-]+)*$")
SCRIPT_WRITES = re.compile(r"fix|write|update|deploy|release|publish|migrate|seed|reset|push|install|clean")


def check_pkg(w):
    tool, args = w[0], w[1:]
    if not args:
        raise Bad(f"{tool} with no command")
    sub = args[0]
    if sub in ("test", "t"):
        rest = args[1:]
    elif sub in ("run", "run-script"):
        if len(args) < 2 or not SCRIPT_OK.match(args[1]) or SCRIPT_WRITES.search(args[1]):
            raise Bad(f"'{tool} run {args[1] if len(args) > 1 else ''}' is not a test, lint or type-check script")
        rest = args[2:]
    elif sub in ("ls", "list", "outdated"):
        return
    elif sub == "audit":
        if "fix" in args[1:] or flag_in(args[1:], ["--fix"]):
            raise Bad("audit fix changes the installed packages")
        return
    elif sub == "exec" and tool == "pnpm":
        return check_npx(["npx"] + args[1:], local_only=True)
    else:
        raise Bad(f"'{tool} {sub}' is not allowed for a checker (installing, publishing and running other scripts change things)")
    if rest and rest[0] != "--":
        if not set(rest) <= {"--silent", "-s", "--if-present"}:
            raise Bad(f"{tool} options before '--' are not allowed: {' '.join(rest)}")
    no_runner_writes(rest, "the test run")


def check_npx(w, local_only=False):
    """local_only: pnpm exec, which never downloads. Plain npx downloads and runs
    a missing package without asking when there's no terminal, so it must be
    told --no-install (standard 8: nothing third-party without a check)."""
    i = 1
    while i < len(w) and w[i].startswith("-"):
        if w[i] in ("--no-install", "--no"):
            local_only = True
            i += 1
        elif w[i] in ("--offline", "--prefer-offline"):
            i += 1
        else:
            raise Bad(f"npx option '{w[i]}' could download or run another package")
    if not local_only:
        raise Bad("use 'npx --no-install <tool>', so npx never downloads and runs a package from the internet")
    if i >= len(w):
        raise Bad("npx with no tool")
    tool, args = w[i], w[i + 1:]
    if tool == "tsc":
        if "--noEmit" not in args:
            raise Bad("tsc without --noEmit writes compiled files")
        bad = flag_in(args, ["-b", "--build", "-w", "--watch", "--generateTrace", "--tsBuildInfoFile",
                             "--incremental", "--init", "--outDir", "--outFile"])
        if bad:
            raise Bad(f"tsc '{bad}' writes files")
        return
    if tool == "vitest":
        if args[:1] != ["run"]:
            raise Bad("use 'npx vitest run' (plain vitest starts watch mode)")
        return no_runner_writes(args, "vitest")
    if tool == "jest":
        return no_runner_writes(args, "jest")
    if tool == "eslint":
        return no_runner_writes(args, "eslint")
    if tool == "prettier":
        if not ({"--check", "-c", "--list-different", "-l"} & set(args)):
            raise Bad("use prettier --check")
        return no_runner_writes(args, "prettier")
    if tool == "playwright":
        if args[:1] != ["test"]:
            raise Bad("only 'npx playwright test' is allowed")
        return no_runner_writes(args, "playwright")
    raise Bad(f"npx {tool} is not on the checker's list (tsc --noEmit, vitest run, jest, eslint, prettier --check, playwright test)")


SCRIPT_PATH = re.compile(r"(^|/)(\.claude/hooks/[A-Za-z0-9._-]+\.sh|departments/product-engineering/proposed-checks/[A-Za-z0-9._/-]+\.sh|[A-Za-z0-9._/:-]+\.test\.sh)$")


VERIFY_PATH = re.compile(r"(^|/)(\.claude/hooks|departments/product-engineering/proposed-checks/read-only-checkers)/file-checker-report\.py$")


def check_bash(w):
    args = w[1:]
    if args[:1] == ["-n"]:
        args = args[1:]
    if len(args) != 1 or args[0].startswith("-") or ".." in args[0] or not SCRIPT_PATH.search(args[0]):
        raise Bad("bash may only run a test file (*.test.sh) or a hook script for probing, with no other arguments")


# Read-only viewers. Value: list of options that would make them write or run
# something, or a function for special cases.
VIEWERS = {
    "cat": [], "head": [], "tail": [], "wc": [], "ls": [], "pwd": [], "echo": [], "printf": [],
    "true": [], "stat": [], "file": ["-C", "--compile"], "du": [], "df": [], "basename": [], "dirname": [],
    "realpath": [], "which": [], "grep": [], "egrep": [], "fgrep": [], "diff": [], "cmp": [],
    "comm": [], "cut": [], "tr": [], "nl": [], "jq": [], "whoami": [], "uname": [],
    "sha256sum": [], "sha1sum": [], "md5sum": [],
    "rg": ["--pre", "--pre-glob"],
    "find": ["-exec", "-execdir", "-ok", "-okdir", "-delete", "-fprint", "-fprint0", "-fprintf", "-fls"],
    "sort": ["-o", "--output", "-T", "--temporary-directory", "--compress-program"],
    "date": ["-s", "--set"],
    "tree": ["-o"],
}


# Same names as .claude/hooks/block-secrets.sh, but checked after quotes are
# decoded, so `cat .en""v` is caught (finding H1). printf/echo only print text
# (the Auditor uses them to feed sample input to hooks), so they are exempt.
SECRET = re.compile(r'(^|[^A-Za-z0-9_])\.env([^A-Za-z0-9_]|\.|$)|\.pem([^A-Za-z0-9_]|$)|\.key([^A-Za-z0-9_]|$)'
                    r'|\.p12([^A-Za-z0-9_]|$)|id_rsa|id_ed25519|\.npmrc|credentials[^"]*\.json', re.I)


def check_segment(w, role):
    if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", w[0]):
        raise Bad("setting variables before a command is not allowed")
    p = w[0]
    if p not in ("printf", "echo"):
        for a in w:
            if SECRET.search(a):
                raise Bad(f"'{a}' looks like a secret file, which agents never read (constitution standard 7)")
    if p == "git":
        return check_git(w)
    if p == "gh":
        return check_gh(w, role)
    if p in ("npm", "pnpm", "yarn"):
        return check_pkg(w)
    if p == "npx":
        return check_npx(w)
    if p == "bash":
        return check_bash(w)
    if p in ("python", "python3"):
        args = w[1:]
        if args[:1] == ["-I"]:
            args = args[1:]
        if len(args) == 3 and ".." not in args[0] and VERIFY_PATH.search(args[0]) \
                and args[1] == "--verify" and not args[2].startswith("-"):
            return
        raise Bad("the only Python a checker may run is the report fingerprint check: "
                  "python file-checker-report.py --verify <file>")
    if p == "cd":
        if len(w) != 2:
            raise Bad("cd takes one folder")
        return
    if p == "uniq":
        if len([a for a in w[1:] if not a.startswith("-")]) > 1:
            raise Bad("uniq with two file names writes the second one")
        return
    if p in VIEWERS:
        bad = flag_in(w[1:], VIEWERS[p])
        if bad:
            raise Bad(f"{p} '{bad}' writes a file or runs another program")
        return
    raise Bad(f"'{p}' is not on the read-only list")


def check_command(cmd, role):
    """Return None if allowed, else the reason."""
    try:
        if not isinstance(cmd, str) or not cmd.strip():
            raise Bad("empty command")
        for seg in segments(cmd):
            check_segment(seg, role)
    except Bad as e:
        return str(e)
    return None


def refuse(role, reason):
    print(f"Blocked: the {role} is a read-only checker at SaaSFactory (constitution standard 1, finding H5). "
          f"Reason: {reason}. Allowed: read-only git (diff, log, show, status, blame, grep), test, lint and "
          f"type-check runs, gh reads, and file viewers; use the Read, Grep and Glob tools for files. If you "
          f"need a command that isn't on the list, say so in your report with a HELP REQUEST. Don't look for "
          f"another way round.")
    sys.exit(2)


def main():
    raw = sys.stdin.buffer.read().decode("utf-8", "replace")
    try:
        d = json.loads(raw)
        if not isinstance(d, dict):
            raise ValueError
    except ValueError:
        sys.exit(3)
    role = role_of(d.get("agent_type"))
    if not role:
        sys.exit(0)
    try:
        tool = d.get("tool_name")
        if tool in READ_TOOLS:
            sys.exit(0)
        if tool == "Bash":
            if role not in SHELL_CHECKERS:
                refuse(role, "Security works without a shell")
            cmd = (d.get("tool_input") or {}).get("command")
            reason = check_command(cmd, role)
            if reason is None:
                sys.exit(0)
            refuse(role, reason)
        refuse(role, f"the {tool} tool can change files")
    except SystemExit:
        raise
    except Exception as e:  # anything unexpected: refuse, never let it through
        refuse(role, f"guard error {type(e).__name__}")


if __name__ == "__main__":
    main()
