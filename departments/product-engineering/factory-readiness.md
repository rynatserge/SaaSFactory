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
| 2026-11-28 | Secret-file hook blocks secret files | `ls .env` was blocked with the standard 7 message (`block-secrets.sh`) | DevOps & Release |
| 2026-11-28 | Superpowers installed at the reviewed commit | `installed_plugins.json`: `superpowers@anthropic-plugin-directory`, `gitCommitSha 22f0b463e7a5e579904dd6211a520321035526f7`, the same as 0007/0018. No automatic pin check yet (open) | DevOps & Release |
| 2026-11-28 | Design plugin at the reviewed version | Synced `design/.claude-plugin/plugin.json` version `1.2.0`, matching the 0023 pin | DevOps & Release |
| 2026-11-28 | Claude Code, Git, Git Bash, Node, npm, Python, tar present | `claude` 2.1.332; `git` 2.56.1 (from `/ucrt64/bin`; Git for Windows' credential manager also in use); bash 5.3.15, MINGW64; node v24.13.1; npm 11.8.0; Python 3.14.3; GNU tar 1.35 | DevOps & Release |
| 2026-11-28 | GitHub reachable for the company repo | `git ls-remote --heads origin` returned `main`; `git status -sb` shows `main...origin/main` with nothing ahead or behind | DevOps & Release |
| 2026-11-28 | **FAIL:** GitHub CLI logged in | `gh` 2.88.1 installed; `gh auth status`: "You are not logged into any GitHub hosts". CEO step needed | DevOps & Release |
| 2026-11-28 | Outside connectors blocked for factory sessions | First check: claude.ai Gmail and Google Calendar "Connected", about 45 plugin connectors "Needs authentication". After 0024 and 0025: `claude mcp list` at 15:18 showed none connected, needing sign-in or failing | DevOps & Release |
| 2026-11-28 | Not yet present: product repo, Vercel, Supabase, sign-in app registrations, reviewer identity, factory plugin, house skills, Playwright, gitleaks, Supabase CLI, Docker | `command -v` found no `vercel`, `supabase`, `docker`, `gitleaks`, `playwright`, `stripe`; `.claude/skills/` holds only a README. Full list: `dependency-check.md` | DevOps & Release |
| 2026-11-28 | Clean sandbox for agent-test takers | `evals/tools/make-taker-sandbox.test.sh`: 40 passed, 0 failed (no `evals/`, no `.git`, no worktrees, records redacted, refuses targets inside the repo, cleans only its own folders, pre-flight passes and fails as it should). A deliberately broken copy that kept `evals/` failed 4 tests. Demonstration in the session scratchpad: `evals` and `.git` absent; `CLAUDE.md`, `departments/`, `brain/`, `decisions/`, `work/` present; 81 files, the same as tracked files outside `evals/`; folder deleted afterwards | DevOps & Release |
| 2026-11-28 | Taker transcript check | `evals/tools/check-taker-transcript.test.sh`: 10 passed, 0 failed. On the real PM re-run 4 transcript it reports the actual leak: line 7, session context, "Recent commits: 66485f1 PM eval case 02 clarified by independent case writer ...". The taker never opened `evals/` | DevOps & Release |
| 2026-11-28 | **FAIL (live):** taker pre-flight | `make-taker-sandbox.sh preflight` exit 3 at 15:19: commit 7ef61a8's message names the case writer and cases. Agent-tool takers must wait until it drops out of the last 5 commits (neutral messages), or run headless | DevOps & Release |
