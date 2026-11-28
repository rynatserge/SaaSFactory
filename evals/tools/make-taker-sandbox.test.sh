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
