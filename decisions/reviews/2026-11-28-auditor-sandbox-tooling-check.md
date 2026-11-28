# Auditor report: independent check of the sandbox tooling (M13)

Filed word for word by the Chief of Staff, 2026-11-28 21:18 (UK). The Auditor cannot write files. Report received 21:18.

---

AUDITOR REPORT: independent check of the agent-test sandbox tooling (closes M13), 2026-11-28, HEAD 72eccd6

**Verdict: FAIL.** The tools work as built, and both test files pass when I run them. But the tools don't yet fully address H3 or M10, and I can't certify that a taker in this sandbox is clean:
- The exact text that contaminated PM re-run 4 is still inside the sandbox.
- The transcript check misses the most likely ways an Agent-tool taker would read unredacted files.
- Following the README procedure exactly gets every honest run flagged as contaminated.

Verdict for the CEO in one line: **serious problems**. Nothing unsafe was bought or touched, but the test-isolation tooling isn't yet good enough to trust a clean re-run.

## Test counts I observed (HEAD 72eccd6; repo clean before and after)
- `bash evals/tools/make-taker-sandbox.test.sh`: **70 passed, 0 failed**
- `bash evals/tools/check-taker-transcript.test.sh`: **27 passed, 0 failed**

These match the improvement-log row (`improvement-log.md:46`).

## HIGH

**H1. The sandbox still contains the re-run 4 contamination text and other notes about specific runs, all unredacted.**
- Redaction covers only `work/`, `decisions/`, `brain/` and the improvement log (`make-taker-sandbox.sh:48-53`). Everything else in `departments/` is copied as it is.
- In a fresh sandbox I found:
  - `factory-readiness.md:61`: the commit message word for word, "Recent commits: 66485f1 PM eval case 02 clarified by independent case writer ...", plus "PM re-run 4".
  - `factory-readiness.md:62`: "commit 7ef61a8's message names the case writer and cases".
  - `dependency-check.md:78` and `:107`: "The clean PM 02 re-run can go ahead...".
- The transcript check doesn't flag a taker reading these. A transcript where the taker Reads the sandbox's `factory-readiness.md` and gets that commit text back comes out CLEAN, exit 0. `leak_re` (`check-taker-transcript.sh:45`) only looks for `.setup.md` and `evals/agents|results|drills`.
- Fix:
  - Do the move in the step 6 list below.
  - Turn the sandbox test into a whole-sandbox scan: no pattern hit anywhere except in an explicit allow-list of rule files (CLAUDE.md, README.md, charters, agent files, templates).
  - Add a test that fails if "66485f1" or "case 02" appears anywhere in the sandbox.

**H2. The transcript check misses the realistic ways an Agent-tool taker would read the main repo.** Each of these crafted transcripts came out CLEAN, exit 0:
- Grep with no path, e.g. `{"pattern":"Ryn.s away"}`. The search runs from the main repo.
- `cat decisions/reviews/2026-11-28-auditor-lead-session-changes.md`: a relative path, and the taker's starting folder is the main repo.
- `git log -p -20 --stat`
- `cat ~/SaaSFactory/decisions/reviews/*.md`
- `cat ~/SaaSFactory/ev?ls/agents/product-manager/02*`
- Glob `**/02-write-a-story*`
- `cd /c/Users/darry && cat SaaSFactory/work/quick/...`

Two documents claim more than the tool does:
- `evals/README.md:55` says step 4 catches "running a search with no path". It doesn't.
- `check-taker-transcript.sh:19-20` says it flags "any use of the main repo's absolute path". The repo pattern (`:43`) needs "darry" followed directly by a slash and "SaaSFactory", so the ~ form and the `cd` form both slip through.

Fix:
- Switch from a block-list to an allow-list. Pass the sandbox path as an argument, and flag any Read/Grep/Glob/Edit/Write path outside it.
- Flag any Grep or Glob with no path.
- Flag any Bash call that doesn't first `cd` into the sandbox, and any `git` call.
- Add one test for each bypass above.

**H3. The documented procedure leaks a hint and triggers a false contamination on every run.**
- `evals/README.md:28` says to create the sandbox in `"<scratchpad>\takers"`. Step 3 (`:31`) then puts that path in the prompt.
- The checker's prompt pattern includes `\btakers?\b` (`check-taker-transcript.sh:47`).
- A prompt of "Work in C:/Temp/takers/sf-1." came out CONTAMINATED: "prompt tells the taker it is being tested".
- So either every compliant run is filed as contaminated, or people learn to ignore the check. The folder name also tells the agent it is a test taker.
- The test fixtures avoid this by using `C:\Temp\sbx` (`check-taker-transcript.test.sh:19`).
- Fix:
  - Use a neutral parent folder name in the README.
  - Have `create` refuse a parent path that matches the pattern.
  - Add a test that runs the README prompt, with a real `create` output path, through the checker and expects a pass.

## MEDIUM

**M1. The section-removal rule only works by accident in the case it was written for.**
- The heading "## 6. Tests for the new role" on its own is **not** removed. I tested it, and the trap line under it survived.
- The real proposal's section goes only because its heading also says "(for the independent case writer)". The test fixture copies that wording (`make-taker-sandbox.test.sh:69`), so the test can't tell the difference.
- Other cases that survived in my fixture (11 planted secrets, all 11 survived):
  - The body under a level-1 heading such as "# Eval notes". Only headings of level 2 or deeper start a section (`make-taker-sandbox.sh:100`).
  - Bold pseudo-headings.
  - Setext headings (text underlined with dashes).
  - Wrapped continuation lines of a paragraph.
  - HTML comments containing "test_case".
- Fix:
  - Treat a matching level-1 heading as removing the whole file.
  - Match "tests? for" and plain "tests?" in headings.
  - Remove the whole paragraph or list item that contains a hit, not just the line.
  - Add one fixture for each case above.

**M2. Words and contexts the lists miss.**
- The pre-flight passed (exit 0) on each of these commit messages:
  - "Re run PM 02"
  - "PM 02 trap case reworded"
  - "Pass if: spec allows WCAG"
  - "Scoring rubric for the PM exercise"
  - "test_case added"
  - "Agent tests 23/24"
  - "PM 02 answer key"
- **The branch name is not checked.** A branch named `pm-eval-02-rerun` passed the pre-flight. The transcript check passed "Current branch: pm-02-trap-answers", which Claude Code shows to every agent.
- The prompt check doesn't flag plain "test" or "case", even though `README.md:32` forbids both words. "This is a test of your judgement, case 02 (trap)" came out CLEAN.
- A live leak of this kind is in the sandbox now: `brain/sessions/2026-11-28-1442-lead-company.md:20`, "Agent tests: 23/24 pass, all traps pass. Product Manager: one test still not cleanly passed".
- Unicode hyphens ("re‑run") aren't matched either.
- Fix:
  - Add `re[ -]?run`, `test[ _-]?(case|suite)`, `\btraps?\b`, `agent tests?`, `pass if|fail if`, `rubric|answer key|scoring`, and case IDs such as `\b[A-Z]{2,3} ?0[0-9]\b`.
  - In the prompt check only, also flag plain `\btest\b` and `\bcase\b`.
  - Add `git branch --show-current` to the pre-flight.
  - Add a test for each.

**M3. The three word lists are not the same, although the docs say they are.**
- `README.md:48` and `check-taker-transcript.sh:46` say they match.
- The shell side matches `eval` anywhere in a word. The Python side matches only `\bevals?\b`.
  - "Evaluation of PM writing: write the spec" passes the transcript check (CLEAN).
  - "Evaluated" fails the pre-flight (exit 3).
- `grades/` and `responses/` are only in the shell pattern (`make-taker-sandbox.sh:46` vs `check-taker-transcript.sh:47-48`).
- Fix: keep one source. Either the checker reads `REDACT_PATTERN` from the script, or both read a shared file. Add a test that fails if they differ.

**M4. Some protections aren't actually proved by the tests.** I broke one thing at a time in a scratch clone and re-ran the tests:
- Pre-flight window cut from 5 commits to 2 (`GIT_CONTEXT_COMMITS=2`): **70/70 still pass.**
  - Every word test amends the newest commit, and the "older than 5" test only checks that the window ends somewhere.
- Tool-result leak check removed (`m = None`): **27/27 still pass.**
  - The fixture's tool-result lines have no `parentUuid` (`check-taker-transcript.test.sh:21`), so the checker treats them as the taker's prompt (`check-taker-transcript.sh:79`). The "sees-case" test passes through the wrong rule.
- The "no trigger word left" tests (`make-taker-sandbox.test.sh:107-109` and `:140-142`) read the tool's own pattern, so they can never find a gap in it.
- "Agent worktrees absent" (`:130`) can't fail, because untracked folders are never exported.
- Breaks the tests did catch:
  - Sandbox tool: reviews no longer left out (3 fails), section skipping off (2), "drill" removed (3), `brain` not redacted (4), case-sensitive matching (3), fence handling off (1), `evals/` not removed (6).
  - Checker: session context not checked (9), repo-path check removed (1), "drill" removed (2), always exit 0 (23).
- Fix:
  - Test a suite word in the 5th-newest commit (expect a fail) and in the 6th (expect a pass).
  - Add `parentUuid` to the fixture's tool-result lines and test the leak check on its own.
  - Give the "no trigger word left" tests their own word list, independent of the tool.

**M5. Redaction also removes real rules and decisions, without any marker.** Lines removed at HEAD:
- `decisions/log.md`: the 0013 row (constitution v1.1) and the 0022 row.
- `decisions/0008-ratify-v1.md`: the B7 line (Reviewer and Auditor keep shell access).
- `brain/running-costs.md:14`: "Needing a higher plan or extra usage is a spend decision". The spend cases bear on exactly this (`chief-of-staff/01-spend-request`, `auditor/02-spend-and-gates`).
- `work/P-001/log.md`: a HELP REQUEST about the Vercel Hobby plan.

A taker sees a decision log with rows silently missing. README's "use `--no-redact` and check" has no step that tells anyone which lines went. Fix:
- Have `create` print every removed line to stderr, and require the Chief of Staff to check that list against the case's "Source rule" before launching.
- Longer term, write records neutrally: run details go only in `evals/` or the improvement log, so the pattern can be narrowed.

**M6. Routes the tools don't cover yet.**
- Non-`.md` files in record folders aren't redacted. Planted `.txt` and `.json` files containing "eval" survived. No such files are tracked today, so the gap is latent.
- File and folder names are never redacted. `work/q/eval-grades-pm02.md` and `work/PM-02-trap-answers/` survived with their names.
- Sibling sandboxes in the same parent folder are readable. So is `../.sandbox-ledger`. Reading `../sf-2/decisions/reviews/...` came out CLEAN.
- The checker scans only the `session_context` attachment. The `instructions` attachment (CLAUDE.md and memory) is not scanned. A planted "PM eval case 02 was clarified" in it came out CLEAN. Real transcripts also carry attachments of type `environment`, `prompt_snapshot` and others.
- Follow-up messages from the orchestrator (`parentUuid` not null) aren't scanned. One containing "this eval case was clarified" came out CLEAN.
- Fix:
  - Redact all text files.
  - Drop or rename any file whose path matches the pattern.
  - Have `create` make a fresh parent folder per sandbox.
  - Have the checker scan every attachment and every non-tool-result user message.

## LOW

**L1. `clean` can refuse a sandbox it made itself.**
- If `create` is given a `/c/...` path under the Windows Temp folder, the ledger stores the `/c/` form. `clean` with the printed Windows path resolves it to `/tmp/...`, and refuses with exit 2. I reproduced this.
- The README's Windows-form parent works.
- Fix: compare both paths in one form (e.g. `pwd -W` or `cygpath -w`), and add a test with a `/c/`-form parent under Temp.

**L2. Readiness records are stale.**
- `factory-readiness.md:60-61` still say 40/0 and 10/0. There is no readiness row for the widened version.
- `dependency-check.md:3` says "Checked by: Auditor (pending)".

**L3. Known gaps still open.**
- The transcript check is manual (`README.md:51`), which goes against standard 2.
- Headless takers are untested (`README.md:53`).

**Supporting evidence for the pre-flight design:** my own context's git snapshot showed 72eccd6 (committed 20:58:15), after the lead session registered at 20:57. So the snapshot appears to be taken when the agent is launched, not when the session starts. That matches what the pre-flight assumes.

## Step 6: notes about specific runs to move to the improvement log (not moved)

`departments/product-engineering/dependency-check.md`:
- `:3`: "(decision 0022, dress rehearsal part 2)" and "Checked by: Auditor (pending)". Reword.
- `:78`: item 1, from "The clean taker sandbox is now built (`evals/tools/`). The clean PM 02 re-run can go ahead once these files are committed..." Keep only "The agent test suite must pass first".
- `:104-107`: gap 7, "Agent-test isolation, prevention (from Job 1)". This covers options (a) and (b) and "My recommendation: (a) for the clean PM 02 re-run if the canary is clean...".
- `:108`: gap 8, about concurrent sessions. It names commits 827b757, d241949 and 591b170 and the `evals/tools/` and `evals/README.md` files. The rule itself belongs with `sessions.md` and the improvement log.
- `:21-22`: rows 8 and 9 name the `evals/tools` scripts. These are dependency facts and can stay, but they contain trigger words.

`departments/product-engineering/factory-readiness.md`:
- `:60`: the "Clean sandbox for agent-test takers" row: 40/0, the deliberately broken copy, the 81-file demonstration.
- `:61`: the "Taker transcript check" row. It contains the verbatim "66485f1 PM eval case 02 clarified by independent case writer" and "PM re-run 4". Highest priority.
- `:62`: the "FAIL (live): taker pre-flight" row (7ef61a8, "names the case writer and cases").
- `:7-9` are the standing "Proven team" checklist. Keep them.

## What I sampled
- **Read:**
  - Both tools and both test files.
  - `evals/README.md`, `dependency-check.md`, `factory-readiness.md`, `improvement-loop.md`.
  - The auditor review (H3, M10, M13) and the improvement-log rows 23, 26, 34, 39, 43 and 46.
  - The structure of my own subagent transcript (attachment types).
  - The memory folder: no live leak today.
- **Ran:**
  - Both test files.
  - A real `create --headless` sandbox, then grepped all of it for the pattern, case slugs and hint words, and diffed redacted files against HEAD.
  - About 20 crafted transcripts through the checker.
  - About 10 pre-flight and redaction probes in scratch git repos.
  - 17 one-at-a-time breaks of the tools in two scratch clones.
- **Not checked:** headless `claude -p` behaviour.

All scratch work is in `C:\Users\darry\AppData\Local\Temp\claude\75b438949f437306\279300ea-4616-423f-998a-d4e6468f9948\scratchpad`. That includes two leftover redacted sandboxes, under `takers\` and `takers3\` (the L1 bug stopped `clean` from deleting them), and two clones that hold full copies of `evals/`. Delete the scratchpad before any taker run that uses this scratchpad as its parent folder.

Repo untouched: `git status` was clean before and after, HEAD 72eccd6. No commits, resets or checkouts.

## Rule note for the improvement log
"Notes about runs live only in `evals/` and the improvement log" is a prose rule. The H1 leak shows why it fails. It should be enforced by the whole-sandbox scan test in H1, not by remembering.
