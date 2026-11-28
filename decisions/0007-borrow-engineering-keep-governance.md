# 0007: Borrow the engineering, keep the governance

- **Date:** 2026-11-28
- **Status:** accepted
- **Decided by:** CEO

## Context

Other builders have already published proven agent workflows for writing software. Nobody has published our commercial pipeline, CEO gates, Chief of Staff or department structure. See `brain/research/2026-11-frameworks-review.md`.

## Options considered

| Option | For | Against |
| --- | --- | --- |
| A: Borrow proven open-source engineering parts | Faster, battle-tested, free | Must vet third-party code; must adapt to our structure |
| B: Write everything ourselves | Full control | Slow; we would likely rebuild worse versions of existing work |

## Decision

Option A.

- **Install:** Superpowers (MIT, official Claude plugin marketplace) as the engineering skills base. Enabled for the repo in `.claude/settings.json`, telemetry off.
- **Adapt:** GitHub Spec Kit's spec, plan and task templates; BMAD's story-file handoffs and quick lane; wshobson/agents as reference prompts.
- **Keep our own:** constitution, pipeline, gates, Chief of Staff, CEO harness, departments.

## Security review of Superpowers (v7.0.2, commit 22f0b46)

- Its one hook runs at session start and only adds the `using-superpowers` instructions to the session. No network calls.
- The optional brainstorming visual companion runs a local web server with a token, and loads a logo from the author's site (a usage ping showing the version only). Turned off with `SUPERPOWERS_DISABLE_TELEMETRY`.
- Other scripts are local helpers for plans, worktrees and tests.
- Verdict: safe to enable. Re-review on major version changes.

## Rules for using it

- Superpowers' brainstorming skill is for engineering design after gate 3. CEO ideation follows the Chief of Staff's harness instead.
- Where a Superpowers skill conflicts with the constitution or a charter, ours wins.

## Plain-English summary for the CEO

We use the best free engineering playbooks already out there, checked for safety, and keep the business rules ours. It saves weeks and keeps quality high.
