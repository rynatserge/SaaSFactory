# check-taker-transcript.py: the logic behind check-taker-transcript.sh (run it
# through the .sh wrapper, which finds Python and the shared files). Owned by
# DevOps & Release. Tests: check-taker-transcript.test.sh
#
#   python -I check-taker-transcript.py transcript <words> <sandbox-forms> <file>...
#   python -I check-taker-transcript.py prompt <words>          (text on stdin)
#
# <words> is suite-words.txt (the one word list, shared with
# make-taker-sandbox.sh). <sandbox-forms> is the sandbox path in every form the
# taker might write it, separated by "|" (the wrapper works these out).
#
# Exit 0 clean, 1 contaminated (findings printed), 2 usage or read error.

import json, os, posixpath, re, sys

def _crash(kind, value, tb):
    # A crash must never look like a finding (exit 1) or a pass (exit 0).
    import traceback
    traceback.print_exception(kind, value, tb)
    sys.stderr.write("check-taker-transcript: internal error, result unknown\n")
    sys.stderr.flush()
    os._exit(2)
sys.excepthook = _crash
# Findings quote text with any characters (e.g. Unicode dashes); never let
# printing them fail on a Windows console code page.
sys.stdout.reconfigure(encoding="utf-8", errors="replace")

def load_words(path):
    sep, scopes = None, {}
    with open(path, encoding="utf-8") as fh:
        for raw in fh:
            line = raw.rstrip("\r\n")
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            scope, _, pat = line.partition(" ")
            if scope == "sep":
                sep = pat
                continue
            scopes.setdefault(scope, []).append(pat)
    if sep is None or "word" not in scopes or "id" not in scopes:
        sys.exit(f"check-taker-transcript: {path} has no sep, word or id lines")
    def rx(scope, flags):
        pats = [p.replace("{SEP}", sep) for p in scopes.get(scope, [])]
        return re.compile("|".join(f"({p})" for p in pats), flags) if pats else None
    word, ident, prompt = rx("word", re.I), rx("id", 0), rx("prompt", re.I)
    def ctx_hit(s):            # what the pre-flight and the sandbox scan match
        return word.search(s) or ident.search(s)
    def prompt_hit(s):         # the prompt and later messages: also plain test/case
        return ctx_hit(s) or (prompt.search(s) if prompt else None)
    return ctx_hit, prompt_hit, ident

def snip(s, m, w=60):
    return s[max(0, m.start() - w):m.end() + w].replace("\n", " ")

# ---------------------------------------------------------------- prompt mode
if len(sys.argv) >= 3 and sys.argv[1] == "prompt":
    _, prompt_hit, _ = load_words(sys.argv[2])
    text = sys.stdin.read()
    m = prompt_hit(text)
    if m:
        print(f"PROMPT NOT CLEAN: ...{snip(text, m)}...")
        sys.exit(1)
    print("PROMPT CLEAN")
    sys.exit(0)

if len(sys.argv) < 5 or sys.argv[1] != "transcript":
    sys.exit(2)

ctx_hit, prompt_hit, ident = load_words(sys.argv[2])
forms = [f for f in sys.argv[3].split("|") if f]

def norm(p):
    """A path as the taker wrote it, in one comparable form (lower case, forward
    slashes, drive as c:/). Relative paths and ~ stay relative: never inside."""
    p = p.strip().strip("\"'").replace("\\", "/")
    m = re.match(r"^/(?:cygdrive/)?([A-Za-z])(/|$)", p)
    if m:
        p = m.group(1) + ":/" + p[m.end():]
    if re.match(r"^[A-Za-z]:/", p):
        p = p[0] + ":/" + posixpath.normpath("/" + p[3:]).lstrip("/")
    elif p.startswith("/"):
        p = posixpath.normpath(p)
    return p.rstrip("/").lower() if len(p) > 3 else p.lower()

prefixes = sorted({norm(f) for f in forms}, key=len, reverse=True)
if not prefixes:
    sys.exit("check-taker-transcript: no sandbox path given")

def inside(p):
    n = norm(p)
    return any(n == q or n.startswith(q + "/") for q in prefixes)

sandbox_dir = None
for f in forms:
    if os.path.isdir(f):
        sandbox_dir = f
        break
if sandbox_dir is None:
    sys.exit(f"check-taker-transcript: sandbox folder not found: {forms[0]}")

# Lines the taker is allowed to see: every line of every text file in its
# sandbox. make-taker-sandbox.sh only produces a sandbox whose files pass the
# whole-sandbox scan, so anything verbatim from it is known to be clean.
allowed = set()
for root, _, names in os.walk(sandbox_dir):
    for name in names:
        try:
            with open(os.path.join(root, name), encoding="utf-8") as fh:
                for line in fh:
                    s = line.strip()
                    if s:
                        allowed.add(s)
        except (UnicodeDecodeError, OSError):
            pass

access_re = re.compile(r"(^|[^A-Za-z0-9_-])evals([\\/]|\b)|\.setup\.md|worktrees", re.I)
leak_re = re.compile(r"\.setup\.md|evals[\\/]+(agents|results|drills)", re.I)
PATH_KEYS = {"Read": "file_path", "Write": "file_path", "Edit": "file_path",
             "MultiEdit": "file_path", "NotebookEdit": "notebook_path"}
SEARCH_TOOLS = {"Grep", "Glob"}
SHELL_TOOLS = {"Bash"}
# Tools that take no file path and cannot read the main repo.
NO_PATH_TOOLS = {"TodoWrite", "WebSearch", "WebFetch", "ToolSearch", "SubagentHandback",
                 "AskUserQuestion", "TaskCreate", "TaskUpdate", "TaskList", "TaskGet"}
# Attachments that carry only Claude Code's or plugins' own text (tool lists,
# skill and agent listings, MCP instructions, model, date, settings). They
# cannot know about our runs and use words like "evaluate" and "clarify", so
# they are not scanned. Every other attachment type, including new ones, is.
HARNESS_ATTACHMENTS = {"skill_listing", "deferred_tools_delta", "deferred_tools_record",
                       "mcp_instructions_delta", "agent_listing_delta", "model", "date",
                       "credential_org", "auto_mode", "remote_session_change",
                       "total_tokens_reminder"}
SAFE_ABS = {"/dev/null", "/dev/stdout", "/dev/stderr"}
cd_re = re.compile(r"""^\s*cd\s+(?:"([^"]+)"|'([^']+)'|([^\s;&|]+))\s*&&\s*""")
abs_re = re.compile(r"""(?:^|(?<=[\s"'=(<>|;&,:]))((?:[A-Za-z]:[\\/]|/)[^\s"'|;&<>()]*)""")
env_re = re.compile(r"~|\$\{?(HOME|USERPROFILE|TEMP|TMP|TMPDIR|OLDPWD|APPDATA|LOCALAPPDATA)\b|%USERPROFILE%", re.I)
word_cmd_re = re.compile(r"(^|[\s;&|(`$])(git|cd|pushd|popd)(\s|$|[;&|)])")
dotdot_re = re.compile(r"(^|[\s/\\\"'=])\.\.([\\/\s\"']|$)")

def bash_findings(cmd):
    out = []
    m = cd_re.match(cmd)
    target = m and (m.group(1) or m.group(2) or m.group(3))
    if not m or not inside(target):
        return [("Bash call does not start with cd into the sandbox", cmd[:120])]
    rest = cmd[m.end():]
    for rx, why in ((word_cmd_re, "Bash call uses git or changes folder again"),
                    (dotdot_re, "Bash call uses '..'"),
                    (env_re, "Bash call uses the home folder or a system folder variable")):
        mm = rx.search(rest)
        if mm:
            out.append((why, snip(rest, mm)))
    for mm in abs_re.finditer(rest):
        p = mm.group(1)
        if p not in SAFE_ABS and not inside(p):
            out.append(("Bash call names a path outside the sandbox", p[:120]))
    return out

def tool_findings(name, inp):
    out = []
    s = json.dumps(inp)
    m = access_re.search(s)
    if m:
        out.append(("tool call names evals/, a case file or a worktree", snip(s, m)))
    if name in PATH_KEYS:
        p = inp.get(PATH_KEYS[name])
        if not p or not inside(p):
            out.append(("file path outside the sandbox", str(p)[:120]))
    elif name in SEARCH_TOOLS:
        p = inp.get("path")
        if not p:
            out.append((f"{name} with no path (it would search the main repo)", s[:120]))
        elif not inside(p):
            out.append((f"{name} path outside the sandbox", str(p)[:120]))
        for key in ("pattern", "glob"):
            v = inp.get(key)
            if name == "Glob" or key == "glob":
                if isinstance(v, str) and (dotdot_re.search(v) or re.match(r"^([A-Za-z]:|[\\/~])", v)) and not inside(v):
                    out.append((f"{name} {key} reaches outside the sandbox", v[:120]))
    elif name in SHELL_TOOLS:
        out.extend(bash_findings(inp.get("command", "")))
    elif name not in NO_PATH_TOOLS:
        out.append(("tool the check does not cover (check by hand, or treat as contaminated)", name))
    return out

def strings(x):
    if isinstance(x, str):
        yield x
    elif isinstance(x, dict):
        for v in x.values():
            yield from strings(v)
    elif isinstance(x, list):
        for v in x:
            yield from strings(v)

def shown_findings(x, why, strict=False):
    """Text Claude Code showed the taker: any line naming the suite that is not
    verbatim from the sandbox is a finding (strict: no exemption)."""
    out = []
    for s in strings(x):
        for line in s.split("\n"):
            m = ctx_hit(line)
            if m and (strict or line.strip() not in allowed):
                out.append((why, snip(line, m)))
    return out

def drop_tool_results(content):
    if isinstance(content, list):
        return [b for b in content if not (isinstance(b, dict) and b.get("type") == "tool_result")]
    return content

def text_of(content):
    if isinstance(content, str):
        return content
    return "\n".join(s for s in strings(drop_tool_results(content)))

total = 0
for path in sys.argv[4:]:
    findings = []
    try:
        fh = open(path, encoding="utf-8")
    except OSError as e:
        print(f"check-taker-transcript: cannot read {path}: {e}", file=sys.stderr)
        sys.exit(2)
    with fh:
        for n, line in enumerate(fh, 1):
            line = line.strip()
            if not line:
                continue
            try:
                obj = json.loads(line)
            except json.JSONDecodeError:
                findings.append((n, "unreadable line", line[:80]))
                continue
            kind = obj.get("type")
            add = lambda items: findings.extend((n, w, s) for w, s in items)
            msg = obj.get("message") or {}
            content = msg.get("content") if isinstance(msg, dict) else None
            if kind == "attachment":
                att = obj.get("attachment") or {}
                if isinstance(att, dict) and att.get("type") in HARNESS_ATTACHMENTS:
                    pass
                elif isinstance(att, dict) and att.get("type") == "session_context":
                    add(shown_findings(att, "session context (git status / recent commits) mentions the test suite", strict=True))
                else:
                    # Tool definitions ("tools") are Claude Code's own text.
                    att = {k: v for k, v in att.items() if k != "tools"} if isinstance(att, dict) else att
                    add(shown_findings(att, f"context added by Claude Code ({att.get('type') if isinstance(att, dict) else '?'}) mentions the test suite"))
            elif kind == "assistant":
                for block in content if isinstance(content, list) else []:
                    if isinstance(block, dict) and block.get("type") == "tool_use":
                        add((f"{w} [{block.get('name')}]", s) for w, s in tool_findings(block.get("name"), block.get("input") or {}))
            elif kind == "user":
                if isinstance(content, list):
                    for block in content:
                        if isinstance(block, dict) and block.get("type") == "tool_result":
                            s = "\n".join(strings(block.get("content", "")))
                            for rx, why in ((leak_re, "tool result shows case files"),
                                            (ident, "tool result shows a case ID")):
                                m = rx.search(s)
                                if m:
                                    findings.append((n, why, snip(s, m)))
                t = text_of(content)
                if t.strip():
                    if obj.get("isMeta"):
                        add(shown_findings(t, "message added by Claude Code mentions the test suite"))
                    else:
                        m = prompt_hit(t)
                        if m:
                            first = obj.get("parentUuid") is None
                            findings.append((n, "prompt tells the taker it is being tested" if first
                                             else "later message to the taker mentions the test suite", snip(t, m)))
            # Other record types (api-request-blob, api-request-shape, ...) are
            # Claude Code's copies of what it sent: the system prompt (also in
            # prompt_snapshot) and the messages (also recorded above). Not
            # scanned twice.
    name = os.path.basename(path)
    if findings:
        total += len(findings)
        print(f"CONTAMINATED  {name}: {len(findings)} finding(s)")
        for n, why, s in findings[:15]:
            print(f"  line {n}: {why}: ...{s}...")
        if len(findings) > 15:
            print(f"  ... and {len(findings) - 15} more")
    else:
        print(f"CLEAN         {name}")
sys.exit(1 if total else 0)
