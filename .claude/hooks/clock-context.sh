#!/usr/bin/env bash
# Claude Code hook for SessionStart and UserPromptSubmit.
# Puts the real UK date and time, and the time since the session started,
# into Claude's context, so times in records come from the clock, not memory.
#
# Input: the hook's JSON on stdin (session_id, hook_event_name, source).
# Output: JSON {"hookSpecificOutput":{"hookEventName":...,"additionalContext":...}}
# Always exits 0: it must never block a prompt or a session start.
#
# Test hooks: SF_NOW_EPOCH fakes the clock; CLOCK_STATE_DIR moves the state folder.

input="$(cat 2>/dev/null)"

field() { # field <name>: the first "name":"value" in the input. Common fields
  # come before the prompt, so text typed in a prompt can't override them.
  printf '%s' "$input" | tr -d '\r\n' | grep -o "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 | sed 's/^.*:[[:space:]]*"//; s/"$//'
}
event="$(field hook_event_name)"
source_="$(field source)"
sid="$(field session_id | tr -cd 'A-Za-z0-9_-')"

# UK time. Git Bash on Windows has no time-zone database, so TZ=Europe/London
# silently gives GMT all year. This POSIX rule is the UK rule: BST from 01:00 UTC
# on the last Sunday in March to 01:00 UTC on the last Sunday in October.
UKTZ='GMT0BST,M3.5.0/1,M10.5.0/2'
now="${SF_NOW_EPOCH:-$(date +%s)}"
uk() { TZ="$UKTZ" date -d "@$1" "$2"; }
stamp="$(uk "$now" '+%A %Y-%m-%d %H:%M %Z')"

state_dir="${CLOCK_STATE_DIR:-$HOME/.cache/saasfactory-clock}"
mkdir -p "$state_dir" 2>/dev/null
# Tidy old sessions at session start only: find is slow on Windows, and every
# prompt pays for it otherwise (Auditor L2).
[ "$event" = "SessionStart" ] && find "$state_dir" -type f -mtime +7 -delete 2>/dev/null
state=""
[ -n "$sid" ] && state="$state_dir/$sid"

if [ -n "$state" ] && [ "$event" = "SessionStart" ]; then
  case "$source_" in
    startup|clear) echo "$now" > "$state" 2>/dev/null ;;   # new conversation
    *) [ -f "$state" ] || echo "$now" > "$state" 2>/dev/null ;;  # resume, compact, fork
  esac
fi

start=""
[ -n "$state" ] && [ -f "$state" ] && start="$(tr -cd '0-9' < "$state")"

if [ -n "$start" ]; then
  mins=$(( (now - start) / 60 )); [ $mins -lt 0 ] && mins=0
  elapsed="$(printf '%dh %02dm' $((mins / 60)) $((mins % 60)))"
  timing="This session started $(uk "$start" '+%H:%M') on $(uk "$start" '+%Y-%m-%d') and has been running $elapsed."
  [ $mins -ge 90 ] && timing="$timing This session has passed 90 minutes: see the 90-minute signal in sessions.md."
else
  [ -n "$state" ] && echo "$now" > "$state" 2>/dev/null
  timing="Session start time not recorded (the clock hook was not running at start); timing from now."
fi

msg="Clock (read from the system clock): it is now $stamp, UK time. $timing Use this time in records; for any later time, run date again first."
[ -n "$event" ] || event="UserPromptSubmit"
case "$event" in SessionStart|UserPromptSubmit) ;; *) printf '%s\n' "$msg"; exit 0 ;; esac
printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$event" "$msg"
exit 0
