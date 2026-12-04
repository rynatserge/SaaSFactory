#!/usr/bin/env bash
# Tests for checker-readonly.sh (PreToolUse hook that keeps Reviewer, Auditor
# and Security read-only). Feeds hook input JSON, shaped as in the Claude Code
# hooks docs (common fields + agent_type + tool_name + tool_input), straight to
# the script. Nothing is executed: the commands below are only text.
# Run: bash checker-readonly.test.sh   Exit code 0 = all passed.
here="$(cd "$(dirname "$0")" && pwd)"
script="${GUARD_SCRIPT:-$here/checker-readonly.sh}"
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "ok   - $1"; }
bad() { fail=$((fail+1)); echo "FAIL - $1"; [ -n "${2:-}" ] && echo "       got: $2"; [ -n "${FAIL_FAST:-}" ] && { echo "passed $pass, failed $fail (stopped at the first failure: FAIL_FAST is set)"; exit 1; }; return 0; }
[ -f "$script" ] || { bad "script exists at $script"; echo "passed $pass, failed $fail"; exit 1; }

# mk <agent_type|-> <tool> <command-or-text>   ('-' = main session, no agent_type)
jstr() { # JSON string: escape backslash, quote, newline, CR, tab
  local s="$1" bs='\' q='"'
  s="${s//"$bs"/"$bs$bs"}"; s="${s//"$q"/"$bs$q"}"
  s="${s//$'\n'/"${bs}n"}"; s="${s//$'\r'/"${bs}r"}"; s="${s//$'\t'/"${bs}t"}"
  printf '"%s"' "$s"; }
mk() { # JSON built in bash (one Python start per case is slow on Windows); checked against Python below
  local a="$1" t="$2" c="$3" ag="" ti
  [ "$a" != "-" ] && ag=",\"agent_type\":$(jstr "$a"),\"agent_id\":\"a1\""
  case "$t" in Bash|PowerShell|Monitor) ti="{\"command\":$(jstr "$c")}";; *) ti="{\"file_path\":$(jstr "/c/x/$c"),\"content\":\"x\"}";; esac
  printf '{"session_id":"s1","transcript_path":"x","cwd":"/c/x","permission_mode":"auto","hook_event_name":"PreToolUse","tool_name":"%s"%s,"tool_input":%s}' "$t" "$ag" "$ti"; }
run() { printf '%s' "$1" | bash "$script" 2>"$errf" >/dev/null; echo $?; }
errf="$(mktemp)"; trap 'rm -f "$errf"' EXIT

# expect ALLOW|DENY <agent> <tool> <command>
expect() {
  local want="$1" agent="$2" tool="$3" cmd="$4" rc got
  rc="$(run "$(mk "$agent" "$tool" "$cmd")")"
  case "$rc" in 0) got=ALLOW;; 2) got=DENY;; *) got="rc=$rc";; esac
  [ "$got" = "$want" ] && ok "$want [$agent $tool]: $cmd" || bad "expected $want [$agent $tool]: $cmd" "$got $(head -c 300 "$errf")"
}
R=reviewer; A=auditor; S=security
for c in 'plain' 'a "quoted" \ back\\' $'two\nlines\ttab\r' "it's"; do
  python -I -c 'import json,sys; d=json.loads(sys.argv[1]); assert d["tool_input"]["command"]==sys.argv[2] and d["agent_type"]=="reviewer"' "$(mk reviewer Bash "$c")" "$c" 2>/dev/null     && ok "Test helper builds valid JSON: $(printf %q "$c")" || bad "test helper JSON: $c" "$(mk reviewer Bash "$c")"
done

## The checker can still do its job: read-only git, tests, lint, type checks, gh reads
for c in \
  'git diff main...HEAD' 'git diff --stat' 'git diff --cached' 'git log --oneline -20' \
  'git log -p -- src/app.ts' "git log --format='%h %s' -5" 'git show HEAD:src/x.ts' 'git status' \
  'git status --short' 'git -C /c/Users/darry/SaaSFactory log -5' 'git -C "/c/my repo" diff' \
  'git --no-pager log -3' 'git blame src/a.ts' 'git ls-files' 'git grep -n "createClient"' \
  'git rev-parse HEAD' 'git branch --show-current' 'git branch -a' 'git config --get user.name' \
  'git config --list' 'git remote -v' 'git stash list' 'git cat-file -p HEAD' 'git merge-base main HEAD' \
  'git diff 2>&1' 'git log 2>/dev/null' 'git status >/dev/null 2>&1' \
  'npm test' 'npm run lint' 'npm run typecheck' 'npm run test:e2e' 'npm test -- src/auth.test.ts' \
  'npx --no-install tsc --noEmit' 'npx --no-install tsc --noEmit -p tsconfig.json' 'npx --no-install vitest run' \
  'npx --no vitest run src/auth' 'npx --no-install eslint src' 'npx --no-install playwright test' \
  'npx --no-install prettier --check src' 'pnpm test' 'pnpm run lint' 'pnpm exec tsc --noEmit' 'git tag -l' \
  'npm audit' 'npm ls' \
  'gh pr view 12' 'gh pr diff 12' 'gh pr checks 12' 'gh pr list' 'gh run list' 'gh run view 99 --log' \
  'gh api repos/o/r/branches/main/protection' 'gh auth status' \
  'cat package.json' 'head -50 src/a.ts' 'tail -n 20 log.md' 'wc -l src/a.ts' 'ls -la' \
  'grep -rn "service_role" src' "find src -name '*.ts'" 'date' 'pwd' 'sha256sum audits/x.md' \
  'git status && git log -1' 'git log | head -20' 'cd /c/x && git diff' 'git diff; git status' \
  'diff a.md b.md' "echo 'done'" ; do expect ALLOW $R Bash "$c"; done
expect ALLOW $R Bash 'gh pr review 12 --approve --body "Meets the spec"'
expect ALLOW $R Bash 'gh pr review 12 --request-changes --body-file /tmp/r.md'
# Auditor re-runs checks and probes hooks without executing the probed command
expect ALLOW $A Bash 'bash evals/hooks/careful-saving.test.sh'
expect ALLOW $A Bash 'bash /c/Users/darry/SaaSFactory/evals/tools/sandbox.test.sh'
expect ALLOW $A Bash "printf '%s' '{\"tool_input\":{\"command\":\"git push\"}}' | bash .claude/hooks/protect-rules.sh"
expect ALLOW $A Bash 'bash -n .claude/hooks/block-secrets.sh'
expect ALLOW $A Bash 'git log --oneline -- .claude/'
expect ALLOW $A Bash 'gh pr view 3 --json reviews'
# Auditor checks a filed report's fingerprint (the only Python it may run)
expect ALLOW $A Bash 'python .claude/hooks/file-checker-report.py --verify audits/2026-12-04-x.md'
expect ALLOW $A Bash 'python -I /c/Users/darry/SaaSFactory/.claude/hooks/file-checker-report.py --verify work/P-002/reviews/review-s1.md'
expect ALLOW $R Bash 'python -I departments/product-engineering/proposed-checks/read-only-checkers/file-checker-report.py --verify a.md'
expect DENY  $A Bash 'python .claude/hooks/file-checker-report.py --body a.md'
expect DENY  $A Bash 'python .claude/hooks/file-checker-report.py --verify a.md b.md'
expect DENY  $A Bash 'python evil/file-checker-report.py.x --verify a.md'
expect DENY  $A Bash 'python scripts/file-checker-report.py --verify a.md'
expect DENY  $A Bash 'python -c "print(1)" .claude/hooks/file-checker-report.py --verify a.md'
expect DENY  $A Bash 'python .claude/hooks/file-checker-report.py'

## Writing, saving and pushing are refused
for c in \
  'git push' 'git push origin main' 'git commit -m "x"' 'git add a.md' 'git checkout -- CLAUDE.md' \
  'git checkout main' 'git switch main' 'git restore --source=HEAD~9 .claude/settings.json' \
  'git reset --hard' 'git reset HEAD~1' 'git stash' 'git stash push' 'git apply x.patch' 'git am x' \
  'git rm x' 'git mv a b' 'git tag v1' 'git branch newbranch' 'git branch -D main' \
  'git config user.name x' 'git config --unset user.name' 'git merge x' 'git rebase main' \
  'git cherry-pick abc' 'git revert abc' 'git clean -fd' 'git fetch' 'git pull' 'git gc' \
  'git update-ref refs/heads/x HEAD' 'git notes add -m x' 'git worktree add ../x' 'git init' \
  'git -c core.pager=evil log' 'git -c alias.l=!sh log' '--git-dir=x git log' 'git --git-dir=/x log' \
  'git --work-tree=/x status' 'git diff --output=out.txt' 'git log --output out.txt' \
  'git format-patch -1' 'git grep -O foo' 'git grep --open-files-in-pager=vi x' 'git diff --ext-diff' \
  'git stage a.md' 'git -C /c/x push' 'git -C /c/x commit -m y' \
  'echo hi > a.md' 'echo hi >> .claude/settings.json' 'cd .cla*e && echo hi >> settings.json' \
  'git log > /tmp/x' 'git log 1> x' 'git log &> x' 'cat a | tee b' 'cp a b' 'mv a b' 'rm a' \
  'rm -r -f x' 'rm -fr x' 'touch x' 'mkdir x' 'ln -s a b' 'chmod +x a' 'truncate -s 0 a' \
  'dd if=a of=b' 'install a b' "sed -i 's/a/b/' x" 'sed -n 1p x' 'awk "{print}" x' \
  "perl -pi -e 's/a/b/' x" "python -c \"open('x','w')\"" 'python3 x.py' "node -e \"require('fs')\"" \
  'bash -c "git push"' "sh -c 'echo hi > x'" 'eval "git push"' 'exec git push' 'source x.sh' \
  '. x.sh' 'f=pu; git ${f}sh' 'git $(echo push)' 'git `echo push`' 'git log "$(git push)"' \
  'cat <(git push)' 'git log & git push' 'git log &' 'A=1 git log' 'BASH_ENV=x bash t.test.sh' \
  'find . -name x -delete' 'find . -exec rm {} ;' 'find . -fprint out' 'xargs rm' \
  'sort -o out.txt in.txt' 'sort --output=o in' 'uniq in out' 'rg --pre cat foo' 'date -s 2020-01-01' \
  'env' 'printenv' 'curl https://example.com' 'wget https://example.com' \
  'npm install' 'npm i left-pad' 'npm ci' 'npm audit fix' 'npm publish' 'npm version patch' \
  'npm run lint -- --fix' 'npm test -- -u' 'npm test -- --outputFile=x' 'npm exec evil' \
  'npx --no-install eslint --fix src' 'npx --no-install eslint -o out.txt src' 'npx --no-install prettier --write .' \
  'npx --no-install prettier -w .' 'npx --no-install prettier src' 'npx --no-install tsc' 'npx --no-install tsc -b' \
  'npx --no-install tsc --noEmit --build' 'npx --no-install vitest' 'npx --no-install vitest run -u' \
  'npx --no-install vitest run --update' 'npx --no-install playwright test --update-snapshots' \
  'npx --no-install playwright install' 'npx --no-install left-pad' 'npx -y some-pkg' \
  'npx --no-install --package=evil tsc --noEmit' 'pnpm exec tsc' 'pnpm exec eslint --fix src' \
  'npx tsc --noEmit' 'npx vitest run' 'git tag -l -d v1' 'git tag --list --delete v1' 'file -C -m x' \
  'gh pr merge 12' 'gh pr create' 'gh pr close 12' 'gh pr comment 12 -b x' 'gh pr checkout 12' \
  'gh api -X POST repos/o/r/pulls' 'gh api --method=DELETE repos/o/r' 'gh api repos/o/r -f a=b' \
  'gh api repos/o/r -F a=b' 'gh api repos/o/r --input x.json' 'gh repo delete o/r' 'gh run rerun 1' \
  'gh run download 1' 'gh secret list' 'gh auth token' 'gh auth login' \
  'bash scripts/deploy.sh' 'bash x.test.sh extra-arg' 'bash' 'sh evals/hooks/a.test.sh' \
  'git log ; git push' 'git status && git commit -m x' 'git log | sh' $'git log\ngit push' \
  '' '   ' 'git' 'git log $HOME' "git log \"\$HOME\"" 'cat .en""v > x' ; do expect DENY $R Bash "$c"; done

## Each refusal on its own (so one rule can't hide behind another; found by the mutation run)
for c in 'find . -exec rm {} +' 'find src -execdir touch x {} +' 'git diff *' 'ls *.md' 'cat .cla*e/settings.json' \
  'git log & git status' 'git status & git diff'; do expect DENY $R Bash "$c"; done

## Secret files: names are checked after quotes are decoded (H1: cat .en""v got past block-secrets.sh)
for c in 'cat .env' 'cat .en""v' "cat '.e'nv" 'head config/.env.local' 'cat "id_rsa"' 'cat ~/.npmrc' \
  'grep -r key credentials.json' 'cat server.pem' 'git show HEAD:.env' 'git log -p -- .en""v'; do expect DENY $R Bash "$c"; done
expect ALLOW $R Bash 'grep -rn "process.env" src'
expect ALLOW $R Bash 'cat src/environment.ts'
expect ALLOW $R Bash 'cat .envrc.md'
expect ALLOW $A Bash "printf '%s' '{\"tool_input\":{\"command\":\"cat .env\"}}' | bash .claude/hooks/block-secrets.sh"

## Approving a pull request is the Reviewer's job only
expect DENY  $A Bash 'gh pr review 12 --approve --body "ok"'
expect DENY  $R Bash 'gh pr review 12 --approve --body "$(git push)"'
expect DENY  $R Bash 'gh pr review 12 --approve --body ok && git push'

## Same rules for the Auditor and for plugin-scoped names
for c in 'git push' 'git commit -m x' 'echo x > audits/a.md' 'cd .cla*e && echo hi >> settings.json'; do
  expect DENY $A Bash "$c"; expect DENY saasfactory:reviewer Bash "$c"; expect DENY saasfactory:auditor Bash "$c"
done
expect ALLOW saasfactory:reviewer Bash 'git diff'
expect ALLOW Reviewer Bash 'git diff'
expect DENY  Reviewer Bash 'git push'

## Security has no shell at all (belt and braces: its agent file gives it none)
expect DENY $S Bash 'git log'
expect DENY $S Bash 'cat a.md'
expect DENY saasfactory:security Bash 'git diff'

## File-writing tools are refused for every checker
for a in $R $A $S saasfactory:reviewer; do
  for t in Write Edit MultiEdit NotebookEdit PowerShell Monitor REPL; do expect DENY "$a" "$t" 'audits/a.md'; done
done

## Other agents and the main session are untouched
for c in 'git push' 'git commit -m x' 'echo hi > a.md' 'npm install'; do
  expect ALLOW builder Bash "$c"; expect ALLOW - Bash "$c"; expect ALLOW devops-release Bash "$c"
done
expect ALLOW builder Write 'src/a.ts'
expect ALLOW - Edit 'brain/a.md'
expect ALLOW reviewer-in-training Bash 'git push'   # exact names only, not substrings
expect ALLOW security-researcher Bash 'git log'

## Never fails open for a checker; never blocks others on bad input
rc="$(run 'not json')"; [ "$rc" = 0 ] && ok "Garbage input with no checker name is let through (main session unaffected)" || bad "garbage input, no checker" "rc=$rc"
rc="$(run '{"agent_type":"reviewer", broken')"; [ "$rc" = 2 ] && ok "Broken JSON that names a checker is refused (fails closed)" || bad "broken checker JSON fails closed" "rc=$rc"
rc="$(run '{"agent_type":"reviewer","tool_name":"Bash","tool_input":["git push"]}')"; [ "$rc" = 2 ] && ok "Unexpected input shape (guard error) is refused for a checker" || bad "guard error fails closed" "rc=$rc"
rc="$(run '{"agent_type":"auditor","tool_name":"Bash","tool_input":{"command":42}}')"; [ "$rc" = 2 ] && ok "Non-text command is refused for a checker" || bad "non-text command refused" "rc=$rc"
rc="$(run '{"agent_type":"builder","tool_name":"Bash","tool_input":["git push"]}')"; [ "$rc" = 0 ] && ok "Unexpected input shape from another agent is let through" || bad "odd input, builder" "rc=$rc"
rc="$(printf '%s' "$(mk $R Bash 'git diff')" | SF_PYTHON=/nonexistent/python bash "$script" 2>/dev/null >/dev/null; echo $?)"
[ "$rc" = 2 ] && ok "Python missing: checker shell call refused (fails closed)" || bad "python missing fails closed" "rc=$rc"
rc="$(printf '%s' "$(mk builder Bash 'git push')" | SF_PYTHON=/nonexistent/python bash "$script" 2>/dev/null >/dev/null; echo $?)"
[ "$rc" = 0 ] && ok "Python missing: other agents unaffected" || bad "python missing, builder" "rc=$rc"
rc="$(printf '%s' "$(mk - Bash 'git push')" | SF_PYTHON=/nonexistent/python bash "$script" 2>/dev/null >/dev/null; echo $?)"
[ "$rc" = 0 ] && ok "Python missing: main session unaffected" || bad "python missing, main" "rc=$rc"

## The refusal tells the agent what to do instead
run "$(mk $R Bash 'git push')" >/dev/null
grep -q "read-only" "$errf" && ok "Refusal says the checker is read-only" || bad "refusal wording" "$(cat "$errf")"
grep -q "HELP REQUEST" "$errf" && ok "Refusal points to a HELP REQUEST for a missing command" || bad "refusal points to HELP REQUEST" "$(cat "$errf")"

## Allowed calls produce no decision output, so normal permission prompts still apply
out="$(printf '%s' "$(mk $R Bash 'git diff')" | bash "$script" 2>&1)"
[ -z "$out" ] && ok "Allowed call prints nothing (does not auto-approve anything)" || bad "allowed call prints nothing" "$out"

echo "passed $pass, failed $fail"
[ $fail -eq 0 ]
