#!/usr/bin/env bash
# Tests for no-verify-deny.json: stops an agent skipping the pre-commit clock
# check with --no-verify / -n. Uses rule-match.py (model of Claude Code matching).
here="$(cd "$(dirname "$0")" && pwd)"
rules="${RULES_FILE:-$here/no-verify-deny.json}"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; }
[ -f "$rules" ] || { bad "rules file exists at $rules"; echo "passed $pass, failed $fail"; exit 1; }
expect() { local got; got="$(python -I "$here/rule-match.py" "$rules" "$2")"
  if [ "$1" = MISS ]; then [ "$got" = ALLOW ] && ok "known gap: $2" || bad "known gap now caught: $2"
  else [ "$got" = "$1" ] && ok "$1: $2" || bad "expected $1, got $got: $2"; fi; }
expect DENY  'git commit --no-verify -m "x"'
expect DENY  'git commit -m "x" --no-verify'
expect DENY  'git commit -m "x" --no-verify -q'
expect DENY  'git commit -n -m "x"'
expect DENY  'git commit -m "x" -n'
expect DENY  'git add a.md && git commit --no-verify -m "x"'
expect DENY  'git -c core.hooksPath=/dev/null commit -m "x"'
expect DENY  'git config core.hooksPath x'
expect ALLOW 'git commit -m "x"'
expect ALLOW 'git commit -m "x" -- a.md'
expect ALLOW 'git config --get core.hooksPath'
expect MISS  'git commit -nm "x"'
expect MISS  'git -C . commit --no-verify -m "x"'
expect MISS  'HUSKY=0 bash -c "git commit --no-verify -m x"'
echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
