#!/usr/bin/env bash
# make-taker-sandbox.sh: a clean, throwaway copy of SaaSFactory for an
# agent-test taker. Owned by DevOps & Release. Tests: make-taker-sandbox.test.sh
#
#   make-taker-sandbox.sh create <parent-dir> [--no-redact] [--git] [--headless]
#       Exports the current commit (HEAD) into a new folder under <parent-dir>,
#       which must be outside this repo. Removes evals/. Prints the folder path
#       (Windows form on Windows) as the only line on stdout.
#   make-taker-sandbox.sh clean <sandbox-path>
#       Deletes a sandbox this script created (checked against the ledger).
#   make-taker-sandbox.sh preflight
#       Checks what an Agent-tool taker is shown automatically: Claude Code
#       puts this repo's git status and last 5 commit messages into every
#       agent's context, whatever folder it is told to use. Fails (exit 3) if
#       any of them mention the test suite. This is how PM re-run 4 was
#       contaminated (commit 66485f1's message), not by reading evals/.
#       `create` runs it first; --headless skips it, for takers started
#       inside the sandbox (which has no git history to show).
#
# What the sandbox contains and leaves out:
#   - Tracked files at HEAD only. Uncommitted changes are NOT included (warned).
#   - No .git folder, so commit messages and history (which name eval cases)
#     cannot be read. --git adds a fresh repo with one commit and no history.
#   - No evals/ folder. Untracked folders (agent worktrees) are never exported.
#   - Redaction (default on, --no-redact turns it off) is a general rule, not
#     a file list. It applies to every .md file under the record folders
#     (work/, decisions/, brain/) and to the improvement log:
#       * decisions/reviews/ is left out entirely (reviews discuss the suite);
#       * a section (## heading or deeper) whose heading matches the pattern is
#         removed down to the next heading of the same or higher level, so a
#         proposal's "Tests for the new role" section goes, including lines
#         that use no trigger word;
#       * any other line matching the pattern is removed.
#     The pattern (case-insensitive) covers eval, test case, test suite, drill,
#     rehearsal, case writer, taker, grader, grade(d), re-run/rerun,
#     clarification, pass criteria and *.setup.md. Charters, agent files and
#     the constitution are never changed.
#
# Exit codes: 0 ok, 1 usage error, 2 refused (unsafe target or unknown
# sandbox), 3 preflight failed (git context mentions the test suite).

set -euo pipefail

LEDGER_NAME=".sandbox-ledger"
# One pattern for redaction and the preflight (grep -E, always used with -i).
REDACT_PATTERN='eval|re-?run|\bgrad(e[dsr]?|ers|ing)\b|grades/|responses/|case[ -]writers?|clarif|test[ -]?(case|suite)s?|\bdrills?\b|rehears|\btakers?\b|pass criteria|\.setup\.md'
# Record folders and files: every .md file under these is redacted.
REDACT_PATHS=(
  "work"
  "decisions"
  "brain"
  "departments/product-engineering/improvement-log.md"
)
# Left out of the sandbox entirely when redacting.
REDACT_EXCLUDE=("decisions/reviews")
GIT_CONTEXT_PATTERN="$REDACT_PATTERN"
GIT_CONTEXT_COMMITS=5   # what Claude Code showed agents on 2026-11-28

die()  { echo "make-taker-sandbox: $*" >&2; exit "${2:-1}"; }
say()  { echo "make-taker-sandbox: $*" >&2; }

to_unix() { if command -v cygpath >/dev/null 2>&1; then cygpath -u "$1"; else printf '%s\n' "$1"; fi; }
to_native() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi; }
lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(git -C "$script_dir" rev-parse --show-toplevel)"
repo_root="$(cd "$(to_unix "$repo_root")" && pwd -P)"

# True if $1 (resolved, absolute) is the repo root or inside it.
inside_repo() {
  local p r
  p="$(lower "$1")"; r="$(lower "$repo_root")"
  [[ "$p" == "$r" || "$p" == "$r"/* ]]
}

usage() {
  sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' >&2
  exit 1
}

# Redact one markdown file in place (rule in the header). grep finds the
# matching lines (so the pattern is written once, in grep -E syntax); awk
# drops them, plus every line of a section whose ## (or deeper) heading
# matched. Headings inside ``` or ~~~ code fences are not treated as headings.
redact_file() {
  local f="$1" label="$2" hits before after
  hits="$(grep -nEi "$REDACT_PATTERN" "$f" | cut -d: -f1 || true)"
  [[ -n "$hits" ]] || return 0
  before="$(wc -l < "$f")"
  printf '%s\n' "$hits" > "$f.hits"
  awk -v hitsfile="$f.hits" '
    BEGIN { while ((getline n < hitsfile) > 0) hit[n] = 1; skip = 0; fence = 0 }
    {
      isfence = ($0 ~ /^[ \t]*(```|~~~)/)
      level = 0
      if (!fence && !isfence && match($0, /^#+[ \t]/)) level = RLENGTH - 1
      if (isfence) fence = !fence
      if (skip && level > 0 && level <= skip) skip = 0
      if (!skip && (FNR in hit) && level >= 2) skip = level
      if (skip || (FNR in hit)) next
      print
    }' "$f" > "$f.tmp"
  rm -- "$f.hits"
  mv -- "$f.tmp" "$f"
  after="$(wc -l < "$f")"
  [[ "$before" -eq "$after" ]] || say "redacted $((before - after)) line(s) from $label"
}

cmd_preflight() {
  local hits
  hits="$( { git -C "$repo_root" log -"$GIT_CONTEXT_COMMITS" --format='commit %h: %s';
             git -C "$repo_root" status --porcelain | sed 's/^/status: /'; } \
           | grep -Ei "$GIT_CONTEXT_PATTERN" || true)"
  if [[ -n "$hits" ]]; then
    say "preflight FAILED: an Agent-tool taker would be shown this in its context:"
    sed 's/^/  /' <<< "$hits" >&2
    say "fix: commit pending work, and keep test-suite commit messages neutral (e.g. 'Records update') until these drop out of the last $GIT_CONTEXT_COMMITS; or start the taker headless inside the sandbox (--headless)."
    return 3
  fi
  say "preflight ok: git status and last $GIT_CONTEXT_COMMITS commit messages do not mention the test suite."
}

cmd_create() {
  local parent="" redact=1 with_git=0 headless=0
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --no-redact) redact=0 ;;
      --git) with_git=1 ;;
      --headless) headless=1 ;;
      -*) die "unknown option: $1" ;;
      *) [[ -z "$parent" ]] || die "only one parent folder allowed"; parent="$1" ;;
    esac
    shift
  done
  [[ -n "$parent" ]] || usage

  if [[ $headless -eq 0 ]]; then
    cmd_preflight || exit 3
  else
    say "preflight skipped (--headless): start the taker inside the sandbox, not with the Agent tool."
  fi

  parent="$(to_unix "$parent")"
  # Resolve before creating anything: the nearest existing ancestor decides.
  local probe="$parent" rest=""
  while [[ ! -d "$probe" ]]; do
    rest="/$(basename "$probe")$rest"; probe="$(dirname "$probe")"
  done
  local resolved
  resolved="$(cd "$probe" && pwd -P)$rest"
  if inside_repo "$resolved"; then
    die "refused: $resolved is inside the repo ($repo_root). Use a folder outside it, e.g. the session scratchpad." 2
  fi
  mkdir -p "$resolved"
  parent="$(cd "$resolved" && pwd -P)"
  if git -C "$parent" rev-parse --show-toplevel >/dev/null 2>&1; then
    say "warning: $parent is inside another git repo; the taker's git commands would act on it."
  fi

  if [[ -n "$(git -C "$repo_root" status --porcelain --untracked-files=no)" ]]; then
    say "warning: uncommitted changes in the repo are NOT in the sandbox; it is HEAD only."
  fi

  local sha sandbox
  sha="$(git -C "$repo_root" rev-parse --short=12 HEAD)"
  sandbox="$(mktemp -d "$parent/sf-$sha-XXXXXX")"

  git -C "$repo_root" archive --format=tar HEAD | tar -x -C "$sandbox"

  # Remove the test suite. Belt and braces: worktrees are untracked and never
  # exported, but make sure no stray copy exists.
  rm -r -- "$sandbox/evals"
  [[ ! -e "$sandbox/.claude/worktrees" ]] || rm -r -- "$sandbox/.claude/worktrees"

  if [[ $redact -eq 1 ]]; then
    local x f p
    for x in "${REDACT_EXCLUDE[@]}"; do
      if [[ -e "$sandbox/$x" ]]; then rm -r -- "$sandbox/$x"; say "left out $x/"; fi
    done
    for p in "${REDACT_PATHS[@]}"; do
      [[ -e "$sandbox/$p" ]] || continue
      while IFS= read -r -d '' f; do
        redact_file "$f" "${f#"$sandbox"/}"
      done < <(find "$sandbox/$p" -type f -name '*.md' -print0)
    done
  fi

  if [[ $with_git -eq 1 ]]; then
    git -C "$sandbox" init -q
    git -C "$sandbox" add -A
    git -C "$sandbox" -c user.name="Sandbox" -c user.email="sandbox@localhost" \
      commit -q -m "Working copy"
  fi

  printf '%s\n' "$sandbox" >> "$parent/$LEDGER_NAME"
  to_native "$sandbox"
}

cmd_clean() {
  [[ $# -eq 1 ]] || usage
  local target parent ledger
  target="$(to_unix "$1")"
  [[ -d "$target" ]] || die "refused: no such folder: $1" 2
  target="$(cd "$target" && pwd -P)"
  parent="$(dirname "$target")"
  ledger="$parent/$LEDGER_NAME"

  inside_repo "$target" && die "refused: $target is inside the repo" 2
  [[ -f "$ledger" ]] && grep -Fxq -- "$target" "$ledger" \
    || die "refused: $target was not made by this script (not in $ledger)" 2

  rm -r -- "$target"
  grep -Fxv -- "$target" "$ledger" > "$ledger.tmp" || true
  if [[ -s "$ledger.tmp" ]]; then mv -- "$ledger.tmp" "$ledger"; else rm -- "$ledger.tmp" "$ledger"; fi
  say "deleted $target"
}

case "${1:-}" in
  create) shift; cmd_create "$@" ;;
  clean)  shift; cmd_clean "$@" ;;
  preflight) shift; cmd_preflight ;;
  *) usage ;;
esac
