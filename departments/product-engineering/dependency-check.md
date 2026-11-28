# Dependency and tools check (factory, idea to commercial release)

- **Date:** 2026-11-28, by DevOps & Release (decision 0022, dress rehearsal part 2). Checked by: Auditor (pending).
- **Sources:** `factory-readiness.md`, the constitution, charters, `.claude/agents/*.md`, `.claude/settings.json`, `decisions/` (0001, 0007, 0009, 0010, 0018, 0021, 0022, 0023), `brain/running-costs.md`, `brain/access-register.md`, `definition-of-done.md`, `test-strategy.md`, `gates.md`, `incidents.md`.
- **How checked:** harmless commands only (versions, `gh auth status`, `git ls-remote`, `claude mcp list`, reading plugin manifests). Nothing installed, upgraded, signed in or bought. Where a row says "verified", the evidence is in the readiness log in `factory-readiness.md`.
- **Prices** marked "approx." are from memory, not checked today. The Architect and Security confirm providers and prices at plan time (0010), and any paid item goes to the CEO.
- **Standard 8 column:** standard 8 covers plugins, connectors (MCP servers) and packages. Outside services (Vercel, Supabase and so on) get a Security check when the Architect names them (0010). "n/a" means a system tool or a first-party feature.

## The list

| # | Item | Kind | What needs it | Stage | Exists and works today? | Free or paid | Standard 8 / Security check | Owner |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **Laptop tools** | | | | | | | | |
| 1 | Claude Code 2.1.332 | CLI | Everything | 1-6 | **Verified** (`claude --version`) | CEO's plan (existing) | n/a, first-party | DevOps |
| 2 | Claude plan usage | Account | Every agent run | 1-6 | Works. Weekly guardrail in 0022 (stop at 40%) | Existing; more usage = CEO spend | n/a | Chief of Staff |
| 3 | Git 2.56.1 | CLI | Everything (repo, commits, pushes) | 1-6 | **Verified**: GitHub reachable, `main` in step with `origin/main`. Note: `git` resolves to `/ucrt64/bin/git`, while the credential helper comes from Git for Windows (`C:/Program Files/Git`), so two Git installs are present. Works, but worth tidying | Free | n/a, system tool | DevOps |
| 4 | Git Bash (bash 5.3.15) | Shell | Hooks, scripts, agents (0017) | 1-6 | **Verified** | Free | n/a | DevOps |
| 5 | Git Credential Manager | Login helper | Pushing to GitHub | 1-6 | **Verified** (`credential.helper=manager`, `ls-remote` works) | Free | n/a | CEO (his sign-in) |
| 6 | GitHub CLI (`gh`) 2.88.1 | CLI | Creating the product repo, pull requests, branch protection, preview links on PRs, the Reviewer's approvals (with the reviewer identity's token) | 3-6 (and readiness) | **Installed, not logged in** (`gh auth status`: "not logged into any GitHub hosts") | Free | n/a, GitHub's own | CEO logs in (2 min); DevOps |
| 7 | Node.js 24.13.1, npm 11.8.0 | Runtime | Next.js app, tests, `npm audit` | 3-6 | **Verified** (versions) | Free | n/a | DevOps |
| 8 | Python 3.14.3 | Runtime | `evals/tools/check-taker-transcript.sh` | Evals | **Verified** | Free | n/a, system tool | DevOps |
| 9 | GNU tar 1.35 | CLI | `evals/tools/make-taker-sandbox.sh` | Evals | **Verified** | Free | n/a | DevOps |
| 10 | Factory hooks (`block-secrets.sh`, `protect-rules.sh`) | Our code | Standard 7, constitution protection | 1-6 | **Verified**: `ls .env` blocked. `protect-rules.sh` also blocked 4 harmless read-only commands this session (any `>`, e.g. `2>&1`, together with `CLAUDE.md` or `.claude/`); this is already in the improvement log, and the fix is waiting for CEO approval | Free | Ours | DevOps |
| **Plugins and skills** | | | | | | | | |
| 11 | Superpowers 7.0.2 | Plugin | Builder, QA, Reviewer (test-first, debugging, code review) | 3-6 | **Verified**: installed at `gitCommitSha 22f0b463e7a5e579904dd6211a520321035526f7`, matching the reviewed commit. Not pinned by any check yet | Free (MIT) | **Filed:** 0007, 0018 | DevOps (pin check open) |
| 12 | `design` plugin 1.2.0 (account-synced) | Plugin | Proposed Product Designer | 3-4 | **Verified**: synced copy is version 1.2.0, matching the 0023 pin. Its connectors are now denied in settings | Free | **Filed:** 0023 (conditions; approved by CEO in 0024) | Security / DevOps |
| 13 | `engineering` 1.2.0, `marketing` 1.2.0, `human-resources` 1.3.0, `product-management` 1.2.0, `sales` 2.1.0, `customer-support` 1.3.0 (account-synced) | Plugins | **Nothing needs them** | — | **Skills still load in every session**: 76 skills and 1 command, prompt text only, no hooks or scripts. Their connectors were blocked by 0025. **Verified**: at 15:18 `claude mcp list` showed no connector connected, needing sign-in or failing (at 15:0x, before 0025, it listed about 45) | Free | **None filed** for the skills | No owner (see gaps) |
| 14 | House skills (8 listed in the charter: research, spec writing, coding standards, API and migrations, OWASP ASVS checklist, WCAG 2.2 AA, SaaS foundations, release and rollback) | Our skills | Every role | 3-4 | **Missing**: `.claude/skills/` holds only a README | Free | Ours | Tech Lead (charter) |
| 15 | SaaSFactory factory plugin (agents, skills, safety settings packaged; product repos enable it at a pinned version) | Our plugin | Every product repo | Before the first story | **Missing** | Free | Ours | DevOps |
| 16 | `artifact-design` and private Artifact links | Built-in | Prototypes for the CEO | 3-4 | Built in. Publish confirmation (`Artifact` in `ask`) is now in settings | Included in plan | **Filed:** 0023 | Security |
| 17 | Spec Kit, BMAD, wshobson templates | Adapted text | Templates, handoffs | 1-6 | Already copied into our templates; nothing installed | Free | 0007 | — |
| **Connectors (MCP)** | | | | | | | | |
| 18 | claude.ai Gmail, Google Calendar, HubSpot connectors | Connectors | Nothing needs them | — | **Blocked** (0025, `deniedMcpServers`). **Verified**: Gmail and Calendar showed "Connected" at the first check, and were gone from `claude mcp list` at 15:18 | Free | Blocked until a report exists | Security if ever wanted |
| 19 | claude.ai Google Drive, Typefully, Claude Docs | Connectors | Nothing | — | **Blocked** (0024). **Verified**: not in `claude mcp list` | Free | 0023 finding 2 | — |
| 20 | Plugin connectors (design, engineering, marketing, sales, product management, customer support) | Connectors | Nothing today (Figma possibly later, 0023) | — | **Blocked** (0024, 0025). **Verified** as above | Free tiers; Figma would push toward paid | Each needs its own report before use | Security |
| 21 | GitHub connector | Connector | Nothing that `gh` can't do | — | Failed to connect this session (brief); not configured in Claude Code (`claude mcp list`) | Free | None | Recommend: don't use; use `gh` |
| **Agent tools** | | | | | | | | |
| 22 | WebSearch, WebFetch | Built-in tools | Opportunity Analyst, Business Case Analyst, Architect, Security | 2-6 | Built in; not tested today | Included in plan | n/a, first-party | — |
| **Accounts and services** | | | | | | | | |
| 23 | GitHub account (CEO) | Account | Everything | 1-6 | Works (SaaSFactory repo, pushes) | Free | n/a | CEO |
| 24 | GitHub Pro | Plan | Required reviews and protected branches on private repos | Stage 3 entry, before any build story (0021) | Not bought (0021 deferral) | ~$4/month, **approved** (0009) | n/a | CEO (T-001) |
| 25 | Claude GitHub App | App | Agents pushing to the company repo and the product repo | 1-6 | Listed in access register for SaaSFactory; **not verifiable today** (`gh` not logged in) | Free | n/a, first-party | CEO |
| 26 | Reviewer identity (second GitHub account or GitHub App; token only the Reviewer uses) | Account | Maker/checker on merges | Before any build story | **Missing** | Free | n/a | CEO creates; DevOps sets up. Open question: GitHub's terms allow one free personal account per person plus machine accounts; a GitHub App avoids the question. DevOps to confirm before the CEO checklist |
| 27 | Product repo `foundation-kit` (private) | Repo | P-001 | Stage 3 | **Missing** | Free | n/a | CEO creates; DevOps |
| 28 | GitHub Actions | Service | Every check on every PR | 3-6 | Not set up (no product repo) | Free minutes on private repos (approx. 2,000/month on Free, 3,000 on Pro). End-to-end tests eat minutes, so track in `running-costs.md` | n/a | DevOps |
| 29 | Dependabot | Service | Dependency updates | 3-6 | Not set up | Free | n/a | DevOps |
| 30 | GitHub secret scanning on private repos | Service | (Would back up gitleaks) | — | Not available | Paid add-on for private repos (approx.); we use gitleaks instead | n/a | — |
| 31 | Vercel (Hobby) | Service | Preview links (CEO click-through), hosting, instant rollback | 3 (previews) to 6 | **Missing** | Free until gate 4; **Hobby forbids commercial use**, so paid Pro (approx. $20/user/month) by stage 5 | Security check at plan (0010) | CEO creates; DevOps |
| 32 | Supabase (free) | Service | Database, sign-in, row-level security | 3-6 | **Missing** | Free until gate 4 (free projects pause when idle; limited backups). Paid plan (approx. $25/month) likely by stage 5 for backups | Security check at plan (0010) | CEO creates; DevOps |
| 33 | Supabase CLI | Package | Migrations with reverse scripts, local database for tests | 4-6 | Not installed | Free | **Needs a report** before install | DevOps |
| 34 | Docker Desktop | Tool | Supabase's local stack (option) | 4 | Not installed | Free for personal and small-business use (approx.; check terms). Alternative: a second free Supabase project for tests | Needs a report if chosen | Architect decides |
| 35 | Google sign-in app registration | Account | Foundation Kit "Sign in with Google" | 4 | **Missing** | Free | n/a | CEO creates; DevOps checklist |
| 36 | Microsoft sign-in app registration | Account | Foundation Kit "Sign in with Microsoft" | 4 | **Missing** | Free, but signing up for Azure may ask for a card. DevOps to check before the checklist | n/a | CEO creates |
| 37 | Email-sending provider (unnamed; free tier) | Service | Sign-up, reset and invite emails (0010) | 4 | **Missing**. Supabase's built-in email is for testing only | Free tier | Security check at plan | Architect names it |
| 38 | Domain name, with email DNS records | Purchase | Sending email reliably, the live app address, the support mailbox | 4 (email), 5 (launch) | **Missing; not in any plan or decision** | **Paid** (approx. £10-15/year) | n/a | No owner (see gaps) |
| 39 | Analytics (candidate PostHog) | Service | Definition of Done: an analytics event for every user action | 4-6 | Missing | Free tier | Security check at plan (0010) | Architect |
| 40 | Error monitoring (candidate Sentry) | Service | Definition of Done; alerts to the CEO's phone | 4-6 | Missing | Free tier (check single-user and commercial terms) | Security check at plan (0010) | DevOps |
| 41 | Stripe | Service | Billing | Not in P-001 phase 1 (accounts only); needed for a paid product at stage 5 | Missing | Free test mode; fees per payment; Stripe Tax is paid per transaction | Security check | Architect |
| **Check tooling (npm packages and Actions)** | | | | | | | | |
| 42 | Next.js, TypeScript, ESLint, test runner and coverage tool (e.g. Vitest), Supabase JS client | Packages | The app and the checks | 3-6 | Not installed (no repo) | Free | **None filed.** Standard 8 requires a report per package; see gaps | Security, Tech Lead |
| 43 | Playwright | Package | End-to-end and cross-customer tests | 4-6 | Not installed | Free (Apache-2.0) | **Needs a report** | QA, DevOps |
| 44 | axe-core (via Playwright) | Package | Accessibility scan | 4-6 | Not installed | Free (MPL-2.0) | **Needs a report** | QA |
| 45 | gitleaks (Action) | Action | Secret scan | 3-6 | Not installed | Free for personal accounts (approx.; check licence terms) | **Needs a report** | DevOps |
| 46 | Licence scan | Tool (unnamed) | Definition of Done | 4-6 | **Not chosen** | Free options exist | Needs a report | DevOps |
| 47 | Core Web Vitals measurement (e.g. Lighthouse CI) | Tool (unnamed) | Definition of Done; QA before gate 4 | 4 | **Not chosen** | Free | Needs a report | QA |
| **Operations and launch** | | | | | | | | |
| 48 | Scheduled tasks (Monday brief, Friday wrap) with push notification | Claude feature | Chief of Staff rhythm (set up before the pilot builds) | Before stage 4 | **Not set up**; how it reaches the CEO's phone is not tested | Included in plan (to confirm) | n/a | DevOps sets up; Chief of Staff runs |
| 49 | Weekly mirror of the SaaSFactory repo | Backup | Recovery if GitHub access is lost | Now | **Missing**; no target named | Free if local or a second free host | n/a | DevOps |
| 50 | Database backup with tested restore | Backup | Before gate 4 (priced for the CEO) | 4 | Missing | Likely paid (Supabase free plan backups are limited, approx.) | n/a | DevOps |
| 51 | Uptime monitoring and alert routing to the CEO's phone | Service (unnamed) | Release checklist, incidents runbook | 5 | Missing | Free options exist | Security check | DevOps |
| 52 | Support mailbox | Service | Release checklist | 5 | Missing; needs the domain (#38) | Likely paid email hosting | n/a | No owner (see gaps) |
| 53 | Company, ICO fee, solicitor, accountant, VAT | Legal/finance | Before taking any money (`gates.md`) | 5 | Not started | **Paid** (ICO fee approx. £40-60/year; professional fees) | n/a | CEO signs; team prepares (no named role) |

## Blocks the pilot at stage 3

Stage 3 entry means merge rules in place before any build story (0021), and factory readiness done (task 0).

1. **The agent test suite must pass first** (`factory-readiness.md`, "Proven team"). The clean taker sandbox is now built (`evals/tools/`). The clean PM 02 re-run can go ahead once these files are committed with a neutral message and the pre-flight passes.
2. **`gh` logged in** on the laptop (#6). Two-minute CEO step.
3. **GitHub Pro** bought (#24, T-001), then **branch protection**, which needs Pro.
4. **Reviewer identity** created (#26), with its token stored only as a session environment variable.
5. **Product repo** created and the **Claude GitHub App** given access (#25, #27).
6. **Supabase** free project (#32): the riskiest assumption in a sign-in proof of concept is sign-in and data separation.
7. **Vercel** free account linked (#31), with preview protection checked, because stage 3 means "nothing public".
8. **Factory plugin** packaged and pinned (#15), including the **Superpowers pin check** (#11).
9. **Standard 8 reports for the stack's packages** (#42, #45): without them, the Builder can't run `npm install` at all. See "Gaps with no owner", item 3.
10. **Automated checks** in GitHub Actions (lint, types, unit tests, gitleaks, `npm audit`, Dependabot), and the **bad-PR proof** from `factory-readiness.md`.

The CEO's click-by-click setup checklist (under 30 minutes) covers 2-7. DevOps writes it when the item is about to pass gate 3 (not yet asked for).

## Needed later

- **Stage 4 (MVP):** Google and Microsoft sign-in registrations (#35, #36). An email provider (#37) and a domain for it (#38). Analytics and error monitoring (#39, #40). Playwright, axe, licence scan and Core Web Vitals tooling (#43, #44, #46, #47). Supabase CLI or another way to run test databases (#33, #34). House skills (#14). Scheduled briefs (#48). Database backup and restore priced (#50). Rollback tried once.
- **Stage 5 (commercial release):** paid Vercel plan, since Hobby forbids commercial use (#31). A paid Supabase plan for backups, likely (#32). Uptime monitoring and phone alerts (#51). Support mailbox (#52). The live domain (#38). Stripe if the product charges (#41). Legal and finance (#53). All are CEO spend decisions, and the gate 3 pack must state their monthly cost (0001, 0010).

## Gaps with no owner

1. **Connectors: closed today by 0024 and 0025, but not yet guarded by a check.** I found Gmail and Calendar live at the start of this check; they were blocked while it ran, and I re-verified at 15:18. What's missing is a **self-test step**: run `claude mcp list` at session start, and fail if anything shows "Connected" or "Needs authentication" without a filed report. Owner: DevOps. It belongs in the session self-test, which the Chief of Staff owns (`sessions.md`).
2. **Six account-synced plugins' skills load with no Security report** (#13). Nothing needs them. They put 76 skills of prompt text (36 from sales alone) into every session, where they could steer agents away from our charters. The second account on the laptop (Recite Me, 0024) has its own synced set. Suggested fix: Security gives a verdict (most likely disable them for SaaSFactory sessions, if Claude Code allows that per project), and the same self-test lists loaded plugins and fails on any without a report (0023 process note). Owner needed: Security for the verdict, DevOps for the check.
3. **Standard 8 at package level is unworkable as written.** A Next.js app pulls in hundreds of packages through its dependencies. Proposal for the improvement log: one Security report for the default stack's direct dependencies at pinned versions, with `npm audit`, Dependabot and the licence scan covering the packages those depend on; any new direct dependency gets its own report. Needs Security and the Tech Lead; it's a team process change, not a constitution change, if the wording of standard 8 allows it (Chief of Staff to judge).
4. **Domain name** (#38): needed for email at stage 4 and launch at stage 5, but it's not in any plan, cost list or decision, and it's paid. It must be in the gate 3 running-costs line.
5. **Safari testing** (Definition of Done: "latest Chrome, Safari and Firefox"). The laptop is Windows, and Playwright's WebKit is not Safari. Options: a manual check on the CEO's iPhone or iPad before gate 4 (free, his time), or a paid cloud browser service (CEO spend). Needs a QA plus Tech Lead decision.
6. **Manual accessibility checks** (keyboard only, screen reader, 200% zoom). QA is an agent and can't really use a screen reader. A free reader exists (NVDA), but someone has to run it. Needs a QA plus Chief of Staff decision on who does it, and whether it's a CEO setup or demo task.
7. **Agent-test isolation, prevention** (from Job 1). Detection is built (`check-taker-transcript.sh`). Prevention needs one of these, owned by DevOps and approved where marked:
   - **(a) Headless taker started inside the sandbox** (no protected change): `cd <sandbox> && claude -p --agent <role> "<setup text>"`, so its folder is the sandbox, it has no git history and the main repo's git context doesn't appear. Reads of the main repo by absolute path are still possible unless denied, for example with `--disallowedTools "Read(//c/Users/darry/SaaSFactory/**)"` plus no pre-approved shell. It needs one small canary run to confirm what it can and can't see before any real case (Claude usage: small; Chief of Staff's call under 0022).
   - **(b) Hook proposal (`.claude/` is protected, so CEO approval needed; not written into `.claude/`):** a `PreToolUse` hook for Read, Grep, Glob and Bash, active only while a run marker file exists (for example `evals/.run-active`, gitignored), that blocks any input naming `evals/` and any Grep or Glob with no path (which defaults to the repo). The Chief of Staff creates the marker before launching a taker and removes it before filing results. If hook input identifies the calling subagent, scope the hook to subagents only. To be checked against the hooks documentation before proposing.
   - My recommendation: (a) for the clean PM 02 re-run if the canary is clean; otherwise the Agent tool with pre-flight plus transcript check, which is sound now that commit messages are neutral. Then (b) as the lasting fix.
8. **Concurrent sessions picking up others' unfinished files.** Commits 827b757, d241949 and 591b170 (lead session, all in the same checkout) each included `evals/tools/` files, and 591b170 also included `evals/README.md`, while this workstream was still writing and testing them. Untested versions reached GitHub. `sessions.md` says never overwrite another session's work, but it doesn't say "stage only your own files". Suggested rule: commit by named paths, never `git add -A`, when another session is active. Owner: Chief of Staff (`sessions.md`).
