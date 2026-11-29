#!/usr/bin/env bash
# Tests for pre-commit-clock.sh. Each case builds a throwaway git repo in a
# temp folder, stages a file and runs the check with a fake clock.
# Run: bash pre-commit-clock.test.sh   Exit code 0 = all passed.
here="$(cd "$(dirname "$0")" && pwd)"
script="${PRECOMMIT_SCRIPT:-$here/pre-commit-clock.sh}"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; [ -n "${2:-}" ] && echo "       got: $2"; }
[ -f "$script" ] || { bad "script exists at $script"; echo "passed $pass, failed $fail"; exit 1; }

# Fake clock: 2026-11-29 07:50:30 GMT
NOW=1795938630
TODAY=2026-11-29

newrepo() { r="$(mktemp -d)"; git -C "$r" init -q; git -C "$r" config core.autocrlf false; git -C "$r" config user.email t@example.invalid; git -C "$r" config user.name t; echo "$r"; }
# case <name> <expect: pass|block> <file> <content> [committed-content]
case_() {
  local name="$1" expect="$2" file="$3" content="$4" base="${5:-}"
  local r; r="$(newrepo)"
  mkdir -p "$r/$(dirname "$file")"
  if [ -n "$base" ]; then printf '%s\n' "$base" > "$r/$file"; git -C "$r" add -- "$file"; git -C "$r" commit -qm base; fi
  printf '%s\n' "$content" > "$r/$file"; git -C "$r" add -- "$file"
  out="$(cd "$r" && SF_NOW_EPOCH=$NOW bash "$script" 2>&1)"; rc=$?
  rm -rf "$r"
  if [ "$expect" = block ] && [ $rc -ne 0 ]; then ok "$name (blocked)";
  elif [ "$expect" = pass ] && [ $rc -eq 0 ]; then ok "$name (allowed)";
  else bad "$name: expected $expect, exit $rc" "$out"; fi
}

case_ "Future time in a dated table row"            block a.md "| $TODAY 08:05 (UK) | lead |"
case_ "Future time with date in plain prose"         block a.md "Update at 08:05 on $TODAY."
case_ "Time equal to now"                            pass  a.md "| $TODAY 07:50 | x |"
case_ "One minute of slack allowed"                  pass  a.md "| $TODAY 07:51 | x |"
case_ "Two minutes ahead is blocked"                 block a.md "| $TODAY 07:52 | x |"
case_ "Earlier time today is fine"                   pass  a.md "| $TODAY 07:10 | x |"
case_ "Future time on a past date is fine"           pass  a.md "| 2026-11-28 20:57 | x |"
case_ "Future time on a future date is fine (plans)" pass  a.md "Review on 2026-12-01 09:00."
case_ "Time with no date nearby is ignored"          pass  a.md "Meeting usually at 15:00."
case_ "Date two lines above counts as nearby"        block a.md "## $TODAY
Notes
Checked at 09:30."
case_ "Date far above (4+ lines) does not count"     pass  a.md "## $TODAY
one
two
three
four
Checked at 09:30."
case_ "Unchanged context date counts as nearby"      block a.md "## $TODAY
Checked at 09:30." "## $TODAY"
case_ "Unchanged lines are not checked"              pass  a.md "| $TODAY 09:30 |
| 2026-11-28 10:00 |" "| $TODAY 09:30 |"
case_ "Removed lines are not checked"                pass  a.md "## $TODAY" "## $TODAY
Checked at 09:30."
case_ "Today's date in the file name counts"         block "brain/sessions/$TODAY-0744-lead.md" "Started 07:44, wrapped 10:15."
case_ "Other date on the line beats the file name"   pass  "brain/sessions/$TODAY-0744-lead.md" "Carried over from 2026-11-28 21:40."
case_ "Planned time is not a record"                 pass  a.md "$TODAY: next check-in 10:00"
case_ "Deadline wording is not a record"             pass  a.md "$TODAY: decision due 17:00"
case_ "Expiry wording is not a record"               pass  a.md "| $TODAY | bypass expires 23:00 |"
case_ "Seconds form HH:MM:SS is read as HH:MM"       block a.md "$TODAY 08:05:10 log"
case_ "Long number like 1:12:30 is not a time"       pass  a.md "$TODAY ratio 1:12:30 cups 4:30"
case_ "Invalid time 25:99 is ignored"                pass  a.md "$TODAY 25:99"
case_ "Non-Markdown files are not checked"           pass  a.sh "# $TODAY 23:00"
case_ "Two times, one bad, is blocked"               block a.md "| $TODAY 07:00 | $TODAY 09:00 |"
case_ "Windows line endings (CRLF) still checked"   block a.md "$(printf '| %s 08:05 |' "$TODAY")"
case_ "Nothing staged passes"                        pass  a.md ""

# Block message names the file and the time and says how to fix it
r="$(newrepo)"; printf '| %s 08:05 |\n' "$TODAY" > "$r/log.md"; git -C "$r" add log.md
out="$(cd "$r" && SF_NOW_EPOCH=$NOW bash "$script" 2>&1)"; rm -rf "$r"
case "$out" in *log.md*08:05*07:50*) ok "Message names file, bad time and clock time";; *) bad "Message names file, bad time and clock time" "$out";; esac

# Summer time: 2026-07-01 12:00 UTC is 13:00 BST, so 13:00 today is fine and 13:05 is not
NOW=1782907200; TODAY=2026-07-01
case_ "Summer: 13:00 BST is now, allowed"            pass  a.md "| $TODAY 13:00 |"
case_ "Summer: 13:05 BST is blocked"                 block a.md "| $TODAY 13:05 |"

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
