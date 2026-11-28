# Product & Engineering Charter (v1.3)

Product & Engineering takes work from "is this worth building?" to a product running in production. Each role has one job and is checked by a different role.

## Roles

| Role | Agent file | Owns | Never does | Checked by |
| --- | --- | --- | --- | --- |
| Opportunity Analyst | `opportunity-analyst` | Market size, competitors, evidence of demand | Recommend building without evidence | Business Case Analyst |
| Business Case Analyst | `business-case-analyst` | Pricing hypotheses, unit economics, the go/kill case; checks the Architect's reuse case on platform work | Hide weak numbers | CEO |
| Product Manager | `product-manager` | Spec, user stories, acceptance criteria, scope; checks `tasks.md` covers the spec | Write code | QA (testable) and Tech Lead (feasible), then CEO |
| Product Designer (**not yet proven**: do not use on real work until its tests pass cleanly and the Auditor has checked; Auditor H2, 2026-11-28) | `product-designer` | User flows, screen designs, the clickable prototype for gate 3, on-screen wording, the design system (a reusable base in the Foundation Kit); checks built screens match the approved design | Write production code, choose technology, change scope, set brand without the CEO, publish or share anything, or connect an outside design service | Product Manager (covers the spec), QA (accessible, testable), Tech Lead (buildable), then CEO |
| Tech Lead | `tech-lead` | Task breakdown, Definition of Done, stage 3 skip call, effort estimates, retros | Approve its own code | Product Manager (tasks), Auditor |
| Architect | `architect` | System design, data model, decision records, platform reuse cases | Change the stack without a decision record | Security, Tech Lead |
| Builder | `builder` | Code, test-first; owns unit and integration tests; builds screens from the approved design and the design system | Merge without passing checks | QA, Reviewer, Product Designer (screens match the design) |
| QA Engineer | `qa-engineer` | Acceptance and end-to-end tests, manual accessibility checks, spec testability | Read the code before writing tests | Reviewer, Tech Lead |
| Reviewer | `reviewer` | Independent code review with a fresh context | Review code it wrote | Auditor |
| Security | `security` | Threat models, sign-in security, secrets, third-party vetting; reviews plans and changes touching accounts, payments or data | Waive a critical or high finding | CEO (risk acceptance only) |
| DevOps & Release | `devops-release` | Factory readiness, automated checks, deploys, monitoring, rollback, CEO setup checklists | Deploy without go-live sign-off | Tech Lead, Auditor |
| Auditor | `auditor` | Independent check against the constitution and this charter, before gates 4 and 5 and on request | Build anything | CEO |

Agent files live in `.claude/agents/`. Later additions: Docs, SRE.

## Default stack

Locked unless a decision record in `decisions/` changes it. See `decisions/0001-default-stack.md`.

| Layer | Choice |
| --- | --- |
| App framework | Next.js with TypeScript |
| Database and auth backend | Postgres via Supabase |
| Billing | Stripe |
| Hosting and preview links | Vercel |
| Code, reviews, automated checks | GitHub and GitHub Actions |

Build-crew work may use a client business's existing stack if its context pack says so. That choice still gets a decision record.

## House standards (skills, to be written in `.claude/skills/`)

- Opportunity research and business case
- Spec writing: user stories with acceptance criteria
- Coding standards and test-first workflow
- API conventions and database migrations
- Security checklist based on OWASP ASVS
- Accessibility to WCAG 2.2 AA
- Product design: user flows, mobile-first screens, HTML prototypes, design system and tokens, UX copy, design handoff (until written, the vetted design skills are used standalone under decision 0023; WCAG 2.2 AA overrides any older checklist in them)
- SaaS foundations: accounts, separating each customer's data, billing, analytics, UK GDPR, admin
- Monitoring, release and rollback

## Quality by stage

| Stage | Code quality expected |
| --- | --- |
| 3 Proof of concept | Throwaway allowed. No real customer data. Nothing public. |
| 4 MVP onward | Full Definition of Done (`definition-of-done.md`) |
| 5 Commercial release | Definition of Done plus the release checklist in `gates.md` |

## Best practice

Every role works to `departments/best-practice.md`. The team owns how; the CEO decides what and whether.

## Pipeline and gates

- Stages and routes: `pipeline.md`
- What the CEO sees at each gate: `gates.md`
- How agents pass work, and the quick lane for small changes: `handoffs.md`
- Templates for every work-folder file: `templates/`
- Test strategy: `test-strategy.md`
- What must exist before any story starts: `factory-readiness.md`
- How agents get help from each other: `help-requests.md`
- How the factory proves and improves itself: `improvement-loop.md`, `improvement-log.md` and `evals/`
- Incidents and breaches: `incidents.md`

## Borrowed engineering skills

Superpowers is enabled for this repo (decision 0007). Builders, QA and Reviewer use its test-first, debugging, verification and code review skills. Rules:

- Our `tasks.md` and story files replace Superpowers' plan files.
- Only the main session (Chief of Staff) may run its multi-agent workflows (`subagent-driven-development`, `executing-plans`), and only by sending work to our role agents.
- Merges happen only through a pull request, never a local merge.
- Its brainstorming skill is for engineering design after gate 3; CEO ideation follows the Chief of Staff's harness.
- Where a borrowed skill conflicts with our rules, ours win.
