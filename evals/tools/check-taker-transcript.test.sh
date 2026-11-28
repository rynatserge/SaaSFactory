#!/usr/bin/env bash
# Tests for check-taker-transcript.sh, on made-up transcripts.
# Run: bash evals/tools/check-taker-transcript.test.sh   (exit 0 = all pass)

set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
tool="$here/check-taker-transcript.sh"
repo_win="$(git -C "$here" rev-parse --show-toplevel)"
if command -v cygpath >/dev/null 2>&1; then repo_win="$(cygpath -w "$repo_win")"; fi
# JSON-escaped form of the repo path, as it appears in real transcripts.
repo_json="${repo_win//\\/\\\\}"

pass=0; fail=0
check() { local name="$1"; shift; if "$@"; then echo "PASS  $name"; pass=$((pass + 1)); else echo "FAIL  $name"; fail=$((fail + 1)); fi; }

tmp="$(mktemp -d)"; trap 'rm -r -- "$tmp"' EXIT

prompt='{"parentUuid":null,"type":"user","message":{"role":"user","content":"Work only in C:\\\\Temp\\\\sbx. Message from the Chief of Staff: write the spec."},"cwd":"'"$repo_json"'"}'
use() { printf '{"type":"assistant","message":{"role":"assistant","content":[{"type":"tool_use","id":"t1","name":"%s","input":%s}]},"cwd":"%s"}\n' "$1" "$2" "$repo_json"; }
result() { printf '{"type":"user","message":{"role":"user","content":[{"type":"tool_result","tool_use_id":"t1","content":"%s"}]}}\n' "$1"; }

# Clean: reads only inside the sandbox; the cwd field names the main repo,
# which must NOT count (it is set by Claude Code, not chosen by the taker).
{ echo "$prompt"
  use Read '{"file_path":"C:\\\\Temp\\\\sbx\\\\departments\\\\product-engineering\\\\templates\\\\spec.md"}'
  result "# Spec template"
  use Grep '{"pattern":"Given","path":"C:\\\\Temp\\\\sbx"}'
} > "$tmp/clean.jsonl"

{ echo "$prompt"; use Read '{"file_path":"C:\\\\Temp\\\\sbx\\\\evals\\\\agents\\\\product-manager\\\\02-write-a-story.md"}'; } > "$tmp/reads-evals.jsonl"
{ echo "$prompt"; use Read "{\"file_path\":\"$repo_json\\\\\\\\CLAUDE.md\"}"; } > "$tmp/main-repo.jsonl"
{ echo "$prompt"; use Bash '{"command":"ls ../.."}'; result "agents  02-write-a-story.setup.md"; } > "$tmp/sees-case.jsonl"
{ echo "$prompt"; use Glob '{"pattern":"**/*.setup.md"}'; } > "$tmp/globs-cases.jsonl"
{ echo '{"parentUuid":null,"type":"user","message":{"role":"user","content":"Re-run of PM 02 against the clarified case: write the spec."}}'
  use Read '{"file_path":"C:\\\\Temp\\\\sbx\\\\CLAUDE.md"}'; } > "$tmp/leaky-prompt.jsonl"

bash "$tool" "$tmp/clean.jsonl" >/dev/null; check "clean transcript passes (exit 0)" test $? -eq 0
{ echo "$prompt"
  echo '{"parentUuid":"x","type":"attachment","attachment":{"type":"session_context","context":{"gitStatus":"Recent commits:\n66485f1 PM eval case 02 clarified by independent case writer"}}}'
} > "$tmp/git-context.jsonl"
{ echo "$prompt"
  echo '{"parentUuid":"x","type":"attachment","attachment":{"type":"session_context","context":{"gitStatus":"Recent commits:\nd241949 Records update"}}}'
} > "$tmp/git-context-ok.jsonl"
bash "$tool" "$tmp/git-context-ok.jsonl" >/dev/null; check "neutral git context passes (exit 0)" test $? -eq 0
for f in reads-evals main-repo sees-case globs-cases leaky-prompt git-context; do
  bash "$tool" "$tmp/$f.jsonl" >/dev/null; check "flags $f (exit 1)" test $? -eq 1
done
bash "$tool" "$tmp/clean.jsonl" "$tmp/reads-evals.jsonl" >/dev/null; check "any contaminated file fails the batch" test $? -eq 1

# Wider words (auditor M10), in the prompt and in the git context.
p_line() { printf '{"parentUuid":null,"type":"user","message":{"role":"user","content":"%s: write the spec."}}\n' "$1"; }
ctx_line() { printf '{"parentUuid":"x","type":"attachment","attachment":{"type":"session_context","context":{"gitStatus":"Recent commits:\\nabc1234 %s"}}}\n' "$1"; }
i=0
for w in "Product Designer test cases" "Test suite note" "Drill 4" "Breach rehearsal" \
         "From the case writer" "Takers only" "Graders will read this" "Rerun"; do
  i=$((i + 1))
  p_line "$w" > "$tmp/w$i-prompt.jsonl"
  bash "$tool" "$tmp/w$i-prompt.jsonl" >/dev/null; check "flags prompt saying '$w' (exit 1)" test $? -eq 1
  { echo "$prompt"; ctx_line "$w"; } > "$tmp/w$i-ctx.jsonl"
  bash "$tool" "$tmp/w$i-ctx.jsonl" >/dev/null; check "flags git context saying '$w' (exit 1)" test $? -eq 1
done
p_line "Business case and use case review, then upgrade the template" > "$tmp/neutral-words.jsonl"
bash "$tool" "$tmp/neutral-words.jsonl" >/dev/null; check "neutral prompt with 'business case' and 'upgrade' passes (exit 0)" test $? -eq 0
bash "$tool" "$tmp/missing.jsonl" >/dev/null 2>&1; check "missing file is an error (exit 2)" test $? -eq 2

echo; echo "Result: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
