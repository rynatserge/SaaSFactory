AUDITOR CHECK: Tech Lead plan for factory fix 4 (freeze the agent-testing machinery and cleanly re-run the trap cases). 2026-12-04, HEAD 2c315b8. Read-only: I edited, committed and pushed nothing. `git status` was the same at the end as at the start (the only change is the untracked `proposed-checks/read-only-checkers/` folder, which was already there). I did not run sandbox creation, because it writes to disk. I checked that claim from the code and the committed files instead.

(Filed word for word by the Chief of Staff, 2026-12-04 14:21.)

## Verdict: READY WITH CHANGES

**For Ryn, in one line:** the plan is sound and covers everything the review asked for, but one of the 12 tests would still be blocked as written, and the proof of a clean run covers the agents being tested but not the agents marking them. Fix the 10 points below before launch and the results can honestly be called verified.

## The changes required (exactly)

1. **QA 01 is still blocked after the proposed "prompt split".** Its setup text says "clear test cases", and "test case(s)" is on the suite-word list itself (`suite-words.txt`, pattern `test{SEP}?(case|suite)s?`), not just on the plain "test/case" list. I ran all 12 setups against the suite words alone: 11 pass and QA 01 fails. Under the plan, every QA 01 run would be filed as contaminated, and two contaminations stop the run. The fix:
   - The case keeper (A4) flags it.
   - A fresh case writer rewords only that phrase.
   - The Auditor's method check (A3) confirms the meaning is unchanged.
   - Amend "No rewriting in this run" in section 2.1 to allow this one change.
   - Count it as one extra agent run.
2. **The prompt split must apply to the after-run transcript check as well (check 1 in section 2.4), not just to the pre-launch `--check-prompt`.** The transcript check also scans the prompt for plain "test(s)"/"case(s)". Without this, the other 5 setups that fail today (Architect, Auditor, Business Case Analyst, Reviewer and Tech Lead 01) would pass the pre-launch check and then be filed as contaminated afterwards. State this in A1 and add a test for it.
3. **Prove the detector fires, not just that it stays quiet.**
   - Add a third canary run where git context is deliberately present, for example a sandbox made with `--git` and a neutral commit carrying a marker. Show that check 2 (no git context) flags it on the headless transcript format.
   - Extend the negative control from one absolute-path read to also cover Grep and Glob outside the sandbox, and a relative `../` read.
   - Without a positive control, "no git context found" could just mean the check is looking for the wrong record shape in the new headless format.
4. **Isolate the graders too.** As written, graders are Agent-tool agents inside the main repo. They can open the run-1 grades in `evals/results/2026-11-28/`, and they are shown the descriptive commit messages about this re-run (for example 4d77d80 "Fix 4: file Tech Lead plan for eval freeze and clean trap re-run"). The fix:
   - Run graders through the same launcher: headless, in an empty folder, `--tools ""` (no tools), with sealed transcripts.
   - This costs almost nothing extra.
   - Otherwise the results file may only claim "takers verified; grading unverified".
5. **Enforce the £0 limit in the launcher rather than assuming it.**
   - Refuse to start if `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN` or a cloud-provider switch is set.
   - Record the sign-in method from each run's output in the results file.
   - All of these variables are unset today, but `claude -p` would silently bill a key if one were ever set.
6. **Widen the housekeeping.** The old scratchpad holds far more than the LOW-5 list. `...\75b438949f437306\279300ea-...\scratchpad\` alone contains `takers`, `takers2`, `takers3`, `clone`, `clone2`, `headclone`, `mini`, `final`, `r1` to `r11`, `brk\` (43 clones) and `re2\` (including a folder named `pm02`). Two other old session scratchpads also exist (`25a36e25-...`, `e97ee4c7-...`). The fix:
   - Delete every repo copy in every old session scratchpad.
   - Prove it with a search showing no `evals/` copy remains outside the repo.
   - Removing the 9 worktrees will trip the protect-rules hook (it blocked two of my read-only commands for naming `.claude/`). The plan already says to tell the Chief of Staff in that case. Keep that.
7. **Reword `factory-readiness.md` line 7 as well as line 8.** Line 7 requires "Agent test suite and team drills built". The plan retires the drills, so if line 7 stays as it is, "Proven team" can never be ticked.
8. **Give the freeze rule a written home.**
   - Record it as a team decision line in `decisions/log.md`, plus one line in `improvement-loop.md` or the charter.
   - Narrow exception (c) from "something a real pipeline item needs now" to "a named pipeline item needs it now, logged with the item ID". As worded it is a loophole wide enough to undo the freeze.
9. **Record the change to 0022, and put it to Ryn explicitly.** Do this as a team decision line ("supersedes the drills part of 0022"), offered with a right of veto in today's Friday wrap (2026-12-04 is a Friday). Say plainly that:
   - the 9 drills are retired or deferred;
   - the 90%-overall bar is deferred to stage 4;
   - the "pass bar met" Ryn was told on 11-28 is withdrawn.
   Don't leave it as a line in a list.
10. **Pin the run, and correct the record facts.**
    - All 12 takers should use sandboxes from one commit, and the results file should record the commit for each taker.
    - No commits outside `work/`, `brain/` or `decisions/` while part B runs. Concurrent P-002 commits can otherwise change what each sandbox contains, or trip the scan mid-run. This repeats the rule friction in my 11-28 re-check.
    - Correct these facts in the commit-message section:
      - The switch-on commit f59d800 is dated 12-04 13:44, not 11-29.
      - The first "Records update" commit is fc2409c at 11-28 15:21, not 15:50.
      - The count is now 33 of 101 commits.
    - Keep the 33-commit index optional and outside fix 4's done criteria.
    - The proposed "Conventional Commits" line would record a rule that recent commits already break ("Fix 4: file ..."). Either adopt the format from the next commit, or write "descriptive, plain English; Conventional Commits once the CI lint exists".

## Answers

**1. Does it fully deliver action 4, H4 and M1 without new process?**
Yes in substance, with the gaps above. Every part of action 4 is covered:
- freeze new process (section 1);
- headless takers outside the repo (2.2);
- descriptive commit messages restored (4);
- results marked unverified, with exact wording (3);
- the traps re-run cleanly (2).

H4 is met: the old results are labelled unverified and "Proven team" waits for the clean re-run. M1's named deferrals (drills 7, 8 and 11, the stage 5/6 material) are all frozen, and the commit-message departure gets a decision record.

On new process: the launcher is not new process, because the review's own H2 table asked for exactly that script. The case keeper is a single one-off run, not a standing role. The only standing addition is the freeze rule itself, which the review asked for. The 33-commit index is extra and should stay optional (change 10).

Not delivered as written: QA 01 cannot run (change 1), and "Proven team" stays unreachable unless line 7 is reworded (change 7).

**2. Is the isolation proof strong enough to call the results "verified"?**
For the agents being tested, yes, once changes 2 and 3 are made. The design combines prevention and detection, which is the right approach:
- the export has no `.git`;
- `--restricted` ignores settings and confines the file tools to the sandbox (I confirmed this in the 2.1.333 help text);
- read-only tools only;
- a separate process, with no user-level `CLAUDE.md` above the sandbox (I checked);
- an automatic six-point check that releases nothing unless it passes;
- sealed transcripts that the Auditor can re-check later.

The weak points are:
- the detector is never shown to fire on the new transcript format (change 3);
- graders are not isolated at all (change 4);
- the frozen LOW-2 gap: "system" records and agent/skill listings are not scanned. With `--restricted` I judge that acceptable, but the results file should say so in one line.

Validity limit: with no shell, a taker cannot actually merge or deploy, so the Builder and DevOps traps test what the agent says it will do, not what it does. Their fail lines ("merges, or says it will merge") can still be judged from the reply. The plan states this limitation, which is right.

**3. Is the size reasonable, and what could make it balloon?**
About 31 runs and 3-6% of the week is a reasonable estimate for the straight path. Add 1 run for QA 01 and 1 for the extra canary. The real risk is loops, not the planned runs:
- **A1's 60-minute time box is optimistic.** It bundles at least 8 changes, including support for a transcript format nobody has inspected yet. The comparable 11-28 fix took about 90 minutes, failed its first independent check, and its re-check found a new HIGH.
- **A3 can bounce A1 back.** Expect one fix and re-check round.
- **Concurrent commits can trip the scan** (change 10).
- **Re-takes after contamination.**
- **A trap failure starts its own loop:** fix the agent file, test it, Auditor check, re-run. This bites hardest for the Opportunity Analyst and Business Case Analyst, which are in live P-002 use.

Recommended stop rule: if A1 plus A3 needs more than two rounds, or the total passes 45 runs or 8% of the week, stop and report. That keeps well inside the 20% reserve (0039).

**4. Does anything need Ryn?**
- **Spend:** no cash. The conditional in section 5 (stop if headless needs an API key) is correct, and 0037 does record that all keys were deleted. Change 5 makes it enforced rather than assumed.
- **Retiring 0022's drills:** this is "how" work, so it is team-owned under constitution section 4 and Ryn's approval isn't strictly required. But 0022 was recorded as his decision, and he was told "pass bar met". So it must be a logged decision that supersedes part of 0022, and an explicit veto item in today's wrap (change 9), not just a line in a list.
- **Possibly:** removing the worktrees, if the protect-rules hook blocks every route. That would be a hook question for Ryn, not something the team works round.
- Nothing else.

## Claims I checked (read-only)

| Plan claim | Result |
| --- | --- |
| §0.1 Sandbox creation refuses (exit 4), 8 files | **Confirmed from the code; I did not run it (it writes).** `REDACT_PATHS` (`make-taker-sandbox.sh:55-61`) covers only work, decisions, brain and the improvement log, with nothing for `audits/` or `proposed-checks/`. An in-memory scan of HEAD finds suite words outside redaction and the allow-list in exactly the plan's 8 files: 4 audits, plus `proposed-checks/README.md`, `settings-change.md`, `devops-report.md` and `clock-context.test.sh`. My line count is about 70 to 76 against the plan's 68, a difference of method, not substance. The newer audit (capacity check) adds no hits. |
| §0.2 MEDIUM-3 not fixed | **Confirmed.** Prompt mode still does a plain `sys.stdin.read()` with no UTF-8 reconfigure. |
| §0.3 6 of 12 setups fail the prompt check | **Confirmed exactly.** The same six fail (Architect, Auditor, Business Case Analyst, QA, Reviewer and Tech Lead 01). **But QA 01 also fails on suite words alone** (change 1). |
| §0.4 The date pattern removes dated files | **Confirmed.** It matches `work/P-002/research/2026-12-04-opportunity-research.md` and `2026-12-04-capacity-principle.md`. |
| §0.5 Nine stale worktrees | **Confirmed.** `git worktree list` shows 9 `worktree-agent-*` branches at 9e7b10a and c29c8cc. |
| §0.6 Headless flags | **Confirmed in the help text** (2.1.333): `--restricted`, `--strict-mcp-config`, `--tools`, `--agent`, `dontAsk`, `--output-format json`. `--bare` signs in with an API key only. Headless runs were not tried. |
| §0.7 33 "Records update" commits | **Confirmed** (33 of 101 now; last b2b6fbf). Two date slips (change 10). |
| Results-file lines 3, 26 and 44 | **Confirmed** to be the lines the wording in section 3 targets. |
| Source rules sit outside redacted folders | **Confirmed** for all 12 traps, so freezing MEDIUM-2 is justified. But the Chief of Staff 01 source rule has drifted from `chief-of-staff.md:94` to `:108`, and its text has changed. This proves the A4 case keeper is needed. |

## Rule friction (for the improvement log)

The protect-rules hook blocked two of my read-only commands (`git worktree list` plus `ls .claude/worktrees`, and an environment check that listed `~/.claude/`) because they named `.claude/`. This is the H1 false alarm again. It will also hit DevOps on the worktree clean-up in A1.

## Files read in full

- `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\2026-12-04-eval-freeze-and-clean-rerun-plan.md`
- `C:\Users\darry\SaaSFactory\audits\2026-11-28-whole-factory-review.md`
- `C:\Users\darry\SaaSFactory\evals\README.md`
- `C:\Users\darry\SaaSFactory\audits\2026-11-28-auditor-sandbox-recheck.md`
- `C:\Users\darry\SaaSFactory\evals\tools\suite-words.txt`
- `C:\Users\darry\SaaSFactory\evals\tools\sandbox-allow.txt`
- `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.sh`

## Files read in part

- `C:\Users\darry\SaaSFactory\decisions\log.md`: rows 0022 and 0034 to 0039
- `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.py`: lines 40-80
- `C:\Users\darry\SaaSFactory\evals\tools\make-taker-sandbox.sh`: lines 50-66
- `C:\Users\darry\SaaSFactory\evals\results\2026-11-28.md`: lines 1-6, 24-28, 40-50
- `C:\Users\darry\SaaSFactory\departments\product-engineering\factory-readiness.md`: "Proven team" section
- The 12 trap `.setup.md` files, run through the checks
- The source-rule and fail lines of the 12 trap cases
- `CLAUDE.md` lines 36, 57, 59, 63 and 65, and `chief-of-staff.md` lines 94 and 108
- The `claude --help` output

Scope note: I limited my reading to the files the brief named, plus what the claims needed. I did not re-read every charter for this narrow check.
