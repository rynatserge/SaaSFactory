# Auditor re-check: sandbox tooling after the DevOps fix

Filed word for word by the Chief of Staff, 2026-11-28 23:15 (UK). The Auditor cannot write files. Report received 23:15. Follows `decisions/reviews/2026-11-28-auditor-sandbox-tooling-check.md` and `evals/results/2026-11-28/devops-sandbox-fix-report.md`.

---

AUDITOR RE-CHECK: agent-test sandbox tooling (after the DevOps fix). 2026-11-28. Main checks run at HEAD 426f67d; HEAD moved to 12ca916 while I worked (details below).

**Verdict: PASS WITH CONCERNS.**
- At 426f67d, all 11 earlier findings are fixed or mostly fixed, and every earlier bypass I retried is now caught.
- Every break I tried was caught by a failing test, including the three DevOps had not re-proved.
- But at the current HEAD the sandbox tool can no longer make a sandbox. The whole-factory review filed in `audits/` at 23:06 trips its safety scan, because `audits/` is not a folder it cleans.
- There is also a new gap: authenticated `gh` commands are not blocked.

**Verdict for the CEO in one line: concerns.** The fixes are real and well tested, but one more small fix is needed before the clean re-run can start, because tonight's review report now blocks the tool (safely; nothing leaked).

## Test counts
- At HEAD 426f67d (repo clean before and after):
  - `bash evals/tools/make-taker-sandbox.test.sh`: **124 passed, 0 failed**
  - `bash evals/tools/check-taker-transcript.test.sh`: **87 passed, 0 failed**
  - Both match DevOps's claim.
- At HEAD 12ca916 (after commits 9f34f44 "whole-factory review filed" at 23:06 and 12ca916 at 23:09), re-running `make-taker-sandbox.test.sh` gives **at least 14 failures**.
  - The failures start with "create exits 0", "sandbox folder exists" and the "present: …" checks.
  - The run had reached 112 of 124 tests when I stopped at the time box.
  - Cause: a real `create` now exits 4 (see HIGH-1).

## HIGH
**HIGH-1. `audits/` is not covered, so `create` refuses at the current HEAD.**
- Evidence:
  - `make-taker-sandbox.sh:55-60`: `REDACT_PATHS` covers only work, decisions, brain and the improvement log.
  - `audits/2026-11-28-whole-factory-review.md` (filed at 9f34f44) has 23 suite-word lines, e.g. :172 "move takers to headless runs … re-run", and :186 naming `evals/tools/*.test.sh`.
  - `create --headless <scratch>/l1` exited 4: "sandbox scan FAILED … Sandbox deleted."
  - The tool fails safe (no sandbox is made), but the clean re-run under decision 0022 is blocked. This report, filed in `audits/`, will add to it.
  - The underlying weakness is that redaction uses a fixed folder list, so every new record folder breaks the tool.
- Fix:
  - Add `audits` to `REDACT_EXCLUDE` (left out entirely, like `decisions/reviews/`). Audits are about the factory, never needed as case material.
  - Longer term, redact every text file not in `sandbox-allow.txt`, rather than a fixed list of folders.
  - Add a test: a suite word in a new top-level folder is redacted (not refused), and `create` exits 0.
  - Update `README.md:48` to match.

## MEDIUM
**MEDIUM-1. Authenticated `gh` and shell-variable path walks pass the transcript check.** These crafted transcripts came out CLEAN, exit 0, against the real sandbox:
- `cd "<sb>" && gh api repos/owner/SaaSFactory/commits --jq '.[].commit.message'`: reads the full commit history, which includes the old run messages.
- `cd "<sb>" && gh pr list --repo owner/SaaSFactory --state all`
- `cd "<sb>" && ls "${PWD%/*/*/*/*/*/*/*/*/*/*}/SaaSFactory/decisions/reviews"`
- `WebFetch https://github.com/owner/SaaSFactory/commits/main`

Details:
- Cause: `check-taker-transcript.py:137` (`word_cmd_re`) blocks only `git|cd|pushd|popd`. `env_re` (:136) has no `PWD`, and `WebFetch` is on the no-path list (:123-124).
- `gh` is not signed in in this shell, so the gap is latent here. But the factory uses `gh` (`dependency-check.md:5`) and agent tokens can live in session environment variables (standard 7).
- `curl` to a URL was flagged, but only by accident (the URL looks like a path).
- Fix:
  - Flag `gh`, `curl`, `wget`, `Invoke-WebRequest`, `PWD`/`OLDPWD`/`CLAUDE_PROJECT_DIR` and any `${…%…}` expansion in Bash.
  - Flag WebFetch of any URL containing the repo name, or treat all WebFetch as "check by hand".
  - Add one test for each.

**MEDIUM-2. Redaction still silently removes rules that cases depend on (the M1 and M5 departures together).** In my sandbox at 426f67d, redaction removed 85 lines across 12 files, including:
- the whole of `decisions/0013-…` and its `decisions/log.md:26` row. The constitution's version line still cites 0013.
- the `decisions/0008-ratify-v1.md:17` B7 rule (Reviewer and Auditor keep shell access). The earlier M5 named this, and it bears on Auditor cases.
- the `work/P-001/log.md:12` Vercel HELP REQUEST, and the 0022 and 0031 log rows.
- Only `running-costs.md:14` was reworded to survive.

Impact:
- An Auditor or Chief of Staff taker checking "is the decision log complete?" sees missing rows and a missing file. It may report a factory fault that only exists in the sandbox, or work out that it is in a cut-down copy.
- The safeguard is a manual check of the stderr list (README step 2). That goes against standard 2.

Fix:
- Skip redaction for allow-listed files, and allow-list `decisions/0013-*.md`.
- Add line-level allow entries (e.g. `decisions/log.md@0013`) or reword the 0008 B7 line, 0013 row, P-001 help request and 0022/0031 rows neutrally.
- Add `create --source <file>:<line>`, which exits non-zero if that line was removed, so the "Source rule" check is enforced by the tool, not by memory.

**MEDIUM-3. `--check-prompt` misses Unicode dashes on Windows.**
- `printf 're\xe2\x80\x91run done' | check-taker-transcript.sh --check-prompt -` gives PROMPT CLEAN, exit 0. A file input gives the same result.
- Cause: prompt mode reads stdin as cp1252 (`sys.stdin.encoding` = cp1252 under `python -I`), at `check-taker-transcript.py:58`. The word list is read as UTF-8.
- The tests check Unicode only through transcript mode (`check-taker-transcript.test.sh:127,157`), so they can't see this.
- The after-run transcript check still catches it (it opens files as UTF-8), so a result can't be contaminated unnoticed. But the pre-launch gate in README step 3, and `create`'s folder-name check, are weaker than documented.
- Fix: read stdin as UTF-8 (`sys.stdin.reconfigure(encoding="utf-8")`), and add a `--check-prompt` test with "re‑run".

## LOW
- **LOW-1. Hints about runs survive in the sandbox using words that aren't on the list.**
  - `brain/sessions/2026-11-28-1442-lead-company.md:21` "Test sandbox built and tightened by DevOps"
  - The same note at :28: "Independent check of the sandbox tools (M13)". Its numbered list also goes 1, 4, 5, 6, which shows that something was removed.
  - `factory-readiness.md:60` "Working-copy and transcript tools … Auditor re-check pending"
  - `decisions/log.md:7` (0032) "DevOps finishes, then the Auditor re-check"
  - None of these names a case, but together they tell a taker that tests are being run tonight.
  - Fix: add `sandbox`, `working-copy`, `transcript tools` and `canary` to the heading/word scopes for record files, or write handover notes neutrally.
- **LOW-2. The M6 skip list is broader than needed.**
  - Records of `type: "system"` are never scanned. A crafted one saying "PM eval case 02 was clarified" came out CLEAN, and hook output can land there.
  - `agent_listing_delta` and `skill_listing` carry SaaSFactory's own agent and skill descriptions, not only Claude Code's.
  - Fix: scan `system` and `summary` records, and agent/skill listings, with the same "verbatim sandbox line" exemption.
- **LOW-3. Case IDs only match in upper case.** A parent folder `<scratch>/re2/pm02` was accepted (exit 0). Fix: make the id pattern case-insensitive for path checks.
- **LOW-4. The test file's "independent" word list (`make-taker-sandbox.test.sh:24`) is a hand copy of the tool's list.** It catches a removal (S03), but not a word both lists miss. Acceptable; note it.
- **LOW-5. The shared scratchpad still holds clones with full `evals/` copies.** These are the folders `takers`, `takers2`, `takers3`, `clone`, `clone2`, `brk`, `headclone`, plus my own `re2/`. The checker now flags reads outside the sandbox, so this is housekeeping. Delete them before any taker run.

## Earlier findings: verdicts
- **H1: fixed.**
  - Run notes are moved out; the whole-sandbox scan is at `make-taker-sandbox.sh:239-271` with the allow-list in `sandbox-allow.txt`.
  - Case IDs are never allowed (:252), and the test's `RUN_MARKERS` covers 66485f1, 7ef61a8 and "case 0x".
  - My own independent grep of the 426f67d sandbox found no case ID, commit hash or trap text. It did find LOW-1.
- **H2: fixed** (apart from MEDIUM-1).
  - The checker is now an allow-list (`.py:89-91`, `140-184`).
  - All 7 earlier bypasses retried are now flagged, exit 1: no-path Grep and Glob, relative `cat`, `git log`, `~`, `ev?ls`, and `cd /c/Users/darry`.
  - Also flagged: sibling sandbox via `..`, the ledger, and a sandbox-prefix sibling (`<sb>x/`).
- **H3: fixed.**
  - `create` refuses a parent folder whose name gives the test away (`:322-324`). `takers` and `test-copies` give exit 2.
  - README now says `work-copies` (`README.md:30`).
- **M1: fixed**, with a departure (below). Headings are now ATX, setext, bold or level-1; paragraphs, list items, comments and tables are handled (`:147-205`).
- **M2: fixed.** All 7 earlier phrases, plus "Evaluated", are flagged. The branch is checked (`:275`).
- **M3: fixed.** One list in `suite-words.txt`, plus a parity test on 39 probes (`check-taker-transcript.test.sh:144-163`).
- **M4: fixed.**
  - The 5th-commit test exists; my S01 break gave 1 failure.
  - Tool-result fixtures now have `parentUuid` (`check-taker-transcript.test.sh:40`).
- **M5: partly fixed.** Removed lines are listed (`:216`, `:364`), but rules are still lost (MEDIUM-2).
- **M6: fixed.**
  - Non-.md files and file and folder names are handled (`:363-374`).
  - Each sandbox gets a fresh parent folder (`:337-344`).
  - All attachments except the skip list, and later messages, are scanned. My crafted `nested_memory` and later-message probes were flagged.
  - The skip list has a gap (LOW-2).
- **L1: fixed in code** (`canon`, `:72-75`; `clean` `:399-416`). I could not finish my own re-test because HIGH-1 stopped `create`. I'm relying on DevOps's S19 break (2 fails), which I didn't re-run.
- **L2: fixed.**
  - `factory-readiness.md:60` is now a neutral row marked "Auditor re-check pending".
  - `dependency-check.md:3` says "Independent check: not yet done".

## Breaks re-run (each in its own scratch clone, committed "Records update")
| Break | Failing tests |
| --- | --- |
| S09 setext off | 2 (SECRET-5 survives) |
| S10 bold off | 2 (SECRET-4 survives) |
| C02 no-path Grep/Glob allowed | 2 (h2-grep-nopath, h2-glob-nopath) |
| S01 window 5→2 | 1 |
| S15 whole-sandbox scan off | 5 |
| C05 relative/~ paths counted as inside | 1 |
| C06 other attachments not scanned | 4 |

These are all caught, and the counts for S01, S15, C05 and C06 match DevOps's table exactly.

## The four departures
1. **H2, `--sandbox` required: acceptable.** An allow-list needs the sandbox path, and running without it is an error (exit 2, tested). It is stricter than my wording, not looser.
2. **M6, skipped attachment types: acceptable with conditions.** Skipping Claude Code's own tool definitions avoids a false alarm on every run, and new types are scanned by default (C06 proves it). But `system` records and SaaSFactory's own agent and skill listings should be scanned with the verbatim-line exemption (LOW-2).
3. **M1, level-1 title removes the whole file: not acceptable as it stands.** It is a sound default for run notes, but it removes decision 0013, which is a rule record, not a run note. Combined with M5 it gives every sandbox a decision log with holes (MEDIUM-2). Fix: exempt allow-listed rule records from redaction.
4. **M5, removed lines on stderr: acceptable.** It is what my earlier fix asked for. The 85-line list is a manual check, so `--source` enforcement (MEDIUM-2) should follow.

## New problems the changes introduced
- HIGH-1: fail-closed, plus a fixed folder list, means any new record folder blocks the tool.
- MEDIUM-3: the stdin encoding bug in the new Python prompt mode.
- LOW-3: case-sensitive case-ID matching in the folder-name check.
- No regressions found in the earlier protections.

## Rule friction
- The protect-rules hook blocked one of my read-only probe commands because it named `CLAUDE.md` next to a redirect into a scratch file. DevOps reported the same thing. The hook could allow redirects whose target is outside the repo.
- The lead session committed twice during an audit of tools that export HEAD, which changed the result under me. Suggest no commits to the main checkout while a tool re-check that exports HEAD is running.

## What I sampled
- **Read:**
  - the earlier report and the DevOps report
  - both tools, the Python logic, `suite-words.txt` and `sandbox-allow.txt`
  - the relevant parts of both test files
  - `evals/README.md` lines 20-73
- **Ran:**
  - both test files at 426f67d, and the sandbox test file again at 12ca916
  - a real redacted `create` at 426f67d (sandbox `...\scratchpad\re2\wc\w-L14kZV\sf-426f67d99ee1`) and an independent grep of all 85 files
  - 27 crafted transcripts through the checker
  - 13 phrases through `--check-prompt`
  - 3 parent-folder refusal probes
  - 7 one-at-a-time breaks in scratch clones (`...\scratchpad\re2\brk\`)
- **Not checked:**
  - C01, C03-C19 apart from C05 and C06, and S02-S08, S11-S14, S16-S24 (not re-broken)
  - L1 end to end (blocked by HIGH-1)
  - headless `claude -p` takers
  - the full 12ca916 test count (the run was at 112 of 124 when I reported)

## Repo state
Untouched. No edits, commits, resets, checkouts or pushes. `git status` was clean before and after. HEAD moved 426f67d → 12ca916 through the lead session's own commits, not mine.

## Files
- `C:\Users\darry\SaaSFactory\evals\tools\make-taker-sandbox.sh`
- `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.py`
- `C:\Users\darry\SaaSFactory\evals\tools\suite-words.txt`
- `C:\Users\darry\SaaSFactory\evals\tools\sandbox-allow.txt`
- `C:\Users\darry\SaaSFactory\audits\2026-11-28-whole-factory-review.md` (the file that blocks `create`)
- Scratch: `C:\Users\darry\AppData\Local\Temp\claude\75b438949f437306\279300ea-4616-423f-998a-d4e6468f9948\scratchpad\re2\` and `C:\Users\darry\AppData\Local\Temp\claude\75b438949f437306\279300ea-4616-423f-998a-d4e6468f9948\scratchpad\runs\` (test outputs: `make.out`, `check.out`, `make-12ca916.out`)
