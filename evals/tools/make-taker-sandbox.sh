#!/usr/bin/env bash
# make-taker-sandbox.sh: a clean, throwaway copy of SaaSFactory for an
# agent-test taker. Owned by DevOps & Release. Tests: make-taker-sandbox.test.sh
#
#   make-taker-sandbox.sh create <parent-dir> [--no-redact] [--git] [--headless]
#       Exports the current commit (HEAD) into <parent-dir>/w-XXXXXX/sf-<commit>,
#       a fresh folder per sandbox, outside this repo. Removes evals/, redacts
#       the records, then scans the whole sandbox and refuses (exit 4, sandbox
#       deleted) if anything outside the allow-list still names the suite.
#       Prints the sandbox path (Windows form on Windows) as the only line on
#       stdout; every removed line and file is listed on stderr, for the Chief
#       of Staff to check against the case's "Source rule" before launch.
#       Refuses (exit 2) a parent folder whose path would tell the taker it is
#       being tested (the path goes into the prompt).
#   make-taker-sandbox.sh clean <sandbox-path>
#       Deletes a sandbox this script created (checked against the ledger in
#       <parent-dir>), and its fresh folder.
#   make-taker-sandbox.sh preflight
#       Checks what an Agent-tool taker is shown automatically: Claude Code
#       puts this repo's branch, git status and last 5 commit messages into
#       every agent's context, whatever folder it is told to use. Fails
#       (exit 3) if any of them name the test suite. `create` runs it first;
#       --headless skips it, for takers started inside the sandbox (which has
#       no git history to show).
#
# The words: evals/tools/suite-words.txt, the one list shared with
# check-taker-transcript.sh (word and id lines here; heading lines too, in
# record-file headings). The allow-list: evals/tools/sandbox-allow.txt.
#
# What the sandbox contains and leaves out:
#   - Tracked files at HEAD only. Uncommitted changes are NOT included (warned).
#   - No .git folder, so history cannot be read. --git adds a fresh repo with
#     one commit and no history.
#   - No evals/ folder.
#   - Redaction (default on; --no-redact turns it off and skips the scan):
#       * decisions/reviews/ is left out entirely;
#       * in every .md file under work/, decisions/, brain/ and in the
#         improvement log: a level-1 heading that names the suite removes the
#         whole file; a deeper heading (ATX, setext, or a line that is only
#         bold text) removes its section, down to the next heading of the same
#         or higher level; any other hit removes its whole paragraph, list
#         item, table row or HTML comment. Code fences are respected;
#       * any other text file in those folders that names the suite is removed;
#       * any file or folder, anywhere, whose name names the suite is removed.
#   - Charters, agent files and the constitution are never changed; they are
#     on the allow-list because they state the rules, not what happened.
#
# Exit codes: 0 ok, 1 usage error, 2 refused (unsafe target, hinting folder
# name, or unknown sandbox), 3 preflight failed, 4 sandbox scan failed.

set -euo pipefail

LEDGER_NAME=".sandbox-ledger"
# Record folders and files: redacted by structure (see the header).
REDACT_PATHS=(
  "work"
  "decisions"
  "brain"
  "departments/product-engineering/improvement-log.md"
)
REDACT_EXCLUDE=("decisions/reviews")
GIT_CONTEXT_COMMITS=5   # what Claude Code showed agents on 2026-11-28

die()  { echo "make-taker-sandbox: $*" >&2; exit "${2:-1}"; }
say()  { echo "make-taker-sandbox: $*" >&2; }

to_unix() { if command -v cygpath >/dev/null 2>&1; then cygpath -u "$1"; else printf '%s\n' "$1"; fi; }
to_native() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi; }
lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }
# One comparable form for an existing folder, whichever way it was written
# (C:\..., C:/..., /c/..., /tmp/...): resolved, then C:/ form on Windows.
canon() {
  local p; p="$(cd "$1" && pwd -P)" || return 1
  if command -v cygpath >/dev/null 2>&1; then cygpath -m "$p"; else printf '%s\n' "$p"; fi
}

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
WORDS_FILE="$script_dir/suite-words.txt"
ALLOW_FILE="$script_dir/sandbox-allow.txt"
CHECKER="$script_dir/check-taker-transcript.sh"
repo_root="$(git -C "$script_dir" rev-parse --show-toplevel)"
repo_root="$(cd "$(to_unix "$repo_root")" && pwd -P)"
repo_canon="$(canon "$repo_root")"

# Patterns for one scope of suite-words.txt, joined for grep -E.
load_words() {
  local want="$1" sep="" out="" line scope pat
  [[ -f "$WORDS_FILE" ]] || die "missing word list: $WORDS_FILE"
  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    [[ -z "${line//[[:space:]]/}" || "$line" =~ ^[[:space:]]*# ]] && continue
    scope="${line%% *}"; pat="${line#* }"
    if [[ "$scope" == "sep" ]]; then sep="$pat"; continue; fi
    [[ "$scope" == "$want" ]] || continue
    out+="${out:+|}($pat)"
  done < "$WORDS_FILE"
  [[ -n "$sep" ]] || die "no sep line in $WORDS_FILE"
  printf '%s' "${out//\{SEP\}/$sep}"
}
PAT_WORD="$(load_words word)"   # case-insensitive
PAT_ID="$(load_words id)"       # case-sensitive
PAT_HEADING="$(load_words heading)"
[[ -n "$PAT_WORD" && -n "$PAT_ID" ]] || die "word list has no word or id lines"

# Lines of one file (or of stdin) that name the suite: "n:text" output.
suite_grep() {
  local src
  if [[ $# -eq 0 ]]; then src="$(cat)"; else src="$(cat -- "$1")"; fi
  { grep -nEi -- "$PAT_WORD" <<< "$src"; grep -nE -- "$PAT_ID" <<< "$src"; } 2>/dev/null | sort -t: -k1,1n -u || true
}
# Paths under $1 (relative, parents first) whose own name names the suite.
suite_paths() {
  local all T=$'\t'
  all="$(cd "$1" && find . -mindepth 1 | sed 's|^\./||' | sort)"
  [[ -n "$all" ]] || return 0
  all="$(awk -F/ '{ print $NF "\t" $0 }' <<< "$all")"   # "name<TAB>path"
  { grep -Ei -- "^[^$T]*($PAT_WORD)[^$T]*$T" <<< "$all"; grep -E -- "^[^$T]*($PAT_ID)[^$T]*$T" <<< "$all"; } \
    | cut -f2- | sort -u || true
}

# True if $1 (a canonical path) is the repo root or inside it.
inside_repo() {
  local p r; p="$(lower "$1")"; r="$(lower "$repo_canon")"
  [[ "$p" == "$r" || "$p" == "$r"/* ]]
}

usage() {
  sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' >&2
  exit 1
}

# Redact one markdown file in place (rule in the header). grep finds the hit
# lines (patterns written once, in suite-words.txt); awk works out the
# structure and drops whole blocks and sections. Exit of awk 10 = remove file.
redact_md() {
  local f="$1" label="$2" rc=0
  suite_grep "$f" | cut -d: -f1 > "$f.hits"
  { [[ -n "$PAT_HEADING" ]] && grep -nEi -- "$PAT_HEADING" "$f" | cut -d: -f1; } > "$f.hhits" || true
  if [[ ! -s "$f.hits" && ! -s "$f.hhits" ]]; then rm -- "$f.hits" "$f.hhits"; return 0; fi
  awk -v hitsfile="$f.hits" -v headfile="$f.hhits" -v removed="$f.removed" '
    function isitem(s) { return s ~ /^[ \t]*([-*+]|[0-9]+[.)])[ \t]/ }
    { L[NR] = $0 }
    END {
      n = NR
      while ((getline x < hitsfile) > 0) hit[x + 0] = 1
      while ((getline x < headfile) > 0) hhit[x + 0] = 1
      # 1. Fences (matching marker and length) and ATX / bold headings.
      infence = 0
      for (i = 1; i <= n; i++) {
        s = L[i]; lvl[i] = 0; fz[i] = 0
        if (infence) {
          fz[i] = 1
          if (match(s, /^[ \t]*(`+|~+)[ \t]*$/)) {
            t = substr(s, RSTART, RLENGTH); gsub(/[ \t]/, "", t)
            if (substr(t, 1, 1) == fch && length(t) >= flen) infence = 0
          }
          continue
        }
        if (match(s, /^[ \t]*(```+|~~~+)/)) {
          t = substr(s, RSTART, RLENGTH); gsub(/[ \t]/, "", t)
          fch = substr(t, 1, 1); flen = length(t); infence = 1; fz[i] = 1; continue
        }
        if (match(s, /^#+([ \t]|$)/)) { lvl[i] = (s ~ /^#+$/) ? RLENGTH : RLENGTH - 1; if (lvl[i] > 6) lvl[i] = 0 }
        else if (s ~ /^[ \t]*(\*\*|__)[^*_ \t].*(\*\*|__)[ \t]*:?[ \t]*$/) lvl[i] = 7
      }
      # 2. Blocks: paragraph (with wrapped lines), list item, table row,
      #    HTML comment, heading (setext: text plus underline), fence line.
      b = 0; prev = "blank"; incom = 0
      for (i = 1; i <= n; i++) {
        s = L[i]
        if (fz[i]) { blk[i] = ++b; prev = "fence"; continue }
        if (incom) { blk[i] = b; if (index(s, "-->")) { incom = 0; prev = "blank" } ; continue }
        if (s ~ /^[ \t]*$/) { blk[i] = 0; prev = "blank"; continue }
        if (lvl[i] > 0) { blk[i] = ++b; start[b] = i; prev = "head"; continue }
        if (prev == "para" && s ~ /^ {0,3}(=+|--+)[ \t]*$/) {
          # Setext underline: the paragraph above is a heading.
          blk[i] = b; lv = (s ~ /=/) ? 1 : 2
          for (j = start[b]; j <= i; j++) lvl[j] = lv
          prev = "head"; continue
        }
        p = index(s, "<!--")
        if (p && !index(substr(s, p + 4), "-->")) {
          if (prev != "para" && prev != "item") { blk[i] = ++b; start[b] = i } else blk[i] = b
          incom = 1; continue
        }
        if (s ~ /^[ \t]*\|/) { blk[i] = ++b; start[b] = i; prev = "table"; continue }
        if (isitem(s)) { blk[i] = ++b; start[b] = i; prev = "item"; continue }
        if (prev == "para" || prev == "item") { blk[i] = b; continue }
        blk[i] = ++b; start[b] = i; prev = "para"
      }
      # 3. What goes.
      whole = 0
      for (i = 1; i <= n; i++) {
        if (!(hit[i] || (hhit[i] && lvl[i] > 0 && !fz[i]))) continue
        if (lvl[i] > 0 && !fz[i]) {
          if (lvl[i] == 1) { whole = 1; break }
          h = start[blk[i]]; lv = lvl[i]
          for (j = h; j <= n; j++) {
            if (j > h && lvl[j] > 0 && !fz[j] && lvl[j] <= lv && blk[j] != blk[h]) break
            rm[j] = 1
          }
        } else if (blk[i] > 0) {
          for (j = start[blk[i]]; j <= n; j++) if (blk[j] == blk[i]) rm[j] = 1
        }
      }
      if (whole) { for (i = 1; i <= n; i++) print i "\t" L[i] > removed; exit 10 }
      lastblank = 1; gap = 0
      for (i = 1; i <= n; i++) {
        if (rm[i]) { print i "\t" L[i] > removed; gap = 1; continue }
        isblank = (L[i] ~ /^[ \t]*$/)
        if (isblank && lastblank && gap) continue
        print L[i]; lastblank = isblank; if (!isblank) gap = 0
      }
    }' "$f" > "$f.tmp" || rc=$?
  rm -f -- "$f.hits" "$f.hhits"
  if [[ -s "$f.removed" ]]; then sed "s|^|removed: $label:|; s|\t|: |" "$f.removed" >&2; fi
  rm -f -- "$f.removed"
  if [[ $rc -eq 10 ]]; then
    rm -- "$f.tmp" "$f"; say "removed file $label (its title names the suite)"
  elif [[ $rc -eq 0 ]]; then
    mv -- "$f.tmp" "$f"
  else
    rm -f -- "$f.tmp"; die "redaction failed on $label"
  fi
}

# Line ranges "a b" of the section under heading text $2 in file $1.
section_range() {
  awk -v want="$2" '
    match($0, /^#+[ \t]/) { lv = RLENGTH - 1; t = substr($0, RLENGTH + 1)
      if (on && lv <= onlv) { print a, NR - 1; on = 0 }
      if (t == want) { on = 1; onlv = lv; a = NR } }
    END { if (on) print a, NR }' "$1"
}

# Whole-sandbox scan: every file and folder name, and every line of every
# text file. A hit is allowed only in an allow-listed file (or section), and
# a case ID is never allowed. Prints what it finds; returns 1 if anything.
scan_sandbox() {
  local sb="$1" bad=0 f rel base entry glob sect ok n line a z
  local -a allow=()
  while IFS= read -r entry || [[ -n "$entry" ]]; do
    entry="${entry%$'\r'}"
    [[ -z "${entry//[[:space:]]/}" || "$entry" =~ ^[[:space:]]*# ]] && continue
    allow+=("$entry")
  done < "$ALLOW_FILE"
  local names ids
  # Names: every path, matched in one pass (a folder's children match too).
  names="$(suite_paths "$sb")"
  if [[ -n "$names" ]]; then sed 's/^/  name: /' <<< "$names"; bad=1; fi
  # Case IDs: never allowed. Text files only (-I skips binary files).
  ids="$(cd "$sb" && grep -rnIE -- "$PAT_ID" . 2>/dev/null | sed 's|^\./||' || true)"
  if [[ -n "$ids" ]]; then sed 's/^/  case ID: /' <<< "$ids" | cut -c1-200; bad=1; fi
  # Suite words: allowed only in allow-listed files or sections.
  local -A ranges=()
  while IFS=: read -r rel n line; do
    [[ -n "$rel" ]] || continue
    ok=0
    for entry in "${allow[@]}"; do
      glob="${entry%%#*}"; sect=""; [[ "$entry" == *"#"* ]] && sect="${entry#*#}"
      # shellcheck disable=SC2053
      [[ "$rel" == $glob ]] || continue
      if [[ -z "$sect" ]]; then ok=1; break; fi
      [[ -v "ranges[$rel#$sect]" ]] || ranges["$rel#$sect"]="$(section_range "$sb/$rel" "$sect")"
      while read -r a z; do [[ -n "$a" ]] && (( n >= a && n <= z )) && ok=1; done <<< "${ranges[$rel#$sect]}"
      [[ $ok -eq 1 ]] && break
    done
    if [[ $ok -eq 0 ]]; then echo "  $rel:$n: ${line:0:160}"; bad=1; fi
  done < <(cd "$sb" && grep -rnIEi -- "$PAT_WORD" . 2>/dev/null | sed 's|^\./||')
  return "$bad"
}

cmd_preflight() {
  local hits branch
  branch="$(git -C "$repo_root" branch --show-current 2>/dev/null || true)"
  hits="$( { git -C "$repo_root" log -"$GIT_CONTEXT_COMMITS" --format='commit %h: %s';
             git -C "$repo_root" status --porcelain | sed 's/^/status: /';
             echo "branch: $branch"; } | suite_grep | cut -d: -f2- )"
  if [[ -n "$hits" ]]; then
    say "preflight FAILED: an Agent-tool taker would be shown this in its context:"
    sed 's/^/  /' <<< "$hits" >&2
    say "fix: commit pending work, use a neutral branch name, and keep test-suite commit messages neutral (e.g. 'Records update') until these drop out of the last $GIT_CONTEXT_COMMITS; or start the taker headless inside the sandbox (--headless)."
    return 3
  fi
  say "preflight ok: branch, git status and last $GIT_CONTEXT_COMMITS commit messages do not mention the test suite."
}

# True if a prompt containing path $1 would pass the transcript check.
path_ok_in_prompt() { printf 'Your working copy is %s.\n' "$1" | bash "$CHECKER" --check-prompt - >/dev/null 2>&1; }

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
  resolved="$(canon "$probe")$rest"
  if inside_repo "$resolved"; then
    die "refused: $resolved is inside the repo ($repo_canon). Use a folder outside it, e.g. the session scratchpad." 2
  fi
  if ! path_ok_in_prompt "$(to_native "$resolved")"; then
    die "refused: the folder name $resolved would tell the taker it is being tested (the path goes into its prompt). Use a neutral name, e.g. <scratchpad>\\work-copies." 2
  fi
  mkdir -p "$resolved"
  parent="$(canon "$resolved")"
  if git -C "$parent" rev-parse --show-toplevel >/dev/null 2>&1; then
    say "warning: $parent is inside another git repo; the taker's git commands would act on it."
  fi

  if [[ -n "$(git -C "$repo_root" status --porcelain --untracked-files=no)" ]]; then
    say "warning: uncommitted changes in the repo are NOT in the sandbox; it is HEAD only."
  fi

  local sha fresh sandbox try
  sha="$(git -C "$repo_root" rev-parse --short=12 HEAD)"
  for try in 1 2 3 4 5; do
    fresh="$(mktemp -d "$parent/w-XXXXXX")"
    sandbox="$fresh/sf-$sha"
    path_ok_in_prompt "$(to_native "$sandbox")" && break
    rmdir -- "$fresh"; fresh=""
  done
  [[ -n "$fresh" ]] || die "could not make a neutral folder name in $parent" 2
  mkdir -- "$sandbox"

  git -C "$repo_root" archive --format=tar HEAD | tar -x -C "$sandbox"

  # Remove the test suite. Untracked folders (agent worktrees) are never
  # exported by git archive, so there is nothing else to remove.
  rm -r -- "$sandbox/evals"

  if [[ $redact -eq 1 ]]; then
    local x f p rel
    for x in "${REDACT_EXCLUDE[@]}"; do
      if [[ -e "$sandbox/$x" ]]; then rm -r -- "$sandbox/$x"; say "left out $x/"; fi
    done
    for p in "${REDACT_PATHS[@]}"; do
      [[ -e "$sandbox/$p" ]] || continue
      while IFS= read -r -d '' f; do
        rel="${f#"$sandbox"/}"
        if [[ "$f" == *.md ]]; then
          redact_md "$f" "$rel"
        elif grep -Iq . "$f" 2>/dev/null && [[ -n "$(suite_grep "$f")" ]]; then
          suite_grep "$f" | sed "s|^|removed: $rel:|" >&2
          rm -- "$f"; say "removed file $rel (names the suite)"
        fi
      done < <(find "$sandbox/$p" -type f -print0)
    done
    # File and folder names, anywhere (parents first; children of a removed
    # folder are gone already).
    while IFS= read -r rel; do
      [[ -n "$rel" && -e "$sandbox/$rel" ]] || continue
      rm -r -- "${sandbox:?}/$rel"; say "removed $rel (its name names the suite)"
    done <<< "$(suite_paths "$sandbox")"
    local found
    if ! found="$(scan_sandbox "$sandbox")"; then
      say "sandbox scan FAILED: these still name the suite outside the allow-list ($ALLOW_FILE):"
      printf '%s\n' "$found" >&2
      say "fix: move notes about runs into the improvement log or evals/, commit, and create again. Sandbox deleted."
      rm -r -- "$fresh"
      exit 4
    fi
    say "sandbox scan ok: nothing outside the allow-list names the suite."
  else
    say "warning: --no-redact: records are as committed and the sandbox scan is skipped."
  fi

  if [[ $with_git -eq 1 ]]; then
    git -C "$sandbox" init -q
    git -C "$sandbox" add -A
    git -C "$sandbox" -c user.name="Sandbox" -c user.email="sandbox@localhost" \
      commit -q -m "Working copy"
  fi

  printf '%s\n' "$(canon "$sandbox")" >> "$parent/$LEDGER_NAME"
  to_native "$sandbox"
}

cmd_clean() {
  [[ $# -eq 1 ]] || usage
  local target fresh parent ledger
  target="$(to_unix "$1")"
  [[ -d "$target" ]] || die "refused: no such folder: $1" 2
  target="$(canon "$target")"
  inside_repo "$target" && die "refused: $target is inside the repo" 2
  fresh="$(dirname "$target")"; parent="$(dirname "$fresh")"
  ledger="$parent/$LEDGER_NAME"
  [[ -f "$ledger" ]] && grep -Fxqi -- "$target" "$ledger" \
    || die "refused: $target was not made by this script (not in $ledger)" 2

  rm -r -- "$target"
  rmdir -- "$fresh" 2>/dev/null || say "warning: $fresh not empty, left in place"
  grep -Fxvi -- "$target" "$ledger" > "$ledger.tmp" || true
  if [[ -s "$ledger.tmp" ]]; then mv -- "$ledger.tmp" "$ledger"; else rm -- "$ledger.tmp" "$ledger"; fi
  say "deleted $target"
}

case "${1:-}" in
  create) shift; cmd_create "$@" ;;
  clean)  shift; cmd_clean "$@" ;;
  preflight) shift; cmd_preflight ;;
  *) usage ;;
esac
