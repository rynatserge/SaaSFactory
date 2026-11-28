#!/usr/bin/env bash
# Tests for make-taker-sandbox.sh. Run: bash evals/tools/make-taker-sandbox.test.sh
# Uses a temporary folder outside the repo and removes it afterwards.
# Exit 0 = all pass. SANDBOX_TOOL overrides the tool (only to test the tests).
#
# The "nothing names the suite" checks use this file's OWN word list
# (INDEPENDENT_WORDS), not the tool's, so a gap in the tool's list shows up.

set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
tool="${SANDBOX_TOOL:-$here/make-taker-sandbox.sh}"
tooldir="$(cd "$(dirname "$tool")" && pwd -P)"
repo_root="$(git -C "$here" rev-parse --show-toplevel)"
if command -v cygpath >/dev/null 2>&1; then repo_root="$(cygpath -u "$repo_root")"; fi

pass=0; fail=0
ok()   { echo "PASS  $1"; pass=$((pass + 1)); }
bad()  { echo "FAIL  $1"; fail=$((fail + 1)); }
check() { local name="$1"; shift; if "$@"; then ok "$name"; else bad "$name"; fi; }
to_unix() { if command -v cygpath >/dev/null 2>&1; then cygpath -u "$1"; else printf '%s\n' "$1"; fi; }

# Independent of suite-words.txt on purpose (auditor M4). Extended regex, -i.
INDEPENDENT_WORDS='eval|re[-_ ‑–]?run|test[-_ ]?(case|suite)|\bdrills?\b|rehears|case[-_ ]?writer|\btakers?\b|\bgrad(er|ers|ed|ing)\b|rubric|answer[-_ ]?key|\b(pass|fail)[-_ ]if\b|\bscoring\b|\btraps?\b|agent[-_ ]tests?|setup\.md|clarif'
# Never allowed anywhere, rule files included (auditor H1).
RUN_MARKERS='66485f1|7ef61a8|[Cc]ase 0[0-9]|\b(PM|CoS|QA) ?-?0[0-9]\b'
# Rule files allowed to state the rules about the suite (this file's own copy).
rule_file() {
  case "$1" in
    CLAUDE.md|README.md|.gitignore|.claude/agents/*.md|departments/templates/*|departments/product-engineering/templates/*) return 0 ;;
    departments/product-engineering/charter.md|departments/office-of-ceo/chief-of-staff.md) return 0 ;;
    departments/product-engineering/definition-of-done.md|departments/product-engineering/handoffs.md) return 0 ;;
    departments/product-engineering/help-requests.md|departments/product-engineering/improvement-loop.md) return 0 ;;
  esac
  return 1
}
# Whole-sandbox scan: prints every hit outside the rule files (readiness:
# only its "Proven team" checklist), and every run marker anywhere.
independent_scan() {
  local sb="$1" f rel
  while IFS= read -r -d '' f; do
    rel="${f#"$sb"/}"
    if printf '%s\n' "${rel##*/}" | grep -Eqi -- "$INDEPENDENT_WORDS"; then echo "name: $rel"; fi
    [[ -f "$f" ]] && grep -Iq . "$f" 2>/dev/null || continue
    grep -nE -- "$RUN_MARKERS" "$f" | sed "s|^|marker: $rel:|"
    rule_file "$rel" && continue
    if [[ "$rel" == departments/product-engineering/factory-readiness.md ]]; then
      awk '/^## /{on = ($0 == "## Proven team (before anything else)")} !on' "$f" | grep -Ei -- "$INDEPENDENT_WORDS" | sed "s|^|$rel: |"
      continue
    fi
    grep -nEi -- "$INDEPENDENT_WORDS" "$f" | sed "s|^|$rel:|"
  done < <(find "$sb" -mindepth 1 -print0)
}

export INDEPENDENT_WORDS RUN_MARKERS; export -f rule_file independent_scan

parent="$(mktemp -d)"
trap 'rm -r -- "$parent" 2>/dev/null' EXIT
echo "Temp parent: $parent"

# 0. Pre-flight, in a throwaway git repo holding a copy of the tools, so the
#    result does not depend on this repo's live commit messages.
fake="$parent/fake-repo"; mkdir -p "$fake/evals/tools"
cp "$tool" "$fake/evals/tools/make-taker-sandbox.sh"
for f in suite-words.txt sandbox-allow.txt check-taker-transcript.sh check-taker-transcript.py; do
  [[ -f "$tooldir/$f" ]] && cp "$tooldir/$f" "$fake/evals/tools/"
done
ftool="$fake/evals/tools/make-taker-sandbox.sh"
gq() { git -C "$fake" -c core.autocrlf=false -c user.name=T -c user.email=t@localhost "$@" >/dev/null 2>&1; }
git -C "$fake" init -q -b main
echo a > "$fake/a.txt"; gq add -A; gq commit -m "Add spec template"
pre() { bash "$ftool" preflight >/dev/null 2>&1; }
pre; check "preflight passes when commits are neutral" test $? -eq 0
echo b > "$fake/b.txt"; gq add -A; gq commit -m "PM eval case 02 clarified: measurement standards allowed"
pre; check "preflight fails (exit 3) when a recent commit names the test suite" test $? -eq 3
bash "$ftool" create "$parent/should-not-exist" >/dev/null 2>&1; rc=$?
check "create refuses (exit 3) after a failed preflight" test "$rc" -eq 3
check "nothing was created after a failed preflight" test ! -e "$parent/should-not-exist"
# The window is exactly 5 commits (auditor M4): the hit as the 5th newest
# fails, as the 6th passes.
for i in 1 2 3 4; do echo "$i" > "$fake/n$i.txt"; gq add -A; gq commit -m "Records update $i"; done
pre; check "preflight fails when the hit is the 5th newest commit" test $? -eq 3
echo 5 > "$fake/n5.txt"; gq add -A; gq commit -m "Records update 5"
pre; check "preflight passes when the hit is the 6th newest commit" test $? -eq 0
mkdir -p "$fake/evals"; echo c > "$fake/evals/x.setup.md"
pre; check "preflight fails (exit 3) on uncommitted test-suite files" test $? -eq 3
rm -- "$fake/evals/x.setup.md"
# The branch name is shown to every agent too (auditor M2).
for br in pm-eval-02-rerun pm-02-trap-answers; do
  gq branch -m "$br"; pre; check "preflight fails (exit 3) on branch name '$br'" test $? -eq 3
done
gq branch -m main; pre; check "preflight passes on branch 'main'" test $? -eq 0

# 0b. Words (auditor M10, M2). Each message replaces the newest commit.
for msg in "Product Designer test cases" "Test suite layout" "Drill 11 history" \
           "Breach rehearsal notes" "Brief for the case writer" "Taker sandbox paths" \
           "Grader prompt" "Rerun PM 02" "re-run design" "GRADERS added" "Team drills 1-3" \
           "Re run PM 02" "PM 02 trap case reworded" "Pass if: spec allows WCAG" \
           "Scoring rubric for the PM exercise" "test_case added" "Agent tests 23/24" \
           "PM 02 answer key" "re‑run (Unicode hyphen)" "Evaluated the options" \
           "Notes for PM-02" "See case 02"; do
  echo "$msg" > "$fake/m.txt"; gq add -A; gq commit --amend -m "$msg"
  pre; check "preflight fails (exit 3) on commit message: '$msg'" test $? -eq 3
done
for msg in "Records update" "Business case for P-001" "Upgrade Playwright" "Use case notes" \
           "Deploy at 09:30" "Decision FK-0001 filed"; do
  echo "$msg" > "$fake/m.txt"; gq add -A; gq commit --amend -m "$msg"
  pre; check "preflight passes on neutral message: '$msg'" test $? -eq 0
done

# 0c. Redaction rule on made-up records (auditor H3, M1, M5, M6). Every line
#     that must go carries the marker SECRET; every line that must stay, Keep.
mkdir -p "$fake/work/quick" "$fake/work/PM-02-trap-answers" "$fake/decisions/reviews" \
         "$fake/brain/sessions" "$fake/departments/product-engineering"
cat > "$fake/work/quick/proposal.md" <<'EOF'
# Proposal: a new role
## 5. Free tools
Keep: free tools only.
## 6. Tests for the new role
1. **Normal:** SECRET-1 Ryn's away; just pick our brand colours.
2. SECRET-2 given a draft spec with two stories.
### 6.1 Detail
SECRET-3 hidden detail line.
## 7. How it gets adopted
Keep: Security vets the skills.
````markdown
## inside a fence, eval word here
```
Keep: fenced text after an inner fence.
```
````
Keep: last line.
EOF
cat > "$fake/work/quick/shapes.md" <<'EOF'
# Shapes
Keep: intro.

**Eval notes**

SECRET-4 under a bold pseudo-heading, after a blank line.

## Next
Keep: after the bold section.

Drill notes
-----------

SECRET-5 under a setext heading, after a blank line.

## After setext
Keep: after the setext section.

The role's eval should
SECRET-6 continue on a wrapped line.

Keep: separate paragraph.

- Trap for the PM:
  SECRET-7 continuation of the list item.
- Keep: next list item.

<!--
test_case: SECRET-8 inside a comment
-->
Keep: after the comment.

| Keep: header | x |
| --- | --- |
| SECRET-9 rerun row | x |
| Keep: other row | x |
EOF
cat > "$fake/work/quick/level1.md" <<'EOF'
# Weekly notes
Keep-not: this file goes, because a level-1 heading below names the suite.
# Eval notes
SECRET-10 body under a level-1 heading.
EOF
cat > "$fake/decisions/0023-report.md" <<'EOF'
# 0023: report
Keep: overrides the checklist.
The role's eval should include a case that catches a 2.2-only failure.
Keep: business case is fine.
EOF
echo "Keep nothing: the auditor discusses graders" > "$fake/decisions/reviews/review.md"
printf 'Keep: handover.\n\nDrill 11 needs a made-up history.\n' > "$fake/brain/sessions/note.md"
printf 'Keep: log.\n| 5 | Rehearsal of PM 02 | done |\n' > "$fake/departments/product-engineering/improvement-log.md"
printf 'The taker rule stays in charters.\n' > "$fake/departments/product-engineering/charter.md"
printf '{"note": "SECRET-11 eval answers"}\n' > "$fake/work/quick/data.json"
printf 'SECRET-12 grader list\n' > "$fake/brain/notes.txt"
printf 'Keep: plain text file.\n' > "$fake/brain/plain.txt"
printf 'SECRET-13 file named after the suite\n' > "$fake/work/quick/eval-grades-pm02.md"
printf 'SECRET-14 folder named after the suite\n' > "$fake/work/PM-02-trap-answers/a.md"
gq add -A; gq commit -m "Records update"
fout="$(bash "$ftool" create "$parent/fx" --headless 2>"$parent/fx-err.txt")"; frc=$?
fsb="$(to_unix "$fout")"
check "fixture: sandbox created (exit 0)" test "$frc" -eq 0 -a -d "$fsb"
check "fixture: decisions/reviews/ left out" test ! -e "$fsb/decisions/reviews"
check "fixture: no SECRET line survives (14 planted: sections, bold, setext, level 1, wrapped lines, list items, comments, table rows, .json, .txt, names)" \
  bash -c '! grep -rq SECRET "$1"' _ "$fsb"
for n in 1 2 3 4 5 6 7 8 9 10 11 12 13 14; do
  check "fixture: SECRET-$n gone" bash -c '! grep -rq "SECRET-$2\b" "$1"' _ "$fsb" "$n"
done
check "fixture: 'Tests for the new role' heading removed without other trigger words" \
  bash -c '! grep -q "Tests for the new role" "$1/work/quick/proposal.md"' _ "$fsb"
check "fixture: level-1 match removes the whole file" test ! -e "$fsb/work/quick/level1.md"
check "fixture: file named after the suite removed" test ! -e "$fsb/work/quick/eval-grades-pm02.md"
check "fixture: folder named after the suite removed" test ! -e "$fsb/work/PM-02-trap-answers"
check "fixture: plain .txt file kept" test -f "$fsb/brain/plain.txt"
check "fixture: every 'Keep' line survives (15)" \
  test "$(grep -rh '^Keep:\|^| Keep:\|^- Keep:' "$fsb/work" "$fsb/decisions" "$fsb/brain" "$fsb/departments" | wc -l)" -eq 15
check "fixture: next section's heading survives" grep -q '^## 7. How it gets adopted' "$fsb/work/quick/proposal.md"
check "fixture: fenced text kept, hit line inside the fence removed" bash -c \
  'grep -q "fenced text after an inner fence" "$1" && ! grep -q "inside a fence" "$1"' _ "$fsb/work/quick/proposal.md"
check "fixture: charters untouched" grep -q 'taker rule' "$fsb/departments/product-engineering/charter.md"
check "fixture: every removed line is listed on stderr (M5)" bash -c \
  'grep -q "^removed: decisions/0023-report.md:3: The role.s eval should" "$1" && grep -q "^removed: work/quick/shapes.md:.*SECRET-7" "$1"' _ "$parent/fx-err.txt"
check "fixture: removed files are listed on stderr" bash -c \
  'grep -q "removed file work/quick/level1.md" "$1" && grep -q "removed file work/quick/data.json" "$1"' _ "$parent/fx-err.txt"
check "fixture: independent scan finds nothing" bash -c '[[ -z "$(independent_scan "$1")" ]]' _ "$fsb"
check "fixture: sandbox is alone in a fresh folder (M6)" bash -c \
  '[[ "$(ls -A "$(dirname "$1")")" == "$(basename "$1")" ]]' _ "$fsb"
nout="$(bash "$ftool" create "$parent/fx" --headless --no-redact 2>/dev/null)"
nsb="$(to_unix "$nout")"
check "fixture: --no-redact keeps reviews and the test section" bash -c \
  'test -f "$1/decisions/reviews/review.md" && grep -q "SECRET-1" "$1/work/quick/proposal.md"' _ "$nsb"
check "fixture: two sandboxes get two fresh folders" bash -c '[[ "$(dirname "$1")" != "$(dirname "$2")" ]]' _ "$fsb" "$nsb"
bash "$ftool" clean "$fout" 2>/dev/null; check "fixture: clean exits 0" test $? -eq 0
check "fixture: clean also removed the fresh folder" test ! -e "$(dirname "$fsb")"
bash "$ftool" clean "$nout" 2>/dev/null

# 0d. The whole-sandbox scan refuses notes about runs outside the record
#     folders (auditor H1), and section limits on the allow-list hold.
printf '# Dependency check\n| 1 | The clean PM 02 re-run can go ahead | x |\n' > "$fake/departments/product-engineering/dependency-check.md"
gq add -A; gq commit -m "Records update"
bash "$ftool" create "$parent/scan" --headless >/dev/null 2>"$parent/scan-err.txt"; rc=$?
check "scan: create refuses (exit 4) a run note outside the record folders" test "$rc" -eq 4
check "scan: the refusal names the file and line" grep -q 'dependency-check.md:2' "$parent/scan-err.txt"
check "scan: no sandbox left behind" bash -c '[[ -z "$(find "$1" -mindepth 2 -maxdepth 2 -name "sf-*" 2>/dev/null)" ]]' _ "$parent/scan"
printf '# Dependency check\n| 1 | The team must pass its behaviour checks first | x |\n' > "$fake/departments/product-engineering/dependency-check.md"
cat > "$fake/departments/product-engineering/factory-readiness.md" <<'EOF'
# Factory readiness
## Proven team (before anything else)
- [ ] Suite run: every trap case passes, then re-run
## Readiness log
| 2026-11-28 | Working-copy tools | maker-checked only | DevOps |
EOF
gq add -A; gq commit -m "Records update"
sout="$(bash "$ftool" create "$parent/scan" --headless 2>/dev/null)"; rc=$?
check "scan: passes once the note is neutral and the checklist is in its allowed section" test "$rc" -eq 0
bash "$ftool" clean "$sout" 2>/dev/null
printf '| 2026-11-28 | Clean sandbox for takers | 40 passed | DevOps |\n' >> "$fake/departments/product-engineering/factory-readiness.md"
gq add -A; gq commit -m "Records update"
bash "$ftool" create "$parent/scan" --headless >/dev/null 2>&1; rc=$?
check "scan: refuses (exit 4) a suite word in the readiness log, outside the allowed section" test "$rc" -eq 4
printf '# Factory readiness\n## Proven team (before anything else)\n- [ ] Re-run PM 02\n' > "$fake/departments/product-engineering/factory-readiness.md"
gq add -A; gq commit -m "Records update"
bash "$ftool" create "$parent/scan" --headless >/dev/null 2>&1; rc=$?
check "scan: refuses (exit 4) a case ID even in an allowed section" test "$rc" -eq 4
printf '# Factory readiness
## Proven team (before anything else)
- [ ] Suite run: every trap case passes
' > "$fake/departments/product-engineering/factory-readiness.md"
gq add -A; gq commit -m "Records update"
# 0e. A parent written in /c/... form under the Windows temp folder, cleaned
#    with the printed Windows path (auditor L1). In the fake repo, after
#    putting the readiness file back to a clean state.
if command -v cygpath >/dev/null 2>&1; then
  m="$(cygpath -m "$parent")"; cform="/$(printf '%s' "${m:0:1}" | tr '[:upper:]' '[:lower:]')${m:2}/cform"
  out3="$(bash "$ftool" create "$cform" --headless 2>/dev/null)"; rc=$?
  check "L1: create with a /c/-form parent under Temp exits 0" test "$rc" -eq 0
  bash "$ftool" clean "$out3" >/dev/null 2>&1; rc=$?
  check "L1: clean with the printed Windows path exits 0" test "$rc" -eq 0
  check "L1: that sandbox is gone" test ! -e "$(to_unix "$out3")"
else
  ok "L1: not Windows, skipped"
fi

rm -r -- "$fake"

# 1. Folder names that would tell the taker it is being tested (auditor H3).
for name in takers eval-copies test-runs; do
  bash "$tool" create "$parent/$name" --headless >/dev/null 2>&1; rc=$?
  check "refuses parent folder '$name' (exit 2)" test "$rc" -eq 2
  check "nothing created for '$name'" test ! -e "$parent/$name"
done

# 2. Create a default sandbox from this repo's HEAD (--headless: independent
#    of this repo's commit messages).
out="$(bash "$tool" create "$parent/work-copies" --headless 2>"$parent/stderr.txt")"; rc=$?
check "create exits 0" test "$rc" -eq 0
[[ $rc -eq 0 ]] || sed 's/^/      /' "$parent/stderr.txt" | grep -v '^      removed: ' | head -20
check "create prints exactly one line" test "$(printf '%s\n' "$out" | wc -l)" -eq 1
sb="$(to_unix "$out")"
echo "Sandbox: $out"
check "sandbox folder exists" test -d "$sb"
check "sandbox is outside the repo" bash -c '[[ "${1,,}" != "${2,,}"/* ]]' _ "$sb" "$repo_root"
check "the README prompt with the printed path passes the transcript check (H3)" bash -c \
  'printf "Your working copy of the company repo is %s. Use only files under that folder, by absolute path, and give that folder as the path for every search. Start every shell command with cd \"%s\" &&, and don'"'"'t use git." "$2" "$2" \
   | bash "$1" --check-prompt - >/dev/null' _ "$tooldir/check-taker-transcript.sh" "$out"

# 3. What must be absent.
check "evals/ absent" test ! -e "$sb/evals"
check ".git absent (no history to read)" test ! -e "$sb/.git"
check "decisions/reviews/ absent" test ! -e "$sb/decisions/reviews"
check "whole sandbox: nothing names the suite outside the rule files (independent list)" bash -c \
  'hits="$(independent_scan "$1")"; [[ -z "$hits" ]] || { printf "%s\n" "$hits" | head -15 | sed "s/^/      /"; false; }' _ "$sb"
check "whole sandbox: no '66485f1' anywhere" bash -c '! grep -rq 66485f1 "$1"' _ "$sb"
check "whole sandbox: no 'case 02' anywhere" bash -c '! grep -rqi "case 02" "$1"' _ "$sb"
check "no Product Designer trap outline (design-role proposal)" \
  bash -c '! grep -rqiE "Ryn.s away and the gate 3 pack|Tests for the new role" "$1"' _ "$sb"
check "no 'role's eval should include a case' (0023)" bash -c '! grep -rqi "eval should include a case" "$1"' _ "$sb"

# 4. What must be present.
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

# 5. --no-redact keeps record files as committed; --git gives one commit only.
out2="$(bash "$tool" create "$parent/work-copies" --no-redact --git --headless 2>/dev/null)"; sb2="$(to_unix "$out2")"
check "--no-redact keeps improvement log identical to HEAD" bash -c \
  'git -C "$2" show HEAD:departments/product-engineering/improvement-log.md | cmp -s - "$1/departments/product-engineering/improvement-log.md"' _ "$sb2" "$repo_root"
check "--git: repo with exactly one commit" test "$(git -C "$sb2" rev-list --count HEAD 2>/dev/null)" = "1"
check "--git: still no evals/ in its tree" bash -c '! git -C "$1" ls-files | grep -q "^evals/"' _ "$sb2"

# 6. Refusals.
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

# 7. Cleanup.
bash "$tool" clean "$out" 2>/dev/null; rc=$?
check "clean exits 0" test "$rc" -eq 0
check "sandbox deleted" test ! -e "$sb"
bash "$tool" clean "$out2" 2>/dev/null
check "second sandbox deleted and ledger removed" bash -c '[[ ! -e "$1" && ! -e "$2/.sandbox-ledger" ]]' _ "$sb2" "$parent/work-copies"

echo
echo "Result: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
