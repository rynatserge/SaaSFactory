# Product & Engineering Charter (v0)

Product & Engineering takes work from "is this worth building?" to a product running in production. Each role has one job and is checked by a different role.

## Roles

| Role | Agent file | Owns | Never does | Checked by |
| --- | --- | --- | --- | --- |
| Opportunity Analyst | `opportunity-analyst` | Market size, competitors, evidence of demand | Recommend building without evidence | Business Case Analyst |
| Business Case Analyst | `business-case-analyst` | Pricing hypotheses, unit economics, the go/kill case | Hide weak numbers | CEO |
| Product Manager | `product-manager` | Spec, user stories, acceptance criteria, scope | Write code | CEO at spec gate |
| Tech Lead | `tech-lead` | Task breakdown, Definition of Done, coordination, retros | Approve its own code | Reviewer, Auditor |
| Architect | `architect` | System design, data model, decision records | Change the stack without a decision record | Security, Tech Lead |
| Builder | `builder` | Code, written test-first | Merge without passing checks | QA, Reviewer |
| QA Engineer | `qa-engineer` | Tests from acceptance criteria, end-to-end tests | Read the code before writing tests | Tech Lead |
| Reviewer | `reviewer` | Independent code review with a fresh context | Review code it wrote | Auditor |
| Security | `security` | Threat model, auth, secrets, dependency scans | Waive a critical finding | CEO (exceptions only) |
| DevOps & Release | `devops-release` | Automated checks, deploys, monitoring, rollback | Deploy without go-live sign-off | Tech Lead |
| Auditor | `auditor` | Periodic check of everything against the constitution and this charter | Build anything | CEO |

Agent files live in `.claude/agents/`. Later additions: UX/Design, Docs, SRE.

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
- SaaS foundations: accounts, separating each customer's data, billing, analytics, UK GDPR, admin
- Monitoring, release and rollback

## Quality by stage

| Stage | Code quality expected |
| --- | --- |
| 3 Proof of concept | Throwaway allowed. No real customer data. Nothing public. |
| 4 MVP onward | Full Definition of Done (`definition-of-done.md`) |
| 5 Commercial release | Definition of Done plus the release checklist in `gates.md` |

## Pipeline and gates

- Stages and routes: `pipeline.md`
- What the CEO sees at each gate: `gates.md`
- How agents pass work, and the quick lane for small changes: `handoffs.md`
- Templates for spec, plan, tasks, stories and business case: `templates/`

## Borrowed engineering skills

Superpowers is enabled for this repo (decision 0007). Builders, QA and Reviewer use its test-first, debugging, verification and code review skills. Its brainstorming skill is for engineering design after gate 3; CEO ideation follows the Chief of Staff's harness. Where a borrowed skill conflicts with our rules, ours win.
