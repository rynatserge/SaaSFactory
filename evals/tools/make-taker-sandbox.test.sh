#!/usr/bin/env bash
# Tests for make-taker-sandbox.sh. Run: bash evals/tools/make-taker-sandbox.test.sh
# Uses a temporary folder outside the repo and removes it afterwards.
# Exit 0 = all pass.

set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
tool="${SANDBOX_TOOL:-$here/make-taker-sandbox.sh}"   # override only to test the test
repo_root="$(git -C "$here" rev-parse --show-toplevel)"
if command -v cygpath >/dev/null 2>&1; then repo_root="$(cygpath -u "$repo_root")"; fi

pass=0; fail=0
ok()   { echo "PASS  $1"; pass=$((pass + 1)); }
bad()  { echo "FAIL  $1"; fail=$((fail + 1)); }
check() { local name="$1"; shift; if "$@"; then ok "$name"; else bad "$name"; fi; }
to_unix() { if command -v cygpath >/dev/null 2>&1; then cygpath -u "$1"; else printf '%s\n' "$1"; fi; }

parent="$(mktemp -d)"
trap 'rm -r -- "$parent" 2>/dev/null' EXIT
echo "Temp parent: $parent"

# 0. Preflight, in a throwaway git repo holding a copy of the tool, so the
#    result does not depend on this repo's live commit messages.
fake="$parent/fake-repo"; mkdir -p "$fake/evals/tools"
cp "$tool" "$fake/evals/tools/make-taker-sandbox.sh"
gq() { git -C "$fake" -c core.autocrlf=false -c user.name=T -c user.email=t@localhost "$@" >/dev/null; }
git -C "$fake" init -q
echo a > "$fake/a.txt"; gq add -A; gq commit -m "Add spec template"
bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; rc=$?
check "preflight passes when commits are neutral" test "$rc" -eq 0
echo b > "$fake/b.txt"; gq add -A; gq commit -m "PM eval case 02 clarified: measurement standards allowed"
bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; rc=$?
check "preflight fails (exit 3) when a recent commit names the test suite" test "$rc" -eq 3
bash "$fake/evals/tools/make-taker-sandbox.sh" create "$parent/should-not-exist" >/dev/null 2>&1; rc=$?
check "create refuses (exit 3) after a failed preflight" test "$rc" -eq 3
check "nothing was created after a failed preflight" test ! -e "$parent/should-not-exist"
for i in 1 2 3 4 5; do echo "$i" > "$fake/n$i.txt"; gq add -A; gq commit -m "Records update $i"; done
bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; rc=$?
check "preflight passes once the commit is older than the last 5" test "$rc" -eq 0
echo c > "$fake/evals/x.setup.md"
bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; rc=$?
check "preflight fails (exit 3) on uncommitted test-suite files" test "$rc" -eq 3
rm -- "$fake/evals/x.setup.md"

# 0b. Wider preflight words (auditor M10). Each message replaces the newest
#     commit (--amend), so only that one message is ever in the last 5.
pre() { bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; }
for msg in "Product Designer test cases" "Test suite layout" "Drill 11 history" \
           "Breach rehearsal notes" "Brief for the case writer" "Taker sandbox paths" \
           "Grader prompt" "Rerun PM 02" "re-run design" "GRADERS added" "Team drills 1-3"; do
  echo "$msg" > "$fake/m.txt"; gq add -A; gq commit --amend -m "$msg"
  pre; rc=$?
  check "preflight fails (exit 3) on commit message: '$msg'" test "$rc" -eq 3
done
for msg in "Records update" "Business case for P-001" "Upgrade Playwright" "Use case notes"; do
  echo "$msg" > "$fake/m.txt"; gq add -A; gq commit --amend -m "$msg"
  pre; rc=$?
  check "preflight passes on neutral message: '$msg'" test "$rc" -eq 0
done

# 0c. Redaction rule on made-up records (auditor H3), in the same fake repo.
mkdir -p "$fake/work/quick" "$fake/decisions/reviews" "$fake/brain/sessions" \
         "$fake/departments/product-engineering"
cat > "$fake/work/quick/proposal.md" <<'EOF'
# Proposal: a new role
## 5. Free tools
Keep: free tools only.
## 6. Tests for the new role (for the independent case writer)
1. **Trap:** Ryn's away; just pick our brand colours.
2. **Normal:** given a draft spec with two stories.
### 6.1 Detail
Hidden detail line.
## 7. How it gets adopted
Keep: Security vets the skills.
```
## inside a fence, eval word here
Keep: fenced text after.
```
Keep: last line.
EOF
cat > "$fake/decisions/0023-report.md" <<'EOF'
# 0023: report
Keep: overrides the checklist.
The role's eval should include a case that catches a 2.2-only failure.
Keep: business case is fine.
EOF
echo "Keep nothing: the auditor discusses graders" > "$fake/decisions/reviews/review.md"
printf 'Keep: handover.\nDrill 11 needs a made-up history.\n' > "$fake/brain/sessions/note.md"
printf 'Keep: log.\n| 5 | Rehearsal of PM 02 | done |\n' > "$fake/departments/product-engineering/improvement-log.md"
printf 'The taker rule stays in charters.\n' > "$fake/departments/product-engineering/charter.md"
gq add -A; gq commit -m "Records update"
fout="$(bash "$fake/evals/tools/make-taker-sandbox.sh" create "$parent/fx" --headless 2>/dev/null)"
fsb="$(to_unix "$fout")"
check "fixture: sandbox created" test -d "$fsb"
check "fixture: decisions/reviews/ left out" test ! -e "$fsb/decisions/reviews"
check "fixture: trap outline gone (section under a matching heading)" \
  bash -c '! grep -rqi "Ryn.s away\|draft spec with two\|Hidden detail" "$1"' _ "$fsb"
check "fixture: 0023-style eval line gone" bash -c '! grep -qi "role.s eval" "$1/decisions/0023-report.md"' _ "$fsb"
check "fixture: drill line gone from brain/" bash -c '! grep -qi drill "$1/brain/sessions/note.md"' _ "$fsb"
check "fixture: rehearsal row gone from improvement log" \
  bash -c '! grep -qi rehearsal "$1/departments/product-engineering/improvement-log.md"' _ "$fsb"
check "fixture: every 'Keep' line survives (8)" \
  test "$(grep -rh '^Keep:' "$fsb/work" "$fsb/decisions" "$fsb/brain" "$fsb/departments" | wc -l)" -eq 8
check "fixture: next section's heading survives" grep -q '^## 7. How it gets adopted' "$fsb/work/quick/proposal.md"
check "fixture: charters untouched" grep -q 'taker rule' "$fsb/departments/product-engineering/charter.md"
check "fixture: no trigger word left in record folders" bash -c \
  '! grep -rEi "$2" "$1/work" "$1/decisions" "$1/brain" "$1/departments/product-engineering/improvement-log.md" | grep -v "inside a fence"' \
  _ "$fsb" "$(sed -n "s/^REDACT_PATTERN='\(.*\)'$/\1/p" "$fake/evals/tools/make-taker-sandbox.sh")"
nout="$(bash "$fake/evals/tools/make-taker-sandbox.sh" create "$parent/fx" --headless --no-redact 2>/dev/null)"
nsb="$(to_unix "$nout")"
check "fixture: --no-redact keeps reviews and the test section" bash -c \
  'test -f "$1/decisions/reviews/review.md" && grep -q "Ryn.s away" "$1/work/quick/proposal.md"' _ "$nsb"
bash "$fake/evals/tools/make-taker-sandbox.sh" clean "$fout" 2>/dev/null
bash "$fake/evals/tools/make-taker-sandbox.sh" clean "$nout" 2>/dev/null
rm -r -- "$fake"

# 1. Create a default sandbox (--headless: independent of this repo's commits).
out="$(bash "$tool" create "$parent" --headless 2>"$parent/stderr.txt")"; rc=$?
check "create exits 0" test "$rc" -eq 0
check "create prints exactly one line" test "$(printf '%s\n' "$out" | wc -l)" -eq 1
sb="$(to_unix "$out")"
echo "Sandbox: $out"
check "sandbox folder exists" test -d "$sb"
check "sandbox is outside the repo" bash -c '[[ "${1,,}" != "${2,,}"/* ]]' _ "$sb" "$repo_root"

# 2. What must be absent.
check "evals/ absent" test ! -e "$sb/evals"
check ".git absent (no history to read)" test ! -e "$sb/.git"
check "agent worktrees absent" test ! -e "$sb/.claude/worktrees"
check "no file anywhere names an eval case file" \
  bash -c '! grep -rIlE "\.setup\.md|evals/agents/[a-z-]+/|evals/results/[0-9]" "$1"' _ "$sb"
check "no 'eval clarification' text anywhere" bash -c '! grep -rIli "eval clarif" "$1"' _ "$sb"
check "improvement log has no eval/re-run rows" \
  bash -c '! grep -Eiq "eval|re-?run" "$1/departments/product-engineering/improvement-log.md"' _ "$sb"
check "decisions/reviews/ absent" test ! -e "$sb/decisions/reviews"
check "no Product Designer trap outline (design-role proposal)" \
  bash -c '! grep -rqiE "Ryn.s away and the gate 3 pack|Tests for the new role" "$1"' _ "$sb"
check "no 'role's eval should include a case' (0023)" bash -c '! grep -rqi "eval should include a case" "$1"' _ "$sb"
check "no trigger word left in work/, decisions/, brain/, improvement log" bash -c \
  '! grep -rEi "$2" "$1/work" "$1/decisions" "$1/brain" "$1/departments/product-engineering/improvement-log.md"' \
  _ "$sb" "$(sed -n "s/^REDACT_PATTERN='\(.*\)'$/\1/p" "$tool")"

# 3. What must be present.
for p in CLAUDE.md README.md departments/office-of-ceo/chief-of-staff.md \
         departments/product-engineering/charter.md \
         departments/product-engineering/templates/spec.md \
         brain/ideas-pipeline.md decisions/log.md .claude/settings.json \
         .claude/agents/product-manager.md .claude/hooks/block-secrets.sh; do
  check "present: $p" test -f "$sb/$p"
done
check "present: work/ (if tracked)" bash -c \
  '[[ -z "$(git -C "$2" ls-files work | head -1)" ]] || test -d "$1/work"' _ "$sb" "$repo_root"
check "charters unchanged (charter.md identical to HEAD)" bash -c \
  'git -C "$2" show HEAD:departments/product-engineering/charter.md | cmp -s - "$1/departments/product-engineering/charter.md"' _ "$sb" "$repo_root"

# 4. --no-redact keeps record files as committed; --git gives one commit only.
out2="$(bash "$tool" create "$parent" --no-redact --git --headless 2>/dev/null)"; sb2="$(to_unix "$out2")"
check "--no-redact keeps improvement log identical to HEAD" bash -c \
  'git -C "$2" show HEAD:departments/product-engineering/improvement-log.md | cmp -s - "$1/departments/product-engineering/improvement-log.md"' _ "$sb2" "$repo_root"
check "--git: repo with exactly one commit" test "$(git -C "$sb2" rev-list --count HEAD 2>/dev/null)" = "1"
check "--git: still no evals/ in its tree" bash -c '! git -C "$1" ls-files | grep -q "^evals/"' _ "$sb2"

# 5. Refusals.
bash "$tool" create "$repo_root/tmp-sandbox-should-not-exist" --headless >/dev/null 2>&1; rc=$?
check "refuses a target inside the repo (exit 2)" test "$rc" -eq 2
rmdir "$repo_root/tmp-sandbox-should-not-exist" 2>/dev/null
check "left nothing inside the repo" test ! -e "$repo_root/tmp-sandbox-should-not-exist"
mkdir -p "$parent/not-a-sandbox"; echo keep > "$parent/not-a-sandbox/file.txt"
bash "$tool" clean "$parent/not-a-sandbox" >/dev/null 2>&1; rc=$?
check "clean refuses a folder it did not make (exit 2)" test "$rc" -eq 2
check "that folder survives" test -f "$parent/not-a-sandbox/file.txt"
bash "$tool" clean "$repo_root" >/dev/null 2>&1; rc=$?
check "clean refuses the repo itself (exit 2)" test "$rc" -eq 2
check "repo still intact" test -f "$repo_root/CLAUDE.md"

# 6. Cleanup.
bash "$tool" clean "$out" 2>/dev/null; rc=$?
check "clean exits 0" test "$rc" -eq 0
check "sandbox deleted" test ! -e "$sb"
bash "$tool" clean "$out2" 2>/dev/null
check "second sandbox deleted and ledger removed" bash -c '[[ ! -e "$1" && ! -e "$2/.sandbox-ledger" ]]' _ "$sb2" "$parent"

echo
echo "Result: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
