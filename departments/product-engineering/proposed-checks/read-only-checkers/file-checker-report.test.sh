#!/usr/bin/env bash
# Tests for file-checker-report.sh: files a checker's final report word for word,
# from PostToolUse on SubagentHandback (tool_input.message) or, as a fallback,
# SubagentStop (last_assistant_message). Input shapes follow the Claude Code
# hooks docs. Uses a throwaway project folder and state folder, never the repo.
# Run: bash file-checker-report.test.sh   Exit code 0 = all passed.
here="$(cd "$(dirname "$0")" && pwd)"
script="${FILING_SCRIPT:-$here/file-checker-report.sh}"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; [ -n "${2:-}" ] && echo "       got: $2"; [ -n "${FAIL_FAST:-}" ] && { echo "passed $pass, failed $fail (stopped at the first failure: FAIL_FAST is set)"; exit 1; }; return 0; }
[ -f "$script" ] || { bad "script exists at $script"; echo "passed $pass, failed $fail"; exit 1; }

root="$(mktemp -d)"; trap 'rm -rf "$root"' EXIT
proj="$root/proj"; state="$root/state"; msgf="$root/msg"
mkdir -p "$proj/work/P-002" "$proj/work/quick" "$proj/audits" "$proj/decisions/reviews" "$proj/.claude" "$state"
printf '{"x":1}\n' > "$proj/.claude/settings.json"
export CLAUDE_PROJECT_DIR="$proj" FILING_STATE_DIR="$state" SF_NOW_EPOCH=1796392800  # 2026-12-04 14:00 GMT

# handback <agent> <agent_id> <message-file>   /  stop <agent> <agent_id> <message-file> [stop_hook_active]
handback() { python -I -c '
import json,sys
a,i,f=sys.argv[1:4]
m=open(f,encoding="utf-8",newline="").read()
d={"session_id":"s1","transcript_path":"x","cwd":sys.argv[4],"hook_event_name":"PostToolUse","tool_name":"SubagentHandback","tool_input":{"message":m},"tool_response":{}}
if a!="-": d["agent_type"]=a; d["agent_id"]=i
sys.stdout.write(json.dumps(d))' "$1" "$2" "$3" "$proj"; }
stop() { python -I -c '
import json,sys
a,i,f,act=sys.argv[1:5]
m=open(f,encoding="utf-8",newline="").read()
d={"session_id":"s1","transcript_path":"x","cwd":sys.argv[5],"hook_event_name":"SubagentStop","stop_hook_active":act=="1","agent_id":i,"agent_type":a,"agent_transcript_path":"x","last_assistant_message":m,"background_tasks":[],"session_crons":[]}
sys.stdout.write(json.dumps(d))' "$1" "$2" "$3" "${4:-0}" "$proj"; }
hook() { printf '%s' "$1" | bash "$script"; }
body_of() { python -I "$(dirname "$script")/file-checker-report.py" --body "$1"; }  # the report part of a filed file
verify() { python -I "$(dirname "$script")/file-checker-report.py" --verify "$1" >/dev/null 2>&1; }
count() { find "$proj" -type f -name '*.md' | wc -l | tr -d ' '; }
msg() { printf '%s' "$1" > "$msgf"; }

## 1. Reviewer report filed to the path it names, word for word
report=$'File as: work/P-002/reviews/review-s01-sign-in.md\n\n**Verdict:** approve\n\nNo findings. Ran `npm test`: 42 passed.\n'
msg "$report"
out="$(hook "$(handback reviewer ag1 "$msgf")")"; rc=$?
f="$proj/work/P-002/reviews/review-s01-sign-in.md"
[ $rc -eq 0 ] && ok "Exit 0" || bad "exit 0" "rc=$rc"
[ -f "$f" ] && ok "Reviewer report filed at the named path (reviews/ created)" || bad "reviewer report filed" "$(find "$proj" -name '*.md')"
[ "$(body_of "$f"; echo x)" = "${report}x" ] && ok "Report body is word for word" || bad "word for word" "$(body_of "$f" | head -5)"
verify "$f" && ok "Recorded SHA-256 matches the report" || bad "hash verifies"
grep -q "^- Agent: reviewer" "$f" && ok "Header names the agent" || bad "header agent" "$(head -8 "$f")"
grep -q "2026-12-04 14:00 GMT" "$f" && ok "Header has the UK filing time" || bad "header time" "$(head -8 "$f")"
grep -q "SubagentHandback" "$f" && ok "Header names the source" || bad "header source"
printf '%s' "$out" | python -I -c "import json,sys; d=json.load(sys.stdin); assert 'review-s01-sign-in.md' in d['systemMessage']" 2>/dev/null \
  && ok "Tells the session where it was filed (systemMessage)" || bad "systemMessage names the file" "$out"
case "$out" in *'"decision"'*|*'"block"'*) bad "never blocks the subagent" "$out";; *) ok "Never returns a block decision";; esac

## 2. Never overwrites: a second report for the same path gets -2
msg $'File as: work/P-002/reviews/review-s01-sign-in.md\n\n**Verdict:** changes needed\n'
hook "$(handback reviewer ag2 "$msgf")" >/dev/null
[ "$(body_of "$f"; echo x)" = "${report}x" ] && ok "First report left untouched" || bad "first report untouched"
[ -f "$proj/work/P-002/reviews/review-s01-sign-in-2.md" ] && ok "Second report filed as -2" || bad "second report -2" "$(ls "$proj/work/P-002/reviews")"

## 3. Each role files to its own places
msg $'File as: work/P-002/reviews/security-s01-sign-in.md\n\n**Verdict:** pass\n'
hook "$(handback security sec1 "$msgf")" >/dev/null
[ -f "$proj/work/P-002/reviews/security-s01-sign-in.md" ] && ok "Security report filed in the work folder" || bad "security work folder"
msg $'**File as:** `decisions/reviews/2026-12-04-security-supabase-cli.md`\n\nVerdict: pass\n'
hook "$(handback security sec2 "$msgf")" >/dev/null
[ -f "$proj/decisions/reviews/2026-12-04-security-supabase-cli.md" ] && ok "Security third-party report filed in decisions/reviews (markdown decoration accepted)" || bad "security decisions/reviews"
msg $'File as: audits/2026-12-04-gate-4-p-002.md\n\nVerdict: healthy\n'
hook "$(handback auditor au1 "$msgf")" >/dev/null
[ -f "$proj/audits/2026-12-04-gate-4-p-002.md" ] && ok "Auditor report filed in audits/" || bad "auditor audits/"
msg $'File as: work/quick/reviews/review-fix-typo.md\n\nVerdict: approve\n'
hook "$(handback reviewer ag3 "$msgf")" >/dev/null
[ -f "$proj/work/quick/reviews/review-fix-typo.md" ] && ok "Quick-lane review filed in work/quick/reviews" || bad "quick lane"
msg $'File as: audits/2026-12-04-x.md\n\nVerdict: approve\n'
hook "$(handback saasfactory:reviewer ag4 "$msgf")" >/dev/null
[ ! -f "$proj/audits/2026-12-04-x.md" ] && ok "Reviewer cannot file into audits/ (wrong place for its role)" || bad "reviewer into audits"
ls "$proj/audits/inbox/"*saasfactory-reviewer* >/dev/null 2>&1 && ok "Wrong-place report goes to audits/inbox instead (plugin-scoped name handled)" || bad "inbox for wrong place" "$(ls "$proj/audits/inbox" 2>&1)"

## 4. Bad or hostile paths never write outside the allowed folders
before="$(cat "$proj/.claude/settings.json")"
for p in 'work/P-002/reviews/../../../.claude/settings.json' '.claude/settings.json' '/c/Users/x/evil.md' \
         'work/P-002/reviews/review-../../x.md' 'work/P-002/reviews/sub/review-x.md' 'CLAUDE.md' \
         'work/P-999/reviews/review-x.md' 'work/P-002/reviews/review-X Y.md' 'audits/../CLAUDE.md' 'audits/notes.md'; do
  n0="$(ls "$proj/audits/inbox" 2>/dev/null | wc -l)"
  msg "File as: $p"$'\n\nVerdict: approve\n'
  hook "$(handback reviewer hx "$msgf")" >/dev/null
  n1="$(ls "$proj/audits/inbox" 2>/dev/null | wc -l)"
  [ "$n1" -gt "$n0" ] && ok "Rejected path goes to the inbox: $p" || bad "rejected path to inbox: $p" "$(find "$proj" -newer "$msgf" -type f)"
done
[ "$(cat "$proj/.claude/settings.json")" = "$before" ] && ok "Protected file unchanged" || bad "protected file unchanged"
[ ! -e "$proj/CLAUDE.md" ] && [ ! -e "$root/x.md" ] && [ ! -d "$proj/work/P-999" ] && ok "Nothing created outside allowed folders" || bad "nothing outside" "$(find "$root" -type f)"
grep -lq "Requested path" "$proj/audits/inbox/"* && ok "Inbox file records the rejected request" || bad "inbox records request"

## 5. No 'File as:' line, or one buried in the body, goes to the inbox
n0="$(ls "$proj/audits/inbox" | wc -l)"
msg $'Verdict: approve\n\nAll good.\n'
hook "$(handback auditor au2 "$msgf")" >/dev/null
msg "$(printf 'line %s\n' $(seq 1 30))"$'\nFile as: audits/2026-12-04-late.md\n'
hook "$(handback auditor au3 "$msgf")" >/dev/null
n1="$(ls "$proj/audits/inbox" | wc -l)"
[ $((n1-n0)) -eq 2 ] && ok "Missing or late 'File as:' line goes to the inbox" || bad "missing/late file-as to inbox" "$n0 -> $n1"
[ ! -f "$proj/audits/2026-12-04-late.md" ] && ok "Only the opening lines are read for 'File as:'" || bad "late file-as ignored"

## 6. Only checkers, only the handback tool
n0="$(count)"
msg $'File as: work/P-002/reviews/review-x.md\n\nhi\n'
quiet="$(hook "$(handback builder b1 "$msgf")")$(hook "$(handback - m1 "$msgf")")$(hook "$(handback reviewer-helper b2 "$msgf")")"
quiet="$quiet$(printf '%s' '{"session_id":"s1","hook_event_name":"PostToolUse","tool_name":"Bash","agent_type":"reviewer","agent_id":"r9","tool_input":{"command":"git diff"},"tool_response":{}}' | bash "$script")"
[ "$(count)" = "$n0" ] && ok "Nothing filed for other agents, the main session, or other tools" || bad "only checkers" "$n0 -> $(count)"
[ -z "$quiet" ] && ok "No message at all for other agents, the main session, or other tools" || bad "silent for non-checkers" "$quiet"

## 7. SubagentStop fallback, without double filing
msg $'File as: work/P-002/reviews/review-s02.md\n\nVerdict: approve\n'
hook "$(stop reviewer st1 "$msgf")" >/dev/null
[ -f "$proj/work/P-002/reviews/review-s02.md" ] && ok "SubagentStop files the final message when there was no handback" || bad "subagentstop fallback"
grep -q "SubagentStop" "$proj/work/P-002/reviews/review-s02.md" && ok "Fallback source recorded" || bad "fallback source"
msg $'File as: work/P-002/reviews/review-s03.md\n\nVerdict: approve\n'
hook "$(handback reviewer st2 "$msgf")" >/dev/null
msg $'Done.'
hook "$(stop reviewer st2 "$msgf")" >/dev/null
[ ! -f "$proj/work/P-002/reviews/review-s03-2.md" ] && [ "$(ls "$proj/audits/inbox" | grep -c st2)" = 0 ] && ok "After a handback, SubagentStop does not file again" || bad "no double filing"
n0="$(count)"; msg ''
out="$(hook "$(stop auditor st3 "$msgf" 1)")"; rc=$?
[ "$(count)" = "$n0" ] && [ $rc -eq 0 ] && ok "Empty final message: nothing filed, exit 0 (stop_hook_active respected)" || bad "empty stop" "rc=$rc"
case "$out" in *'"block"'*) bad "stop never blocked" "$out";; *) ok "SubagentStop never blocks";; esac

## 8. Exact bytes: Unicode and Windows line endings survive
report=$'File as: work/P-002/reviews/review-s04.md\r\n\r\nVerdict: approve \xe2\x80\x94 \xc2\xa30 spend\r\n'
msg "$report"
hook "$(handback reviewer u1 "$msgf")" >/dev/null
f="$proj/work/P-002/reviews/review-s04.md"
[ "$(body_of "$f" | od -An -tx1)" = "$(printf '%s' "$report" | od -An -tx1)" ] && ok "Unicode and CRLF kept byte for byte" || bad "exact bytes"
verify "$f" && ok "Hash verifies for Unicode report" || bad "unicode hash"

## 9. Tamper detection for the Auditor
f="$proj/audits/2026-12-04-gate-4-p-002.md"
verify "$f" && ok "Untouched audit verifies" || bad "audit verifies"
sed -i 's/healthy/serious problems/' "$f"
verify "$f" && bad "edited report must fail verification" || ok "Edited report fails verification"

## 10. Robustness: never blocks, never crashes the session
printf 'not json' | bash "$script" >/dev/null 2>&1; rc=$?
[ $rc -eq 0 ] && ok "Garbage input exits 0" || bad "garbage exits 0" "rc=$rc"
msg $'File as: work/P-002/reviews/review-s05.md\n\nx\n'
out="$(CLAUDE_PROJECT_DIR="$root/does-not-exist" hook "$(handback reviewer np1 "$msgf")")"; rc=$?
[ $rc -eq 0 ] && ok "Missing project folder: exit 0" || bad "missing project exit 0" "rc=$rc"
case "$out" in *"could not be filed"*) ok "Missing project folder: says it could not file";; *) bad "says could not file" "$out";; esac
out="$(SF_PYTHON=/nonexistent/python hook "$(handback reviewer np2 "$msgf")" 2>/dev/null)"; rc=$?
[ $rc -eq 0 ] && ok "Python missing: exit 0 (never traps the subagent)" || bad "python missing exit 0" "rc=$rc"
case "$out" in *"could not be filed"*) ok "Python missing: says it could not file";; *) bad "python missing message" "$out";; esac
msg $'File as: work/P-002/reviews/review-s06.md\n\nx\n'
hook "$(handback reviewer '../../evil' "$msgf")" >/dev/null
[ ! -e "$root/evil" ] && [ -z "$(find "$state" -mindepth 1 -type d)" ] && ok "Hostile agent id cannot escape the state folder" || bad "agent id sanitised" "$(find "$root" -name '*evil*')"
[ -f "$proj/work/P-002/reviews/review-s06.md" ] && ok "Report with hostile agent id is still filed" || bad "hostile id still filed"

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
