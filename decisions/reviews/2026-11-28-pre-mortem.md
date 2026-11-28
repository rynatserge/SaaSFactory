# Pre-mortem (2026-11-28)

**Question:** it's six months on and SaaSFactory has stalled or hurt the CEO. Why?

**Why we ran it:** two real misses (handover notes; concurrent sessions) were found only because the CEO asked. Both were the same class: rules that work in one setup chat but fail in real operation over time. Four fresh reviewers, none of whom built the system, looked for the rest of that class. 31 misses; merged below. Status: **approved and applied** (decision 0016; legal items replaced by 0015).

## The pattern behind all of them

The system was designed for one conversation with the CEO present. Real operation means: **many sessions, many repos, months of time, the CEO often absent, things going wrong, and real money and law.** Every miss below is one of those.

## 1. Needs the CEO (real-world actions or decision rights)

| # | Miss | Proposed fix |
| --- | --- | --- |
| L1 | **Recite Me conflict of interest and IP.** As Recite Me's CRO, his employment contract may give Recite Me rights over tools he builds, especially in accessibility, which our strategy promotes. | A solicitor reviews his contract (IP, non-compete, outside work) before any accessibility venture or Recite Me build-crew work. The interest is declared to Recite Me in writing. Gate 1 adds a conflict check. |
| L2 | **No company.** Accounts, repos and future revenue sit with him personally: personal liability, unclear ownership. | Before gate 4: a UK limited company, company-owned GitHub organisation and accounts, accountant and solicitor confirm. |
| L3 | **No agreement for build-crew work.** He would effectively sign on both sides. | A written statement of work, signed by a Recite Me signatory other than him (IP, fee, support, liability, data processing). |
| L4 | **Legal pages and data controller.** Agents would draft terms and privacy notices; no ICO fee; no supplier data agreements. | Gate 3 names the controller (the company), ICO fee paid, supplier agreements listed, solicitor-reviewed terms and privacy notice. |
| D1 | **The pilot can never finish.** Platform "live" means a product uses it, but that product can't start while P-001 holds the only build slot. | P-001 frees its slot at gate 4, or the first product builds alongside it as one combined item. |
| D2 | **Unattended work stops at every push.** Pushing to GitHub needs his approval, but sessions and scheduled briefs must push to work. | Allow ordinary pushes; block force-pushes and history rewrites; protect `main` once GitHub Pro is in place. |
| D3 | **Decisions pile up while he's away.** | Easy-to-undo asks state a default that applies after 7 days unless he objects; irreversible ones wait and their work is paused. At most 3 asks per brief. |
| D4 | **Claude usage isn't tracked.** Reviews, test suites and parallel builders can use up his plan, and the £0 rule never fires. | State expected usage before any run of 4+ agents; a plan upgrade or extra usage is a spend decision; usage line in the Friday wrap. |
| D5 | **Superpowers isn't pinned in SaaSFactory itself.** It can update itself unreviewed. | Pin it now (changes protected settings). |

## 2. Team fixes (no CEO decision needed beyond approving the package)

**Continuity and scale**
- Checkpoint against chat compaction: file each agent's output as soon as it returns; interim handover every story or ~40 exchanges.
- Product and client sessions keep SaaSFactory checked out and register and hand over there; lead status reads each product's tasks.
- Version drift: each product's `CLAUDE.md` names the factory version; factory releases are tagged with a changelog; security fixes reach every product within 7 days; upgrades are quick-lane stories with an eval run.
- Growing files: improvement log moves to its own file; monthly archive; sessions read the latest lead note and the latest note for their item.
- Risk acceptances get Status and Expires columns; Monday brief flags expiry within 14 days.
- Brain files get "Last reviewed"; flagged after 30 days.

**Surfaces and the CEO**
- A third session kind, **report** (scheduled briefs): read-only, no registration, delivered as a push notification.
- Session self-test at start: the secret block works, Superpowers is present, timezone noted; otherwise work read-only.
- Gate packs readable on a phone; every CEO task tagged Phone or Laptop; laptop tasks batched.
- Time limits apply across sessions: running totals per idea in the pipeline; stage 2 limited to 2 sessions **and** 14 days.
- One-off exceptions logged with scope and expiry; earlier decisions quoted before asking again.
- Access register (names and expiry dates, never values).
- Only the CEO, identified by his GitHub account, decides; anyone else is treated as a maker.

**Failure and change**
- Incident and breach runbook the CEO can follow without Claude: severity levels, alerts to his phone, rollback, key rotation, customer message, ICO 72-hour clock. Tried once before launch; breach drill in evals.
- Block destructive commands (force-push, hard reset, recursive delete, shell edits to the constitution or `.claude/`); weekly repo mirror; database backup plan priced before gate 4.
- Re-run the test suite on a new model, Claude Code version or plugin version; log versions in results.
- Running-costs file: each free tier, its limit, current use; alert at 80%.
- DevOps owns the hooks; hook tests in evals; broken-check route: quick-lane fix, or a CEO-approved bypass of 48 hours at most.

**Growth and legal hygiene**
- Licence check on dependencies (allow MIT, BSD, Apache, ISC; flag GPL, AGPL, unknown); third-party notices for adapted templates.
- Department charter template; new departments update brain ownership; CEO approves.
- Support mailbox and named responder before launch; daily triage as a scheduled task.
- VAT note in pricing: accountant confirms UK VAT, EU One Stop Shop and Stripe Tax before the first paid plan.

## 3. The meta-fix

These were found because the CEO asked. To make the system find them itself: **run a pre-mortem at every factory version and quarterly**, by fresh reviewers, with results feeding the improvement loop.
