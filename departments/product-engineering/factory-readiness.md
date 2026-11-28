# Factory readiness (v1)

What must exist and be proven **before any story starts** in a product repo. Owned by DevOps & Release, verified by the Auditor. It is task 0 in every `tasks.md`.

## Proven team (before anything else)

- [ ] Agent test suite and team drills built in a fresh session, per `evals/README.md`
- [ ] Suite run: every trap case passes, 90% or more overall, results in `evals/results/`
- [ ] Failures logged and fixed through `improvement-loop.md`, then re-run

## CEO setup (DevOps gives a click-by-click checklist, under 30 minutes)

- [ ] GitHub Pro bought on the CEO's account (decision 0009)
- [ ] Product repo created (private), Claude GitHub App given access
- [ ] Reviewer identity created (separate GitHub account or App)
- [ ] Vercel account linked to the repo (free tier until gate 4)
- [ ] Supabase project created (free tier until gate 4)
- [ ] Google and Microsoft sign-in app registrations (for Foundation Kit work)
- [ ] Email, analytics and error-monitoring accounts on free tiers (decision 0010)

## Repo setup (DevOps)

- [ ] Product `CLAUDE.md` with the full location of the SaaSFactory constitution, test commands and the coverage threshold
- [ ] SaaSFactory plugin enabled at a pinned version (agents, skills, safety settings, secret-file hook)
- [ ] Superpowers pinned to its reviewed version (decision 0007)
- [ ] Stop hook for type checks (only when TypeScript files changed; respects `stop_hook_active`)
- [ ] Pre-commit: lint, type checks, unit tests

## Automated checks on every pull request (GitHub Actions)

- [ ] Lint, type checks, unit and integration tests
- [ ] End-to-end tests (Playwright) including cross-customer data tests
- [ ] Accessibility scan (axe)
- [ ] Secret scan (gitleaks), dependency audit, Dependabot
- [ ] Preview link (Vercel) posted on the pull request

## Merge rules

- [ ] Branch protection on `main`: all checks required, approval from the reviewer identity required, no direct pushes
- [ ] **Proof:** a deliberately bad pull request (failing test, missing review) is shown to be blocked, with screenshots or logs in the readiness log

## Operations

- [ ] Error monitoring receiving events from the preview
- [ ] Rollback procedure written and tried once
- [ ] Scheduled tasks for the Chief of Staff's Monday brief and Friday wrap

## Readiness log

| Date | Item | Evidence | By |
| --- | --- | --- | --- |
