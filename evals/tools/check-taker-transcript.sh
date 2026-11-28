#!/usr/bin/env bash
# check-taker-transcript.sh: after an agent-test taker finishes, prove it did
# not look at the test suite or at anything outside its sandbox. Owned by
# DevOps & Release. Tests: check-taker-transcript.test.sh
#
#   check-taker-transcript.sh --sandbox <sandbox-path> <transcript.jsonl> [more.jsonl ...]
#   check-taker-transcript.sh --check-prompt <file|->
#       Checks a prompt before launch (the same rule as for the prompt in a
#       transcript). make-taker-sandbox.sh uses it on the path it prints.
#
# Takers' transcripts are at
#   ~/.claude/projects/<project>/<session-id>/subagents/agent-<id>.jsonl
# (the .meta.json beside each names the agent and the description).
#
# The word list is evals/tools/suite-words.txt, shared with
# make-taker-sandbox.sh. Findings, by where they are in the transcript:
#   - the prompt, and any later message to the taker: any suite word, plus
#     plain "test(s)" and "case(s)" ("business case" and "use case" are fine);
#   - git status and recent commits that Claude Code adds by itself: any suite
#     word (this is how an earlier run was contaminated);
#   - everything else Claude Code adds or sends (instructions, memory, system
#     prompt, reminders, request records): any line with a suite word that is
#     not word for word a line of a file in the sandbox;
#   - the taker's tool calls, as an allow-list of the sandbox:
#       Read/Write/Edit/NotebookEdit: the path must be inside the sandbox
#         (relative paths and ~ count as outside: the taker starts in the
#         main repo);
#       Grep/Glob: must have a path, inside the sandbox; a Glob pattern or a
#         Grep glob must not reach outside it;
#       Bash: must start with `cd <sandbox> &&`; no git, no second cd, no
#         '..', no ~ or $HOME-style folders, no absolute path outside the
#         sandbox (except /dev/null);
#       any other tool, except a short list that takes no path, is a finding;
#       and any tool input naming evals/, a *.setup.md file or a worktree;
#   - tool results: any sign that case files were listed, or a case ID.
#
# Exit 0 = clean, 1 = contaminated (findings printed), 2 = usage or read error.
# A finding means the result is filed as contaminated and not graded.

set -euo pipefail

usage() { sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' >&2; exit 2; }

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
py="$(command -v python || command -v python3 || true)"
[[ -n "$py" ]] || { echo "check-taker-transcript: needs Python 3" >&2; exit 2; }
native() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi; }
words="$(native "$here/suite-words.txt")"
logic="$(native "$here/check-taker-transcript.py")"

case "${1:-}" in
  --check-prompt)
    [[ $# -eq 2 ]] || usage
    if [[ "$2" == "-" ]]; then "$py" -I "$logic" prompt "$words"
    else [[ -f "$2" ]] || { echo "check-taker-transcript: no such file: $2" >&2; exit 2; }
         "$py" -I "$logic" prompt "$words" < "$2"; fi
    exit $? ;;
  --sandbox)
    [[ $# -ge 3 ]] || usage
    sb="$2"; shift 2 ;;
  *) usage ;;
esac

# Every form the taker might write the sandbox path in.
if command -v cygpath >/dev/null 2>&1; then
  u="$(cygpath -u "$sb")"
  [[ -d "$u" ]] || { echo "check-taker-transcript: no such sandbox folder: $sb" >&2; exit 2; }
  p="$(cd "$u" && pwd -P)"
  forms="$sb|$u|$p|$(cygpath -m "$p")|$(cygpath -w "$p")|$(cygpath -u "$(cygpath -w "$p")")"
else
  [[ -d "$sb" ]] || { echo "check-taker-transcript: no such sandbox folder: $sb" >&2; exit 2; }
  p="$(cd "$sb" && pwd -P)"
  forms="$sb|$p"
fi

files=()
for f in "$@"; do
  [[ -f "$f" ]] || { echo "check-taker-transcript: no such file: $f" >&2; exit 2; }
  files+=("$(native "$f")")
done
"$py" -I "$logic" transcript "$words" "$forms" "${files[@]}"
