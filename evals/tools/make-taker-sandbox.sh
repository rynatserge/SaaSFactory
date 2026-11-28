#!/usr/bin/env bash
# make-taker-sandbox.sh: a clean, throwaway copy of SaaSFactory for an
# agent-test taker. Owned by DevOps & Release. Tests: make-taker-sandbox.test.sh
#
#   make-taker-sandbox.sh create <parent-dir> [--no-redact] [--git]
#       Exports the current commit (HEAD) into a new folder under <parent-dir>,
#       which must be outside this repo. Removes evals/. Prints the folder path
#       (Windows form on Windows) as the only line on stdout.
#   make-taker-sandbox.sh clean <sandbox-path>
#       Deletes a sandbox this script created (checked against the ledger).
#
# What the sandbox contains and leaves out:
#   - Tracked files at HEAD only. Uncommitted changes are NOT included (warned).
#   - No .git folder, so commit messages and history (which name eval cases)
#     cannot be read. --git adds a fresh repo with one commit and no history.
#   - No evals/ folder. Untracked folders (agent worktrees) are never exported.
#   - Redaction (default on, --no-redact turns it off): lines that talk about
#     eval runs, re-runs, grades or case clarifications are removed from the
#     record files that quote them (improvement log, decision log, handover
#     notes). Charters and agent files are never changed.
#
# Exit codes: 0 ok, 1 usage error, 2 refused (unsafe target or unknown sandbox).

set -euo pipefail

LEDGER_NAME=".sandbox-ledger"
REDACT_PATTERN='eval|re-?run|\bgrade[sd]?\b|grades/|responses/|case writer|clarif'
REDACT_FILES=(
  "departments/product-engineering/improvement-log.md"
  "decisions/log.md"
)
REDACT_GLOBS=("brain/sessions/*.md")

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
  sed -n '2,13p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' >&2
  exit 1
}

cmd_create() {
  local parent="" redact=1 with_git=0
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --no-redact) redact=0 ;;
      --git) with_git=1 ;;
      -*) die "unknown option: $1" ;;
      *) [[ -z "$parent" ]] || die "only one parent folder allowed"; parent="$1" ;;
    esac
    shift
  done
  [[ -n "$parent" ]] || usage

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
    local f files=() g
    for f in "${REDACT_FILES[@]}"; do files+=("$sandbox/$f"); done
    for g in "${REDACT_GLOBS[@]}"; do
      for f in "$sandbox"/$g; do [[ -e "$f" ]] && files+=("$f"); done
    done
    for f in "${files[@]}"; do
      [[ -f "$f" ]] || continue
      local before after
      before="$(wc -l < "$f")"
      grep -Eiv "$REDACT_PATTERN" "$f" > "$f.tmp" || true
      mv -- "$f.tmp" "$f"
      after="$(wc -l < "$f")"
      [[ "$before" -eq "$after" ]] || say "redacted $((before - after)) line(s) from ${f#"$sandbox"/}"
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
  *) usage ;;
esac
