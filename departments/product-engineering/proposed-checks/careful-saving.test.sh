#!/usr/bin/env bash
# Tests for the careful-saving deny rules in careful-saving-deny.json, using
# rule-match.py (a model of Claude Code's matching, from its documentation).
# Run: bash careful-saving.test.sh   Exit code 0 = all passed.
here="$(cd "$(dirname "$0")" && pwd)"
rules="${RULES_FILE:-$here/careful-saving-deny.json}"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; }
[ -f "$rules" ] || { bad "rules file exists at $rules"; echo "passed $pass, failed $fail"; exit 1; }
python -c "import json,sys; json.load(open(sys.argv[1]))" "$rules" 2>/dev/null && ok "rules file is valid JSON" || bad "rules file is valid JSON"

expect() { # expect DENY|ALLOW|MISS <command>
  local want="$1" cmd="$2" got
  got="$(python -I "$here/rule-match.py" "$rules" "$cmd")"
  case "$want" in
    MISS) [ "$got" = ALLOW ] && ok "known gap, not caught by a pattern: $cmd" || bad "known gap now caught (update README): $cmd";;
    *)    [ "$got" = "$want" ] && ok "$want: $cmd" || bad "expected $want, got $got: $cmd";;
  esac
}

# Bulk staging: must be denied
expect DENY 'git add -A'
expect DENY 'git add -A .'
expect DENY 'git add --all'
expect DENY 'git add --all brain/'
expect DENY 'git add .'
expect DENY 'git add . && git commit -m "x"'
expect DENY 'git add -u'
expect DENY 'git add --update'
expect DENY 'git add -v -A'
expect DENY 'git add --verbose --all'
expect DENY 'git add -- .'
expect DENY 'git add -f .'
expect DENY 'cd /c/x && git add -A'
expect DENY 'git status; git add .'
# Commit everything: must be denied
expect DENY 'git commit -a'
expect DENY 'git commit -a -m "x"'
expect DENY 'git commit -am "x"'
expect DENY 'git commit --all -m "x"'
expect DENY 'git commit -m "x" -a'
expect DENY 'git commit -m "x" --all'
expect DENY 'git commit -q -am "x"'
expect DENY 'git commit -m "x" .'
expect DENY 'git commit -- .'
expect DENY 'git add brain/x.md && git commit -am "x"'

# Careful saving: must still be allowed
expect ALLOW 'git add brain/sessions/active.md'
expect ALLOW 'git add -- brain/a.md decisions/log.md'
expect ALLOW 'git add .gitignore'
expect ALLOW 'git add ./brain/a.md'
expect ALLOW 'git add departments/product-engineering/proposed-checks/README.md'
expect ALLOW 'git commit -m "Add clock check"'
expect ALLOW 'git commit --amend -m "x"'
expect ALLOW 'git commit -m "x" -- brain/a.md'
expect ALLOW 'git commit -F msg.txt'
expect ALLOW 'git status'
expect ALLOW 'git diff --cached'
expect ALLOW 'git add -p'

# git -C <path> (Auditor M3): agents use absolute paths, so this form is common
expect DENY 'git -C /c/Users/darry/SaaSFactory add -A'
expect DENY 'git -C . add -A'
expect DENY 'git -C /c/x add -A .'
expect DENY 'git -C /c/x add --all'
expect DENY 'git -C /c/x add .'
expect DENY 'git -C /c/x add ./'
expect DENY 'git -C /c/x add :/'
expect DENY 'git -C /c/x add -u'
expect DENY 'git -C /c/x add --update'
expect DENY 'git -C /c/x add -v -A'
expect DENY 'git -C /c/x add -- .'
expect DENY 'git -C "/c/my repo" add -A'
expect DENY 'cd /tmp && git -C /c/x add -A'
expect DENY 'git -C /c/x commit -a'
expect DENY 'git -C /c/x commit -a -m "x"'
expect DENY 'git -C /c/x commit -am "x"'
expect DENY 'git -C /c/x commit --all -m "x"'
expect DENY 'git -C /c/x commit -m "x" -a'
expect DENY 'git -C /c/x commit -m "x" --all'
expect DENY 'git -C /c/x commit -- .'
expect DENY 'git -C /c/x add brain/a.md && git -C /c/x commit -am "x"'
expect ALLOW 'git -C /c/Users/darry/SaaSFactory add brain/sessions/active.md'
expect ALLOW 'git -C /c/x add .gitignore'
expect ALLOW 'git -C /c/x add ./brain/a.md'
expect ALLOW 'git -C /c/x commit -m "Records update"'
expect ALLOW 'git -C /c/x commit -m "x" -- brain/a.md'
expect ALLOW 'git -C /c/x status'
expect ALLOW 'git -C /c/x add brain/a.md && git -C /c/x commit -m "Records update"'
# Expected false alarms (documented in README.md): the agent rewords the message
expect DENY 'git commit -m "use -a flag"'
expect DENY 'git -C /c/x commit -m "stop git add -A here"'

# Known gaps: a deny pattern cannot catch these (documented in README.md)
expect MISS 'git -c core.x=y add .'
expect MISS 'bash -c "git add -A"'
expect MISS 'git stage -A'
expect MISS 'git add -Av'
expect MISS 'git commit -qam "x"'
expect DENY 'git add ./'
expect DENY 'git add -- :/'
expect DENY 'git add ./'
expect DENY 'git add -- :/'
expect MISS 'git add brain/'
expect MISS 'git ls-files -m | xargs git add'

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
