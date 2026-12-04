#!/usr/bin/env bash
# Tests for the checker agent files (Reviewer, Auditor, Security) and for the
# proposed settings lines, so the agent files, the two hooks and settings agree.
# Run: bash checker-agent-files.test.sh
#   AGENTS_DIR  folder of agent files to test (default: the proposed copies here;
#               set to .claude/agents to see what the live files fail)
#   SETTINGS    settings snippet to test (default: settings-snippet.json here)
#   HOOKS_DIR   folder holding the two hook scripts (default: here)
# Exit code 0 = all passed.
here="$(cd "$(dirname "$0")" && pwd)"
agents="${AGENTS_DIR:-$here/agents}"
settings="${SETTINGS:-$here/settings-snippet.json}"
hooks="${HOOKS_DIR:-$here}"   # folder holding checker-readonly.py and file-checker-report.py
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; [ -n "${2:-}" ] && echo "       got: $2"; [ -n "${FAIL_FAST:-}" ] && { echo "passed $pass, failed $fail (stopped at the first failure: FAIL_FAST is set)"; exit 1; }; return 0; }

# fm <file> <field>: one frontmatter field ('' if absent)
fm() { python -I -c '
import sys,re
t=open(sys.argv[1],encoding="utf-8").read()
m=re.match(r"---\r?\n(.*?)\r?\n---\r?\n",t,re.S)
if not m: sys.exit(3)
for line in m.group(1).splitlines():
    k,_,v=line.partition(":")
    if k.strip()==sys.argv[2]: print(v.strip()); break' "$1" "$2"; }
list_eq() { # list_eq <label> <got comma list> <want comma list>
  local g w; g="$(printf '%s' "$2" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -v '^$' | sort | tr '\n' ',')"
  w="$(printf '%s' "$3" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -v '^$' | sort | tr '\n' ',')"
  [ "$g" = "$w" ] && ok "$1" || bad "$1" "$2"; }
WRITE_TOOLS="Write Edit MultiEdit NotebookEdit PowerShell Monitor REPL Agent Skill Artifact SendMessage EnterWorktree"

check_agent() { # check_agent <name> <expected tools> <File-as pattern text>
  local n="$1" f="$agents/$1.md" tools dis
  [ -f "$f" ] || { bad "$n: agent file exists" "$f"; return; }
  fm "$f" name >/dev/null || { bad "$n: has frontmatter"; return; }
  [ "$(fm "$f" name)" = "$n" ] && ok "$n: name matches (the hooks key on it)" || bad "$n: name" "$(fm "$f" name)"
  tools="$(fm "$f" tools)"
  list_eq "$n: tools are exactly [$2]" "$tools" "$2"
  local w=0
  for t in $WRITE_TOOLS; do case ",$(printf '%s' "$tools" | tr -d ' ')," in *",$t,"*) w=1; bad "$n: no $t in tools";; esac; done
  [ $w -eq 0 ] && ok "$n: no write-capable tool in tools"
  dis="$(fm "$f" disallowedTools | tr -d ' ')"
  for t in Write Edit NotebookEdit PowerShell Monitor Agent; do
    case ",$dis," in *",$t,"*) ;; *) bad "$n: disallowedTools lists $t (guards against a later edit or memory: adding it)" "$dis"; return;; esac
  done; ok "$n: disallowedTools withholds Write, Edit, NotebookEdit, PowerShell, Monitor, Agent"
  for k in memory permissionMode hooks isolation mcpServers; do
    [ -z "$(fm "$f" $k)" ] && ! grep -q "^$k:" "$f" && ok "$n: no '$k' field" || bad "$n: no '$k' field (memory adds Write/Edit; hooks and permissionMode belong in protected settings and are ignored for plugin agents)"
  done
  grep -q "File as:" "$f" && ok "$n: tells the agent to open its report with a 'File as:' line" || bad "$n: 'File as:' instruction"
  grep -qF "$3" "$f" && ok "$n: names its filing place ($3)" || bad "$n: filing place $3"
  grep -qi "returned to the Chief of Staff for filing" "$f" && bad "$n: still says the Chief of Staff files by hand" || ok "$n: no longer says the Chief of Staff files by hand"
}
check_agent reviewer "Read, Grep, Glob, Bash" "work/<pipeline-id>/reviews/review-"
check_agent auditor  "Read, Grep, Glob, Bash" "audits/<date>"
check_agent security "Read, Grep, Glob, WebSearch, WebFetch" "work/<pipeline-id>/reviews/security-"
grep -q "gh pr review" "$agents/reviewer.md" 2>/dev/null && ok "reviewer: names gh pr review as its one GitHub write" || bad "reviewer: gh pr review named"

## The agents README matches
rd="$agents/README.md"
if [ -f "$rd" ]; then
  grep -q "filed automatically" "$rd" && ok "README: says checker reports are filed automatically" || bad "README filed automatically"
  grep -q "read-only shell" "$rd" && ok "README: says Reviewer and Auditor have a read-only shell" || bad "README read-only shell"
else bad "README exists in $agents"; fi

## The hooks and the agent files name the same checkers
g="$(python -I -c "import sys; sys.path.insert(0,sys.argv[1]); import importlib.util as u
s=u.spec_from_file_location('g',sys.argv[1]+'/checker-readonly.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(','.join(sorted(m.CHECKERS)))" "$hooks" 2>&1)"
[ "$g" = "auditor,reviewer,security" ] && ok "Read-only hook covers exactly auditor, reviewer, security" || bad "read-only hook checker list" "$g"
g="$(python -I -c "import sys; import importlib.util as u
s=u.spec_from_file_location('f',sys.argv[1]+'/file-checker-report.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(','.join(sorted(m.PLACES)))" "$hooks" 2>&1)"
[ "$g" = "auditor,reviewer,security" ] && ok "Filing hook covers exactly auditor, reviewer, security" || bad "filing hook role list" "$g"

## Settings snippet: valid, wired to both scripts, matchers right
[ -f "$settings" ] || { bad "settings snippet exists"; echo "passed $pass, failed $fail"; exit 1; }
python -I - "$settings" <<'PY' && ok "Settings snippet: all matcher checks pass" || bad "Settings snippet checks (see above)"
import json, re, sys
d = json.load(open(sys.argv[1], encoding="utf-8"))
h = d["hooks"]
def cmds(ev): return [(e.get("matcher", ""), x["command"], x.get("timeout")) for e in h[ev] for x in e["hooks"]]
def js_match(m, s):  # Claude Code: letters/digits/_/-/space/,/| = exact list; else unanchored regex
    if m in ("", "*"): return True
    if re.fullmatch(r"[A-Za-z0-9_\-, |]+", m): return s in [p.strip() for p in re.split(r"[|,]", m)]
    return re.search(m, s) is not None
errs = []
pre = [c for c in cmds("PreToolUse") if "checker-readonly.sh" in c[1]]
if len(pre) != 1: errs.append("one PreToolUse entry for checker-readonly.sh")
else:
    m = pre[0][0]
    for t in "Bash PowerShell Monitor Write Edit MultiEdit NotebookEdit REPL".split():
        if not js_match(m, t): errs.append("PreToolUse matcher misses " + t)
    for t in "Read Grep Glob WebFetch SubagentHandback".split():
        if js_match(m, t): errs.append("PreToolUse matcher needlessly runs on " + t)
post = [c for c in cmds("PostToolUse") if "file-checker-report.sh" in c[1]]
if len(post) != 1 or not js_match(post[0][0], "SubagentHandback") or js_match(post[0][0], "Bash"):
    errs.append("PostToolUse matcher is exactly SubagentHandback")
stop = [c for c in cmds("SubagentStop") if "file-checker-report.sh" in c[1]]
if len(stop) != 1: errs.append("one SubagentStop entry")
else:
    m = stop[0][0]
    for a in "reviewer auditor security saasfactory:reviewer saasfactory:auditor saasfactory:security".split():
        if not js_match(m, a): errs.append("SubagentStop misses " + a)
    for a in "builder reviewer-helper security-researcher general-purpose".split() + [""]:
        if js_match(m, a): errs.append("SubagentStop wrongly matches '" + a + "'")
for ev, c in (("Pre", pre), ("Post", post), ("Stop", stop)):
    for _, cmd, to in c:
        if '$CLAUDE_PROJECT_DIR/.claude/hooks/' not in cmd: errs.append(ev + ": script must run from .claude/hooks/")
        if not to or to > 15: errs.append(ev + ": timeout set and at most 15 s")
for e in errs: print("   - " + e)
sys.exit(1 if errs else 0)
PY

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
