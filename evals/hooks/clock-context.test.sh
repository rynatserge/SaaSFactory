#!/usr/bin/env bash
# Tests for clock-context.sh (SessionStart / UserPromptSubmit hook).
# Run: bash clock-context.test.sh   Exit code 0 = all passed.
# Uses a fake clock (SF_NOW_EPOCH) and a throwaway state folder, never the real one.
here="$(cd "$(dirname "$0")" && pwd)"
script="${CLOCK_SCRIPT:-$here/clock-context.sh}"
state="$(mktemp -d)"; trap 'rm -rf "$state"' EXIT
export CLOCK_STATE_DIR="$state"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; [ -n "${2:-}" ] && echo "       got: $2"; }
has() { case "$2" in *"$3"*) ok "$1";; *) bad "$1" "$2";; esac; }
hasnt() { case "$2" in *"$3"*) bad "$1" "$2";; *) ok "$1";; esac; }

run() { # run <epoch> <json>
  printf '%s' "$2" | SF_NOW_EPOCH="$1" bash "$script" 2>&1; }
ss()  { printf '{"session_id":"%s","transcript_path":"x","cwd":"x","hook_event_name":"SessionStart","source":"%s"}' "$1" "$2"; }
ups() { printf '{"session_id":"%s","transcript_path":"x","cwd":"x","permission_mode":"default","hook_event_name":"UserPromptSubmit","prompt":"hi \\"there\\" 12:00"}' "$1"; }

[ -f "$script" ] || { bad "script exists at $script"; echo "passed $pass, failed $fail"; exit 1; }

# 2026-11-29 07:44:00 UTC = 07:44 GMT (winter)
t0=1795938240
out="$(run $t0 "$(ss s1 startup)")"
has   "SessionStart returns JSON for the SessionStart event" "$out" '"hookEventName":"SessionStart"'
has   "SessionStart gives additionalContext" "$out" '"additionalContext":'
has   "SessionStart shows UK date and time (winter = GMT)" "$out" "2026-11-29 07:44 GMT"
has   "SessionStart says the session has just started" "$out" "0h 00m"
echo "$out" | python -c "import json,sys; json.load(sys.stdin)" 2>/dev/null && ok "SessionStart output is valid JSON" || bad "SessionStart output is valid JSON" "$out"

out="$(run $((t0+75*60+20)) "$(ups s1)")"
has   "UserPromptSubmit returns JSON for its event" "$out" '"hookEventName":"UserPromptSubmit"'
has   "UserPromptSubmit shows the current UK time" "$out" "2026-11-29 08:59 GMT"
has   "UserPromptSubmit shows elapsed time since start" "$out" "1h 15m"
has   "UserPromptSubmit shows the start time" "$out" "started 07:44"
hasnt "No 90-minute flag before 90 minutes" "$out" "90 minutes"
echo "$out" | python -c "import json,sys; json.load(sys.stdin)" 2>/dev/null && ok "UserPromptSubmit output is valid JSON" || bad "UserPromptSubmit output is valid JSON" "$out"

out="$(run $((t0+91*60)) "$(ups s1)")"
has   "90-minute signal after 90 minutes" "$out" "90 minutes"

# Resume and compact keep the original start
out="$(run $((t0+120*60)) "$(ss s1 resume)")"
has   "Resume keeps the original start time" "$out" "2h 00m"
out="$(run $((t0+121*60)) "$(ss s1 compact)")"
has   "Compact keeps the original start time" "$out" "2h 01m"
# /clear starts a fresh conversation: restart the timer
out="$(run $((t0+130*60)) "$(ss s1 clear)")"
has   "Clear restarts the timer" "$out" "0h 00m"

# Separate sessions are timed separately
run $t0 "$(ss s2 startup)" >/dev/null
out="$(run $((t0+5*60)) "$(ups s2)")"
has   "Second session timed on its own" "$out" "0h 05m"

# Prompt with no recorded start (hook added mid-session)
out="$(run $t0 "$(ups unknown-session)")"
has   "Unknown session start is said plainly" "$out" "not recorded"
has   "Unknown session still gets the time" "$out" "07:44 GMT"

# Summer time: 2026-07-01 12:00 UTC = 13:00 BST
out="$(run 1782907200 "$(ss s3 startup)")"
has   "Summer time shows BST, one hour ahead of UTC" "$out" "2026-07-01 13:00 BST"
# Clock change: 2026-03-29 01:00 UTC = 02:00 BST; 00:59 UTC = 00:59 GMT
out="$(run 1774745940 "$(ss s4 startup)")"; has "Just before spring change is GMT" "$out" "00:59 GMT"
out="$(run 1774746000 "$(ss s5 startup)")"; has "Just after spring change is BST" "$out" "02:00 BST"

# Tidy-up of old state files runs only at SessionStart, not on every prompt (Auditor L2)
touch -d '10 days ago' "$state/old-session"
run $t0 "$(ups s1)" >/dev/null
[ -e "$state/old-session" ] && ok "Prompt does not run the 7-day tidy-up (keeps each prompt fast)" || bad "Prompt does not run the 7-day tidy-up"
run $t0 "$(ss s6 startup)" >/dev/null
[ ! -e "$state/old-session" ] && ok "SessionStart tidies state files older than 7 days" || bad "SessionStart tidies state files older than 7 days"
[ -e "$state/s1" ] && ok "Tidy-up keeps recent session files" || bad "Tidy-up keeps recent session files"

# Hostile session id cannot escape the state folder
mkdir -p "$state/a/b"
printf '%s' "$(ss '../../evil' startup)" | SF_NOW_EPOCH=$t0 CLOCK_STATE_DIR="$state/a/b" bash "$script" >/dev/null 2>&1
[ ! -e "$state/evil" ] && ok "Session id is sanitised (no file written outside the state folder)" || bad "Session id is sanitised"

# Never blocks: always exit 0, even on garbage input
printf 'not json' | SF_NOW_EPOCH=$t0 bash "$script" >/dev/null 2>&1; rc=$?
[ $rc -eq 0 ] && ok "Garbage input exits 0 (never blocks a prompt)" || bad "Garbage input exits 0" "rc=$rc"
out="$(printf 'not json' | SF_NOW_EPOCH=$t0 bash "$script" 2>&1)"
has   "Garbage input still prints the time" "$out" "07:44 GMT"

# Real clock (no fake): output matches the system's own UTC clock
out="$(printf '%s' "$(ss real startup)" | bash "$script")"
utc_now=$(date -u +%s)
expect="$(TZ='GMT0BST,M3.5.0/1,M10.5.0/2' date -d "@$utc_now" '+%Y-%m-%d %H:%M')"
has   "Real clock used when no fake clock is set" "$out" "$expect"

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
