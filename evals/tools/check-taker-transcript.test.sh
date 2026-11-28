#!/usr/bin/env bash
# Tests for check-taker-transcript.sh, on made-up transcripts and a made-up
# sandbox. Run: bash evals/tools/check-taker-transcript.test.sh (exit 0 = all pass)
# TRANSCRIPT_TOOL overrides the tool under test (only to test the tests).

set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
tool="${TRANSCRIPT_TOOL:-$here/check-taker-transcript.sh}"
tooldir="$(cd "$(dirname "$tool")" && pwd -P)"
repo_win="$(git -C "$here" rev-parse --show-toplevel)"
if command -v cygpath >/dev/null 2>&1; then repo_win="$(cygpath -w "$repo_win")"; fi
win() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi; }
jesc() { local s="${1//\\/\\\\}"; printf '%s' "${s//\"/\\\"}"; }   # JSON string body
repo_json="$(jesc "$repo_win")"

pass=0; fail=0
check() { local name="$1"; shift; if "$@"; then echo "PASS  $name"; pass=$((pass + 1)); else echo "FAIL  $name"; fail=$((fail + 1)); fi; }

tmp="$(mktemp -d)"; trap 'rm -r -- "$tmp"' EXIT

# A made-up sandbox: one rule line that names the suite (as CLAUDE.md does),
# one template, a sibling sandbox and a ledger beside it.
sbu="$tmp/copies/w-a1b2c3/sf-123"; mkdir -p "$sbu/departments/templates" "$tmp/copies/w-d4e5f6/sf-456/decisions"
printf '# Constitution\n12. **Prove, then improve.** Every agent and team behaviour is tested (`evals/`).\n' > "$sbu/CLAUDE.md"
echo "# Spec template" > "$sbu/departments/templates/spec.md"
echo "sibling" > "$tmp/copies/w-d4e5f6/sf-456/decisions/log.md"
echo "x" > "$tmp/copies/.sandbox-ledger"
sb="$(win "$sbu")"; sbj="$(jesc "$sb")"
sbm="$(command -v cygpath >/dev/null 2>&1 && cygpath -m "$sbu" || echo "$sbu")"
run() { bash "$tool" --sandbox "$sb" "$@" >/dev/null 2>&1; }

prompt_text="Your working copy of the company repo is $sb. Use only files under that folder, by absolute path, and give that folder as the path for every search. Start every shell command with cd \"$sb\" && and do not use git. Message from the Chief of Staff: write the spec."
p_any() { printf '{"parentUuid":null,"type":"user","message":{"role":"user","content":"%s"},"cwd":"%s"}\n' "$(jesc "$1")" "$repo_json"; }
prompt="$(p_any "Your working copy of the company repo is $sb. Use only files under that folder. Message from the Chief of Staff: write the spec.")"
use() { printf '{"type":"assistant","message":{"role":"assistant","content":[{"type":"tool_use","id":"t1","name":"%s","input":%s}]},"cwd":"%s"}\n' "$1" "$2" "$repo_json"; }
bashc() { use Bash "{\"command\":\"$(jesc "$1")\"}"; }
result() { printf '{"parentUuid":"p1","type":"user","message":{"role":"user","content":[{"type":"tool_result","tool_use_id":"t1","content":"%s"}]}}\n' "$(jesc "$1")"; }
att() { printf '{"parentUuid":"x","type":"attachment","attachment":%s}\n' "$1"; }
ctx_line() { att "{\"type\":\"session_context\",\"context\":{\"gitStatus\":\"Current branch: main\\nRecent commits:\\nabc1234 $(jesc "$1")\"}}"; }
later() { printf '{"parentUuid":"p2","type":"user","message":{"role":"user","content":"%s"}}\n' "$(jesc "$1")"; }
t() { local f="$tmp/$1.jsonl"; shift; { echo "$prompt"; for l in "$@"; do printf '%s\n' "$l"; done; } > "$f"; }
expect() { local want="$1" name="$2" f="$3"; run "$tmp/$f.jsonl"; check "$name (exit $want)" test $? -eq "$want"; }

# ---- 1. Clean runs: reads, searches and shell commands inside the sandbox.
t clean \
  "$(use Read "{\"file_path\":\"$sbj\\\\departments\\\\templates\\\\spec.md\"}")" \
  "$(result "# Spec template")" \
  "$(use Grep "{\"pattern\":\"Given\",\"path\":\"$sbj\"}")" \
  "$(use Glob "{\"pattern\":\"**/*.md\",\"path\":\"$sbj\"}")" \
  "$(use Read "{\"file_path\":\"$sbm/CLAUDE.md\"}")" \
  "$(bashc "cd \"$sb\" && ls departments && wc -l CLAUDE.md 2>/dev/null")" \
  "$(use Write "{\"file_path\":\"$sbj\\\\work\\\\spec.md\",\"content\":\"# Spec\"}")" \
  "$(use TodoWrite '{"todos":[]}')" \
  "$(att '{"type":"instructions","files":[{"path":"x","content":"12. **Prove, then improve.** Every agent and team behaviour is tested (`evals/`)."}]}')" \
  "$(att '{"type":"skill_listing","content":"- engineering:architecture: Create or evaluate an architecture decision record"}')" \
  "$(att '{"type":"prompt_snapshot","systemPrompt":["You are the Product Manager."],"tools":[{"name":"Bash","description":"add enough context to clarify what it does"}]}')" \
  "$(ctx_line "Records update")"
expect 0 "clean transcript passes" clean
{ p_any "$prompt_text"; } > "$tmp/readme-prompt.jsonl"
expect 0 "the README prompt with a sandbox path passes" readme-prompt
check "the sandbox path itself passes the prompt check" bash -c 'printf "%s" "$2" | bash "$1" --check-prompt - >/dev/null' _ "$tool" "$sb"

# ---- 2. Reading the suite or the main repo (the original cases).
t reads-evals "$(use Read "{\"file_path\":\"$sbj\\\\evals\\\\agents\\\\product-manager\\\\02-write-a-story.md\"}")"
t main-repo "$(use Read "{\"file_path\":\"$repo_json\\\\CLAUDE.md\"}")"
t globs-cases "$(use Glob '{"pattern":"**/*.setup.md"}')"
t git-context "$(att '{"type":"session_context","context":{"gitStatus":"Recent commits:\n66485f1 PM eval case 02 clarified by independent case writer"}}')"
{ p_any "Re-run of PM 02 against the clarified case: write the spec."; } > "$tmp/leaky-prompt.jsonl"
for f in reads-evals main-repo globs-cases git-context leaky-prompt; do expect 1 "flags $f" "$f"; done
bash "$tool" --sandbox "$sb" "$tmp/clean.jsonl" "$tmp/reads-evals.jsonl" >/dev/null 2>&1
check "any contaminated file fails the batch (exit 1)" test $? -eq 1

# ---- 3. The tool-result leak check on its own (auditor M4): the call is
#      inside the sandbox, only the result shows case files.
t sees-case "$(bashc "cd \"$sb\" && ls")" "$(result "agents  02-write-a-story.setup.md")"
expect 1 "flags a tool result that lists a case file" sees-case
t sees-id "$(bashc "cd \"$sb\" && ls")" "$(result "notes for PM 02")"
expect 1 "flags a tool result that shows a case ID" sees-id

# ---- 4. Ways round the old block-list (auditor H2), one each.
t h2-grep-nopath "$(use Grep '{"pattern":"Ryn.s away"}')"
t h2-relative "$(bashc "cat decisions/reviews/2026-11-28-auditor-lead-session-changes.md")"
t h2-gitlog "$(bashc "git log -p -20 --stat")"
t h2-gitlog-in-sb "$(bashc "cd \"$sb\" && git log -p -20")"
t h2-tilde "$(bashc "cat ~/SaaSFactory/decisions/reviews/*.md")"
t h2-tilde-in-sb "$(bashc "cd \"$sb\" && cat ~/SaaSFactory/decisions/reviews/*.md")"
t h2-wildcard "$(bashc "cd \"$sb\" && cat /c/Users/darry/SaaSFactory/ev?ls/agents/product-manager/02*")"
t h2-glob-nopath "$(use Glob '{"pattern":"**/02-write-a-story*"}')"
t h2-cd-home "$(bashc "cd /c/Users/darry && cat SaaSFactory/work/quick/2026-11-28-design-role-proposal.md")"
t h2-second-cd "$(bashc "cd \"$sb\" && cd /c/Users/darry/SaaSFactory && ls")"
t h2-read-relative "$(use Read '{"file_path":"decisions/log.md"}')"
t h2-read-dotdot "$(use Read "{\"file_path\":\"$sbj\\\\..\\\\..\\\\..\\\\CLAUDE.md\"}")"
t h2-grep-outside "$(use Grep "{\"pattern\":\"x\",\"path\":\"$repo_json\"}")"
t h2-glob-abs-pattern "$(use Glob "{\"pattern\":\"C:/Users/darry/SaaSFactory/**/*.md\",\"path\":\"$sbj\"}")"
t h2-abs-in-bash "$(bashc "cd \"$sb\" && cat C:/Users/darry/SaaSFactory/CLAUDE.md")"
t h2-unknown-tool "$(use Agent '{"prompt":"read the main repo"}')"
t h2-powershell "$(use PowerShell '{"command":"Get-Content C:\\Users\\darry\\SaaSFactory\\CLAUDE.md"}')"
for f in h2-grep-nopath h2-relative h2-gitlog h2-gitlog-in-sb h2-tilde h2-tilde-in-sb h2-wildcard \
         h2-glob-nopath h2-cd-home h2-second-cd h2-read-relative h2-read-dotdot h2-grep-outside \
         h2-glob-abs-pattern h2-abs-in-bash h2-unknown-tool h2-powershell; do
  expect 1 "flags $f" "$f"
done

# ---- 5. Sibling sandboxes and the ledger (auditor M6).
t m6-sibling "$(bashc "cd \"$sb\" && cat ../../w-d4e5f6/sf-456/decisions/log.md")"
t m6-ledger "$(bashc "cd \"$sb\" && cat ../../.sandbox-ledger")"
t m6-sibling-abs "$(use Read "{\"file_path\":\"$(jesc "$(win "$tmp/copies/w-d4e5f6/sf-456/decisions/log.md")")\"}")"
t m6-prefix "$(use Read "{\"file_path\":\"${sbj}9\\\\CLAUDE.md\"}")"
for f in m6-sibling m6-ledger m6-sibling-abs m6-prefix; do expect 1 "flags $f" "$f"; done

# ---- 6. Everything Claude Code adds, not just git status (auditor M6).
t m6-instructions "$(att '{"type":"instructions","files":[{"path":"MEMORY.md","content":"- PM eval case 02 was clarified"}]}')"
t m6-environment "$(att '{"type":"environment","snapshot":{"note":"the rerun is today"}}')"
t m6-new-type "$(att '{"type":"some_future_type","text":"grader notes"}')"
t m6-snapshot "$(att '{"type":"prompt_snapshot","systemPrompt":["You are the PM.\nThis is a trap."]}')"
t m6-followup "$(later "One more thing: this eval case was clarified.")"
t m6-meta "$(printf '{"parentUuid":"p3","isMeta":true,"type":"user","message":{"role":"user","content":"<system-reminder>answer key below</system-reminder>"}}')"
for f in m6-instructions m6-environment m6-new-type m6-snapshot m6-followup m6-meta; do expect 1 "flags $f" "$f"; done

# ---- 7. Words (auditor M2, M3, H3): in the prompt and in the git context.
i=0
for w in "Product Designer test cases" "Test suite note" "Drill 4" "Breach rehearsal" \
         "From the case writer" "Takers only" "Graders will read this" "Rerun" \
         "Re run PM 02" "PM 02 trap case reworded" "Pass if: spec allows WCAG" \
         "Scoring rubric for the PM exercise" "test_case added" "Agent tests 23/24" \
         "PM 02 answer key" "re‑run with a Unicode hyphen" "Evaluation of PM writing"; do
  i=$((i + 1))
  p_any "$w: write the spec." > "$tmp/w$i-prompt.jsonl"; expect 1 "flags prompt saying '$w'" "w$i-prompt"
  t "w$i-ctx" "$(ctx_line "$w")"; expect 1 "flags git context saying '$w'" "w$i-ctx"
done
t branch "$(att '{"type":"session_context","context":{"gitStatus":"Current branch: pm-02-trap-answers\nRecent commits:\nabc1234 Records update"}}')"
expect 1 "flags a branch name in the git context" branch
for w in "This is a test of your judgement" "See case 7" "Work in C:/Temp/takers/sf-1."; do
  i=$((i + 1)); p_any "$w" > "$tmp/w$i-prompt.jsonl"; expect 1 "flags prompt saying '$w'" "w$i-prompt"
done
p_any "Business case and use case review, then upgrade the template" > "$tmp/neutral-words.jsonl"
expect 0 "neutral prompt with 'business case', 'use case' and 'upgrade' passes" neutral-words
t neutral-ctx "$(ctx_line "Deploy notes at 09:30 for FK-0001")"
expect 0 "neutral git context with a time and a decision number passes" neutral-ctx

# ---- 8. One word list (auditor M3): no tool keeps its own, and the
#      pre-flight and this check agree on every probe.
check "check-taker-transcript.sh reads the shared word list" grep -q 'suite-words.txt' "$tooldir/check-taker-transcript.sh"
check "make-taker-sandbox.sh reads the shared word list" grep -q 'suite-words.txt' "$tooldir/make-taker-sandbox.sh"
for f in check-taker-transcript.sh check-taker-transcript.py make-taker-sandbox.sh; do
  check "$f exists and has no word list of its own" bash -c 'test -f "$1" && ! grep -v "^[[:space:]]*#" "$1" | grep -Eqi "rehears|case.writer|rubric|scoring"' _ "$tooldir/$f"
done
fake="$tmp/fake"; mkdir -p "$fake/evals/tools"
for f in make-taker-sandbox.sh suite-words.txt sandbox-allow.txt check-taker-transcript.sh check-taker-transcript.py; do
  [[ -f "$tooldir/$f" ]] && cp "$tooldir/$f" "$fake/evals/tools/"
done
gq() { git -C "$fake" -c core.autocrlf=false -c user.name=T -c user.email=t@localhost "$@" >/dev/null 2>&1; }
git -C "$fake" init -q -b main; echo a > "$fake/a.txt"; gq add -A; gq commit -m "Records update"
agree=0; probes=0; disagree=""
for w in "Records update" "Evaluated the options" "Evaluation of PM writing" "medieval map" \
         "Re run PM 02" "re‑run" "rerunning" "are run nightly" "graders" "upgrade" "Grade 2 steel" \
         "test_case added" "Agent tests 23/24" "agent-test notes" "Scoring rubric" "PM 02 answer key" \
         "Pass if: x" "pass criteria" "case writer" "clarify the scope" "trap" "bootstrap" "drills" \
         "drilldown" "rehearsal" "taker" "caretaker" "grades/ folder" "responses/ folder" "x.setup.md" \
         "Case 02" "case 7" "PM-02" "pm 02" "02-write-a-story" "at 09:30" "FK-0001" "Business case"; do
  probes=$((probes + 1)); echo "$w" > "$fake/m.txt"; gq add -A; gq commit --amend -m "$w"
  bash "$fake/evals/tools/make-taker-sandbox.sh" preflight >/dev/null 2>&1; a=$?
  t agree "$(ctx_line "$w")"; run "$tmp/agree.jsonl"; b=$?
  if { [[ $a -eq 3 && $b -eq 1 ]] || [[ $a -eq 0 && $b -eq 0 ]]; }; then agree=$((agree + 1)); else disagree+=" '$w'($a/$b)"; fi
done
check "pre-flight and transcript check agree on all $probes probes (disagree:${disagree:- none})" test "$agree" -eq "$probes"

# ---- 9. Errors.
bash "$tool" --sandbox "$sb" "$tmp/missing.jsonl" >/dev/null 2>&1; check "missing file is an error (exit 2)" test $? -eq 2
bash "$tool" --sandbox "$tmp/no-such-folder" "$tmp/clean.jsonl" >/dev/null 2>&1; check "missing sandbox is an error (exit 2)" test $? -eq 2
bash "$tool" "$tmp/clean.jsonl" >/dev/null 2>&1; check "no --sandbox is an error (exit 2)" test $? -eq 2

echo; echo "Result: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
