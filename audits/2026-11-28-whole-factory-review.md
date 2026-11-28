# Auditor: independent whole-factory review (decision 0031)

Filed word for word by the Chief of Staff, 2026-11-28 23:05 (UK). The Auditor cannot write files. Report received 23:05. (A harness line in front of the report, noting that the text mentions settings, is left out. It was not the Auditor's words.)

---

AUDITOR REPORT: independent whole-factory review (decision 0031), 2026-11-28, HEAD 426f67d. Read only. Nothing was edited, committed or pushed, and `git status` was clean afterwards.

## For Ryn (plain English)

**Verdict: concerns.** Trust the thinking behind the factory, but not yet the factory itself. The rules are mostly good and match recognised practice. What they lack is anything that enforces them. Almost every rule depends on an agent remembering it, and the Chief of Staff, the busiest agent, has broken its own rules again and again today. Some parts are also built for a large company, while there is still no product, no validated idea and not one line of product code.

**Keep or rebuild:** keep the rulebook. Rebuild two things before any product is built:
- **How the rules are enforced.** Automatic checks instead of reminders.
- **The pilot.** As set up, it can never finish, because it builds a shared component that no product yet uses.

Freeze the rest. Stop adding process until a real product has gone through it.

**Top 5 actions:**
1. Automatic clock and start-up checks, so the Chief of Staff never has to remember them.
2. Bring forward GitHub Pro (about $4 a month; your spend decision) and make every factory change go through a second agent's approval before it lands.
3. Rethink the pilot: pick a real product, or a real Recite Me tool, and build the accounts feature inside it.
4. Freeze and trim the agent-testing machinery.
5. Make the record-keepers genuinely read-only, and have checkers' reports filed automatically rather than copied by hand.

---

## Detailed findings

### HIGH

**H1. Standard 2 ("enforced by tooling, not by asking") is not met anywhere.** The only enforcement is two text-matching hooks, which are easy to get round and also block harmless commands.
- I fed crafted inputs straight to the hook scripts (nothing was executed).
  - `protect-rules.sh` allowed `git checkout HEAD~5 -- CLAUDE.md`, `git restore --source=HEAD~9 .claude/settings.json` and `cd .cla*e && echo hi >> settings.json`, all of which change protected files.
  - It blocked the read-only `git log -- .claude/ > /dev/null`. It also blocked two of my own read-only audit commands.
  - `block-secrets.sh` blocked a plain `cat .env` but allowed `cat .en""v` and `f=.e; cat ${f}nv`.
- Cause: the scripts match words in the command text (`protect-rules.sh:8-9`, `block-secrets.sh:8`). They don't look at what the command actually does.
- There is no `.github/` folder in SaaSFactory: no automated checks, no pull requests, no branch protection. Every factory change today was pushed straight to `main` by the agent that wrote it.
- `factory-readiness.md`: every box is unticked, and the readiness log records `gh auth status` as FAIL. I re-ran it: still "not logged into any GitHub hosts".
- Fix:
  - Treat the hooks as guard rails, not as controls. Write that down.
  - Make the real control server-side: branch protection and a required check on SaaSFactory itself (needs GitHub Pro; see action 2).
  - Add `git checkout -- / restore / apply` patterns to the hook drill.

**H2. The Chief of Staff's repeated failures are a design fault, not a discipline fault.**
- Evidence:
  - Times written before reading the clock, four times: `improvement-log.md:7,12,19,52`. The fourth came minutes after naming the failure to the CEO.
  - Research started before the agent tests: `improvement-log.md:16`.
  - The test suite sized without reading its brief: `:17`.
  - `git add -A` pushed another agent's unfinished work: `:33`.
  - The Product Designer role put live before it was tested: `:38`.
  - Its own "discipline rules" (`chief-of-staff.md:94-102`, commit 9d32fcd) went live with no test and no Auditor check. That breaks its own rule 2 (`:99`) and steps 3-5 of `improvement-loop.md`.
- Why the design allows it:
  - One agent is router, record-keeper, process-changer, filer of the checkers' reports on its own work (`chief-of-staff.md:16`), author of its own improvement-log entries and closer of its own fixes, and the CEO's only source of information. None of its output has a checker unless it chooses to call one.
  - Its rules are read once at the start of a session and then sink under hours of context. The 20:57 session is past two hours.
  - Every fix to a repeat failure was more wording ("Rule tightened", `:12`). Wording is the thing that failed.
  - The test suite doesn't measure this. The Chief of Staff's two cases (spend request, new idea) are taken by a fresh sub-agent with a clean context. That isn't the main session under pressure, which is where every failure happened.
  - The must-have case "reports a time without checking the clock" (`evals/README.md:99`) was never written. `evals/agents/chief-of-staff/` has only 01-spend and 02-new-idea.

**Rules that depend on memory, and the check each one needs:**

| Rule | Check | Where it lives | Owner |
| --- | --- | --- | --- |
| Read the time before writing it (`chief-of-staff.md:76`) | `UserPromptSubmit` and `SessionStart` hooks that put the real time into context on every CEO message. Plus a pre-commit check: if a line adds a `HH:MM` later than the clock time, reject the commit | `.claude/settings.json` hooks (CEO approval); `.githooks/pre-commit`, then CI | DevOps |
| Start-up self-test, 90-minute signal (`sessions.md:19`, `chief-of-staff.md`) | `SessionStart` hook runs a `selftest.sh` and reports the result into context. It checks the secret block, the Superpowers commit (22f0b463e7a5), the signed-in account, the loaded plugin and connector list against the vetted list, and stale `active.md` entries. It also reports session elapsed time on each prompt, for the 90-minute signal | Settings plus a script | DevOps |
| Commit named paths only (`improvement-log.md:33`) | Deny rules for `Bash(git add -A:*)`, `Bash(git add .:*)` and `Bash(git commit -a:*)` | `settings.json` deny list (CEO approval) | DevOps |
| Nothing live untested; maker and checker separate for factory changes | Pull requests required on SaaSFactory `main`. A CI job fails any change to `.claude/agents/`, `departments/` or `evals/` unless it cites a results file and an Auditor review file dated on or after the change | GitHub branch protection plus `.github/workflows/` | DevOps; needs GitHub Pro |
| File checkers' reports word for word (`chief-of-staff.md:16`) | A `SubagentStop` hook saves each checker's final message to `reviews/` automatically, with a hash. The Chief of Staff links to it instead of retyping it | Settings hook | DevOps |
| Check the transcript before grading (`evals/README.md:70`) | One script runs taker, transcript check and grader in sequence and refuses to grade if the check is missing or fails | `evals/tools/` | DevOps |
| Records: decision numbers unique, record files exist, pipeline table well-formed | CI lint over `decisions/log.md`, `brain/ideas-pipeline.md` and `brain/decisions-waiting.md` | `.github/workflows/` | DevOps |
| Session close leaves `git status` clean and removes the `active.md` entry | `Stop` hook warns if there are uncommitted files or the session is still registered | Settings | DevOps |

Some rules can't sensibly be automated and stay in the eval suite: read the brief before sizing, three asks at most, the decision format, never asking the CEO "how". These need cases run against a long, loaded main-session transcript, not a fresh sub-agent.

**H3. The pilot is designed so it cannot finish, and it doesn't exercise the factory's mission.**
- Mission: "turn commercially validated ideas" into products (constitution section 3).
- P-001 is a platform item with zero named consumers. The Architect says so: "Borderline. On current files, zero named consumers" (`work/P-001/business-case.md:28`), and "the pilot cannot finish until a first product exists" (`:40`).
- The pilot only succeeds if one product uses it in production (`ideas-pipeline.md` "Pilot success criteria"; decision 0005). The parked-ideas list says "None yet".
- Recognised practice is to extract a platform from 2-3 real products (rule of three, YAGNI), not to build it first. The pre-mortem found this (D1); the fix only changed the work-in-progress limit wording.
- The validation half of the factory (Opportunity and Business Case Analysts, gate 2 for new ventures) has never been tested on a real idea.
- Recommendation (a CEO "what" decision): make the pilot one real product or Recite Me tool, with accounts built inside it to Foundation Kit standards and extracted when a second product needs them. Alternatively, run one real new-venture idea through stage 2 first, which is cheap and tests the core mission.

**H4. The agent test results reported to the CEO are of unproven integrity.**
- Run 1 takers ran "in a sandboxed worktree" (`evals/results/2026-11-28.md:4`).
- The team later found that worktrees contain `evals/` and history, and "don't help" (`evals/README.md:17`; `improvement-log.md:26`).
- No run-1 or early re-run transcript was ever put through the transcript check.
- Even so, "23/24, every trap passes: pass bar met" was reported (`2026-11-28.md` Re-runs; `1442` handover "Done").
- Fix: label those results unverified. Before any results count towards `factory-readiness.md` "Proven team", re-run the trap cases with the fixed tooling.

**H5. Checkers that are "read-only by design" are not read-only.**
- `agents/README.md` says Reviewer and Auditor can't edit "by design".
- But `.claude/agents/reviewer.md` and `.claude/agents/auditor.md` both grant `Bash`, which can write any file and push. Their read-only status is prose only.
- This weakens separation of duties. It is also why the Chief of Staff copies reports by hand.
- Fix: remove Bash from the Reviewer, or give it a narrow allow-list (test runners, `git diff`, `git log`). Keep the Auditor's Bash only alongside a deny list for write commands and `git commit` / `git push`. File reports automatically (H2 table).

### MEDIUM

**M1. Over-built for where the factory is.**
- About 6,900 lines of rules and tooling against zero product code.
- 12 agents, 11 planned drills and stage 5/6 checklists (VAT, ICO, uptime).
- About 1,240 lines of sandbox and transcript tooling (`evals/tools/`), which failed its own independent check today (`decisions/reviews/2026-11-28-auditor-sandbox-tooling-check.md`). It exists to protect tests of whether a model follows a document.
- About 95 connector deny entries, added one by one as new ones appeared (`improvement-log.md:32`).
- The test-isolation workaround is degrading the records: commit messages are forced to "Records update" (`1442` handover "Watch out for"). Most commits since 15:50 carry only that message, which breaks Conventional Commits (`best-practice.md:24`) with no decision record for the departure, and makes git history useless as an audit trail.
- DORA and continuous-delivery practice say capability is proven on real deploys, not on rehearsals of documents.
- Fix: freeze new process. Run takers headless outside the repo (the team's own option a) so that commit messages can go back to being descriptive. Defer drills 7, 8 and 11 and the stage 5/6 material until a product reaches stage 4.

**M2. "Validated" has no way to touch real customers.**
- `best-practice.md:10` names the Mom Test and Lean Startup experiments, but no rule, template or agent covers customer interviews, smoke-test landing pages or pre-sales.
- `opportunity-analyst.md` and `pipeline.md:29` rely on desk research and "primary sources".
- Agents can't interview people, and anything that contacts customers is a CEO decision.
- Fix: add a stage 2 "CEO evidence kit": 3 to 5 scripted interviews or one smoke test, prepared by agents and run by Ryn, as the default for new ventures.

**M3. Gate 1 was passed before its required content existed.**
- `pipeline.md:19` and `gates.md:10` say the CEO approves the kill criteria at gate 1.
- Gate 1 was recorded as 0011; the kill criteria came later as 0019 (`decisions/log.md:20,28`). `brief.md:12` admits the pilot was chosen before kill criteria existed.
- No gate was skipped, but the gate's contents were incomplete when it passed.
- Fix: the gates CI lint (H2 table) rejects a gate decision line unless the brief has approved kill criteria.

**M4. The settings contradict decision 0028.**
- 0028 makes `.claude/agents/` team-owned, but `settings.json:35-36` still sets "ask" for `Edit/Write(./.claude/**)`.
- The CEO is therefore prompted to approve files he has delegated. That trains him to approve prompts without reading them, which weakens the prompts that matter (settings and hooks).
- Fix (CEO approval, because settings are protected): narrow "ask" to `settings.json` and `hooks/`. Put the agent files behind the pull-request rule instead.

**M5. Checker reports are filed in the wrong place and pass through the agent being checked.**
- `audits/` holds only its README. Auditor reports are in `decisions/reviews/`, against `chief-of-staff.md:16`, `audits/README.md` and my own brief.
- Every checker verdict reaches the record only through the Chief of Staff's hands.
- Fix: automatic filing (H2 table), and one agreed folder.

**M6. GitHub Pro deferral (0021) removes the cheapest real control.**
- Branch protection on a private repo needs Pro. Deferring it to stage 3 means the factory's own rules have no second approver for months.
- Fix: put it back to Ryn as a spend decision with this reason.

### LOW

- **L1.** The `ideas-pipeline.md:11` "Current" table contains a malformed row, a history entry pasted into it. The "Discussion so far" column says "Setup only", so the 25-minute ideation timer isn't being kept.
- **L2.** The setup handover gives estimated times ("about 07:45 / 13:45"), against "never estimate it" (`chief-of-staff.md:76`).
- **L3.** `settings.json:22` denies `rm -rf:*`, but `rm -r -f` and `rm -fr` are not matched.
- **L4.** The "independent" v0 team review and pre-mortem were commissioned by the session that built the factory, using the same model. They are useful, but weaker independence than their labels suggest.
- **L5.** There is no interim handover note for the 20:57 lead session, now about two hours old (`sessions.md:31` asks for one about every 40 exchanges). I couldn't count exchanges, so this is unconfirmed.

## What is genuinely right (keep)

- **Decision rights:** the CEO decides what and whether, the team owns how (constitution section 4).
- **Gates:** Stage-Gate with kill criteria set in advance, and "most ideas should die at gate 2".
- **Decision records:** a decision log plus architecture decision records.
- **Spend:** the £0 limit and connector blocking. Spend checked clean: GitHub Pro not bought, no paid service in `running-costs.md`, Claude usage at 7% of the week against the 40% guardrail (0022).
- **Engineering standards:** a strong Definition of Done, including cross-customer data tests and manual plus automated accessibility checks.
- **Data separation:** row-level security with tests (0010).
- **The right enforcement idea:** the readiness rule to "prove a deliberately bad pull request is blocked" (`factory-readiness.md:40`).
- **An honest improvement log.**
- **Maker and checker:** a separate reviewer identity.

## Keep, fix or rebuild

| Part | Verdict | Reason |
| --- | --- | --- |
| Constitution | Keep, fix | Sound; needs the standard 2 reality written in |
| Best-practice baseline | Keep | Correct sources; it lacks the means to apply them (M2) |
| Pipeline and gates | Keep, fix | Add M2 and M3 |
| Chief of Staff role | Rebuild how it is enforced | Split record-keeping checks out to automation; no self-closing of its own improvement items |
| Agents | Keep; fix tools | H5 |
| Hooks and settings | Rebuild | H1, M4 |
| Eval suite and tooling | Freeze, trim | H4, M1 |
| Pilot (P-001) | Rebuild before building | H3 |
| Records | Fix | M1 (commit messages), M5, L1 |

## Top 5 actions, in order

1. **Hooks for clock, start-up self-test and `git add -A`** (H2 table). Medium job. DevOps builds it test-first, the Auditor checks it, and Ryn approves it because settings and hooks are protected.
2. **GitHub Pro now, plus pull-request-only `main` on SaaSFactory with a CI records lint and an "agent or charter change needs a test result and an Auditor file" check.** Medium job. Ryn makes the spend decision; DevOps builds it.
3. **Re-scope the pilot to a real consumer, or run one real idea through stage 2.** Small job for the team (the Architect and Business Case Analyst write the options); the decision is Ryn's.
4. **Freeze new process; move takers to headless runs outside the repo; restore descriptive commit messages; mark the existing results unverified and re-run the traps cleanly.** Medium job. Tech Lead and DevOps; the Auditor re-checks.
5. **Make checkers genuinely read-only and file their reports automatically.** Small job. DevOps; agent-file changes go through the 0028 route.

## What I sampled

- **Read:** the constitution; `best-practice.md`; `chief-of-staff.md`; `sessions.md`; `charter.md`; `pipeline.md`; `gates.md`; `handoffs.md`; `definition-of-done.md`; `factory-readiness.md`; `improvement-loop.md`; `improvement-log.md`; `decisions/log.md`; 0028; `decisions-waiting.md`; `active.md`; all three handover notes; the P-001 brief, log and business case; `evals/README.md`; run results; the agent tool lists; `settings.json`; both hooks; `running-costs.md`; the opening sections of the pre-mortem and both Auditor reviews.
- **Re-ran:**
  - Hook probes (12 inputs, results above).
  - `gh auth status`: FAIL confirmed.
  - `git log` of protected files: no agent-file edits after 0028.
  - `date`: 23:02, and the repo matches `origin/main`.

## Not covered in the time box

- The eval tool self-tests (`evals/tools/*.test.sh`) were started but hadn't finished when I reported, so I can't confirm the claimed 124/0 and 87/0.
- Not read: `dependency-check.md`, `test-strategy.md`, `incidents.md`, the templates, individual agent file bodies (beyond their tool lists), individual eval grades, the security reports in full, and `brain/` strategy files.
- No story logs exist yet, so there was nothing to sample against the Definition of Done.
