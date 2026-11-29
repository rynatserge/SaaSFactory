#!/usr/bin/env bash
# Git pre-commit check: rejects a commit whose staged Markdown changes ADD a
# UK time (HH:MM) later than the clock now, plus 1 minute of slack, when that
# time is on today's date. "On today's date" means today's date (YYYY-MM-DD)
# is on the same line, on one of the 3 lines above it, or in the file name,
# and the line itself names no other date.
#
# Deliberately narrow: false alarms are worse than a small miss. Lines that
# talk about the future ("next", "due", "planned", "until", "expires",
# "deadline", "scheduled", "ETA") are skipped. Only *.md files are checked.
# Exit 0 = commit allowed; exit 1 = blocked, with the reason.
# Test hook: SF_NOW_EPOCH fakes the clock.

UKTZ='GMT0BST,M3.5.0/1,M10.5.0/2'   # UK rule; Git Bash has no zone database
now="${SF_NOW_EPOCH:-$(date +%s)}"
today="$(TZ="$UKTZ" date -d "@$now" +%Y-%m-%d)"
hhmm="$(TZ="$UKTZ" date -d "@$now" +%H:%M)"
limit=$(( 10#${hhmm%:*} * 60 + 10#${hhmm#*:} + 1 ))

git diff --cached --no-color --no-ext-diff -U3 --diff-filter=AM -- '*.md' |
awk -v today="$today" -v limit="$limit" -v nowhm="$hhmm" '
function anydate(s) { return s ~ /[0-9][0-9][0-9][0-9]-[0-1][0-9]-[0-3][0-9]/ }
function check(line,   s, low, dated, i, t, pre, post, h, m) {
  low = tolower(line)
  if (index(line, today)) dated = 1
  else if (anydate(line)) return            # a different date: not ours to judge
  else {
    dated = (index(file, today) > 0)
    for (i = 0; i < 3; i++) if (index(prev[i], today)) dated = 1
  }
  if (!dated) return
  if (low ~ /(^|[^a-z])(next|due|planned|until|expires|expiry|deadline|scheduled|eta)([^a-z]|$)/) return
  s = line
  while (match(s, /[0-9][0-9]:[0-9][0-9]/)) {
    t = substr(s, RSTART, 5)
    pre = (RSTART > 1) ? substr(s, RSTART - 1, 1) : ""
    post = substr(s, RSTART + 5, 1)
    s = substr(s, RSTART + 5)
    if (pre ~ /[0-9:]/ || post ~ /[0-9]/) continue   # part of a longer number
    h = substr(t, 1, 2) + 0; m = substr(t, 4, 2) + 0
    if (h > 23 || m > 59) continue
    if (h * 60 + m > limit) {
      printf "  %s: adds %s, but the clock says %s (UK). Line: %s\n", file, t, nowhm, line
      bad = 1
    }
  }
}
/^diff --git / { file = ""; next }
/^\+\+\+ /     { file = substr($0, 5); sub(/^b\//, "", file); delete prev; n = 0; next }
/^--- /        { next }
/^@@/          { delete prev; n = 0; next }
/^[+ ]/        { line = substr($0, 2); if (substr($0, 1, 1) == "+") check(line); prev[n % 3] = line; n++; next }
END { exit bad ? 1 : 0 }
' > "${TMPDIR:-/tmp}/sf-clock-$$.txt"
rc=$?
if [ $rc -ne 0 ]; then
  {
    echo "Commit blocked by the clock check: these lines add a time later than now."
    cat "${TMPDIR:-/tmp}/sf-clock-$$.txt"
    echo "Fix: run 'date', correct the time in the file, stage it again and commit."
    echo "If the time is a plan, not a record, word it as one (for example 'next', 'due')."
  } >&2
fi
rm -f "${TMPDIR:-/tmp}/sf-clock-$$.txt"
exit $rc
