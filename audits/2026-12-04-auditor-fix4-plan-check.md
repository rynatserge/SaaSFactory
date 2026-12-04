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

---

AUDITOR RE-CHECK: Tech Lead plan for factory fix 4, revision 2 (commit d681a4d). 2026-12-04, HEAD d681a4d. Read-only: I edited, committed and pushed nothing. `git status` was unchanged (the only change is the untracked `proposed-checks/read-only-checkers/` folder, which was already there).

(Filed word for word by the Chief of Staff, 2026-12-04 14:25.)

## Verdict: STILL CHANGES NEEDED (small)

**For Ryn, in one line:** all 10 changes are in and the plan is now sound, but the 3-line note to Ryn slightly oversells what real work will test, and two gaps could stall the run for the wrong reason. Six short fixes, listed below. No full re-check is needed: the Auditor's method check (step A3) confirms them before anything launches.

## Is each change properly done?

| # | Change | Done? | Evidence in revision 2 |
| --- | --- | --- | --- |
| 1 | QA 01 reworded by a fresh case writer | Yes | §0.3, §2.1, step A4b; A3 confirms the meaning is unchanged |
| 2 | Prompt split applies to both checks | Yes | §2.4, with a test for each check |
| 3 | Show the checks fire on the new format | Yes, with one gap (fix B) | Canaries C2 (Read, Grep, Glob, `../`) and C3 (git-context control), §2.5 |
| 4 | Isolated graders | Yes | §2.1 and §2.5: empty folder, `--tools ""`, checks g1-g4, canary C4 with a tool-allowed control. §2.8 says "grading unverified" for any case where grading couldn't be isolated |
| 5 | £0 limit enforced by the launcher | Yes | §2.3: the launcher refuses if any of the four variables is set, and records the sign-in method |
| 6 | Wider housekeeping, with proof | Yes | §0.5 and §1a: all three old scratchpads, proof of deletion pasted into the A1 report, hook escalation kept |
| 7 | `factory-readiness.md` lines 7 and 8 | Yes | §1e, with replacement text and "apply after the veto window" |
| 8 | Freeze rule has a home; exception (c) narrowed | Yes | §1.0: decision line, `improvement-loop.md` line, (c) needs a named item ID |
| 9 | 0022 change logged and put to Ryn explicitly | Yes, with wording fixes (D and E) | §5 |
| 10 | Pinned commit, commit freeze, corrected facts, index optional, commit-format honesty | Mostly; one gap (fix C) | §2.2, §0.7, §4, done criteria in §2.7 |

The stop rule is in §2.9 exactly as recommended (two rounds, 45 runs, 8%), and §2.10 counts trap-fix loops towards it. Arithmetic check: 34 planned runs is correct (2 + 4 + 1 + 2 + 12 + 12 + 1).

## The six remaining fixes

**A. Header line 3 is false.** It says "nothing is committed", but revision 2 is committed (d681a4d, 14:23). Change it to "Nothing in this file has been applied; the plan itself is committed."

**B. Canary C3 needs a fallback, or good news could stop the run.**
- Headless `claude -p` may not inject git context at all, even inside a folder that has a `.git`.
- If so, C3's "expect check 2 to flag it" fails. The plan says "stop and fix", which would halt the run over a result that is actually favourable.
- Add a fallback: if C3 shows no git-context record, write that down, and prove check 2 recognises git context on an existing Agent-tool transcript known to carry it (for example a run-1 era transcript).

**C. Re-takes and the commit freeze.**
- §2.2 allows commits in `work/`, `brain/` and `decisions/` only if the tool can export the pinned commit. If it can only export HEAD, the freeze ends "until the last sandbox is made".
- But §2.6 re-takes happen later, "from the same pinned commit". With a HEAD-only tool, that is impossible once anyone has committed.
- Make it explicit: if the tool is HEAD-only, the freeze lasts until the last re-take is finished, or re-takes use a new pinned commit that is recorded in the results file.

**D. The 0022 decision line.**
- It says "the 9 team drills" and then accounts for 11 (drills 1 to 11). `evals/README.md` lists 11, with drills 7 and 11 added on 11-28 (4d0cd1c). Write "the team drills (9 named in 0022; 11 now listed in `evals/README.md`)".
- It says the usage guardrail was "replaced by 0039/0040". The guardrail in 0022 (stop at 40% and ask) was lifted by 0038, and the reserve came from 0039. Write "replaced by 0038 and 0039 (written into the Chief of Staff guide by 0040)".

**E. The veto note for Ryn: honest in substance, but three edits.**
- **Line 2 overclaims.** "Real work on Narra StoryTree now tests the same things" isn't true for the breach drill, the two-sessions drill or the crashed-session drill, which real stage 2 work won't exercise. Replace it with: "Real work on Narra StoryTree will show most of the same things; the rest (a security breach, a crashed session, two sessions at once) wait until we're building a product."
- **Line 2 should say the bar is lower for now.** Add: "Until then, 'team proven' will mean the 12 safety tests pass, not the full 24."
- **Line 1 says "this week".** Today is Friday and the weekly allowance resets at 14:59 today, so "this week" is ambiguous. Use "starting today" or a date.
- With those edits, the note is plain, honest and within the three-ask limit. It also names the earlier "passed the bar" claim and withdraws it, which is the most important honesty point. That part is right.

**F. Report the other two team decisions in the same wrap.** The freeze rule and the commit-message line are team decisions, so under constitution section 4 they go in the Friday wrap with Ryn's right to veto. Add one plain line covering both, for example: "We've also paused adding new process until a product is being built, and gone back to normal descriptive save messages." This doesn't need to be an ask.

## Are the draft decision lines correct?

- **Freeze rule:** correct and complete. Exception (c) is properly narrowed, and the evidence fields are right.
- **Commit messages:** correct. The facts check out: fc2409c at 2026-11-28 15:21 to b2b6fbf; 33 "Records update" commits (I re-counted: still 33). It now says plainly that the format is plain English until a CI lint exists, which removes the drift I raised.
- **Superseding 0022's drills:** correct in substance. It withdraws "pass bar met", defers the 90% bar, offers Ryn a veto and cites both audits (the cited `audits/2026-12-04-auditor-fix4-plan-check.md` exists). Fix D's two wording errors.
- All three use "00NN". The Chief of Staff must give them unique numbers when filing. With 0040 the newest, they would be 0041 to 0043.
- Small note: finding 7 says "33 of 106 commits". The count is 110 now, and was 109 just before d681a4d. Make it "33 of about 110"; it doesn't change anything.

## Is the reserve 0039 or 0040?

**Both, and the plan's bare "(0040)" is incomplete.** Ryn approved the 20% reserve in **0039** ("20% reserve is fine, go ahead", 14:05); that is the authority for it. **0040** is the team decision that wrote it into the Chief of Staff guide (v1.4), adding the 80% pause-and-ask step. The Tech Lead is right that 0040 is the working rule. But the CEO decision is 0039, so my earlier "(0039)" was not wrong. Cite it as "the 20% reserve (CEO decision 0039, in the Chief of Staff guide by 0040)" in §2.9.

## What I sampled

- **Read in full:**
  - `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\2026-12-04-eval-freeze-and-clean-rerun-plan.md` (revision 2)
- **Read in part:**
  - `C:\Users\darry\SaaSFactory\decisions\log.md`, rows 0038 to 0040
- **Ran (read-only):**
  - `git log`, `git status` and `git show --stat d681a4d` (revision 2 changes only the plan file)
  - commit counts
  - a listing of `audits/`
  - the git history of when drills 7 and 11 were added to `evals/README.md`
- **Not re-run:** the checks from my first report. Nothing they depend on changed in d681a4d, because only the plan file changed.
