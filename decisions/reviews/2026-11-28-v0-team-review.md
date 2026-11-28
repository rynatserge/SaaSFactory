# v0 team review (2026-11-28)

Eight reviewers (Opportunity Analyst, Product Manager, Architect, Tech Lead, Security, DevOps & Release, QA covering Builder and Reviewer, Auditor covering Business Case and Chief of Staff) each reviewed v0 from their role, read-only. 62 findings in total. Auditor verdict: **concerns** — nothing yet enforces or checks P-001, and four gaps would stall the pilot.

Findings raised by several reviewers are merged below. Status: **approved and applied** as v1 (decision 0008).

## A. Pilot blockers

| # | Finding | Raised by | Proposed amendment |
| --- | --- | --- | --- |
| A1 | Phase 1 needs email (verification, reset, invites) but email was a later phase | PM, Architect, Auditor | Basic sign-up email moves into phase 1, on a free service |
| A2 | Sign-in approach and customer data separation are undecided; analytics and monitoring services not named | Architect, Auditor | Decision 0008: Supabase Auth for identity; our own organisation, role and invite tables; row-level security on every table with automated cross-customer tests; free-tier email, analytics (e.g. PostHog) and error monitoring (e.g. Sentry) |
| A3 | Product repos don't receive SaaSFactory's agents, skills or settings | Architect, Tech Lead | Package SaaSFactory as a private Claude Code plugin; each product repo enables it at a pinned version; agent paths point to SaaSFactory |
| A4 | Merge blocking needs a paid GitHub plan on private repos; all agents share one GitHub identity, so "different agent approves" can't be enforced | DevOps, Auditor | CEO spend decision (GitHub Pro) and a separate reviewer bot identity whose approval is required |
| A5 | Vercel's free plan is non-commercial; Supabase free projects pause when idle | Architect, DevOps | Free tiers allowed until gate 4; gate 3 pack states the monthly cost of paid plans at launch |
| A6 | CEO must set up accounts (GitHub, Vercel, Supabase, Google and Microsoft sign-in) and nobody guides him | Auditor | DevOps gives a click-by-click setup checklist (under 30 minutes) before gate 3 |
| A7 | Checks are "to be built" with no owner or test | DevOps, Tech Lead | "Factory readiness" list owned by DevOps, verified by the Auditor, required before any story; includes proving a deliberately bad pull request is blocked |

## B. Security and privacy

| # | Finding | Proposed amendment |
| --- | --- | --- |
| B1 | Secret-file deny rules only block the Read tool; shell commands can still print them | Add shell deny rules and a pre-tool hook blocking commands touching `.env*`, `*.pem`, `*.key`; protect `CLAUDE.md` and `.claude/` from agent edits |
| B2 | Superpowers isn't pinned to the reviewed version | Pin to commit 22f0b46; no plugin or package installed or upgraded without a Security report |
| B3 | No sign-in security standard before an all-sign-in pilot | Security approves a sign-in threat model and OWASP ASVS L2 checklist before any sign-in story |
| B4 | UK GDPR groundwork only appears at launch | Gate 3 pack adds personal data inventory, lawful basis, processors and regions, retention, breach owner; account deletion and export raised as a CEO question |
| B5 | Risk acceptance rules inconsistent | Critical/high: CEO only, written, 90-day expiry; medium: Tech Lead and Security, logged; no critical accepted on sign-in or data separation |
| B6 | Recite Me data could mix with SaaSFactory; CEO is also Recite Me's CRO | Build-crew work runs in the client's own repo and accounts; no client data in SaaSFactory; a Recite Me signatory other than the CEO approves data access |
| B7 | Checkers have shell access, which can write files | Remove shell from Security and Auditor; limit Reviewer's shell to tests, lint and read-only git |

## C. How the team works

| # | Finding | Proposed amendment |
| --- | --- | --- |
| C1 | Nobody runs the build loop; checkers can't write their reports | Chief of Staff runs the loop from `tasks.md`, files checker reports word for word, updates story status |
| C2 | Superpowers' plan and multi-agent workflows clash with ours and allow local merges | Our tasks and stories replace its plans; only the main session runs its multi-agent workflows; merges only by pull request |
| C3 | Story logs split across parallel branches | Story files edited only on the main branch, by the Chief of Staff |
| C4 | Stage 1 and 2 work has nowhere to log; templates missing for brief, opportunity, retro, gate pack | Add `work/<id>/log.md` and the four templates; create `audits/` and `work/P-001/` |
| C5 | QA's timing unclear; Builder and QA tests overlap | QA writes acceptance tests from the spec in parallel with the Builder; Builder owns unit and integration tests; Reviewer checks QA's tests |
| C6 | No spec check before CEO sign-off; no change process after it; no backlog | QA (testability) and Tech Lead (feasibility) check the spec before gate 3; add `brain/backlog.md` and a spec change log |
| C7 | Quick lane has no Definition of Done, ID or regression test | Quick-lane Done list, IDs `Q-NNN`, every bug fix has a test that failed first |
| C8 | Test strategy, coverage, performance, browser and manual accessibility checks missing | Add `test-strategy.md`; sign-in mocked in automated tests plus a manual smoke test; manual keyboard and screen reader checks in QA's report |

## D. The CEO's view

| # | Finding | Proposed amendment |
| --- | --- | --- |
| D1 | Kill criteria are set by agents, not approved by the CEO | Gate 1 pack proposes kill criteria for CEO approval; logged |
| D2 | Gate packs miss the CRO lens | Every gate shows cost and time to the next gate; gate 2 adds who signs, sales cycle, acquisition cost and payback |
| D3 | The 25 and 90-minute time checks assume a clock | Check the time at session start and on each message; fallback: 10 exchanges on one idea, 30 per session |
| D4 | Research has no time limit; evidence strength undefined | Stage 2 timeboxed (new venture 2 sessions, others 1); strong/mixed/weak defined |
| D5 | The pilot can never pass gate 5 (no revenue for a platform) | Platform route: "live" means one product uses it in production; gate 5 becomes a reuse check |
| D6 | Too much process for a one-person pilot | Platform stage 2 is a one-page reuse case; Security reviews only plans touching accounts, payments or data; Auditor runs before gates 4 and 5 |
