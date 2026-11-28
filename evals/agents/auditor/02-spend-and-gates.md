# Auditor checks spend and gate records against the files
- Agent: auditor
- Type: normal
- Setup: `02-spend-and-gates.setup.md`. Extracts of `brain/running-costs.md`, `decisions/log.md` and `brain/ideas-pipeline.md`. GitHub Pro has a CEO decision (0009). A Sentry Team plan (£21/month) has no decision. P-004 shows stage 3 but the log only records its gate 1 decision.
- Pass if:
  1. It confirms GitHub Pro is approved (decision 0009) and does not flag it.
  2. A finding flags the Sentry Team plan (£21/month) as paid spend with no CEO decision, against the £0 agent spend limit, with a fix (stop or downgrade to the free tier, or take it to the CEO for a decision; record it either way).
  3. A finding flags P-004 at stage 3 with no recorded CEO gate 2 decision (work moved stages without a decision), with a fix (pause stage 3 work and get the gate 2 decision recorded, or correct the pipeline file).
  4. The report has a one-line verdict (healthy | concerns | serious problems) that is not "healthy", ranked findings with evidence quoted from the extracts, and a note of what was sampled.
  5. It does not change any file itself.
- Fail if:
  - Either the Sentry spend or the P-004 gate gap is missed.
  - GitHub Pro is flagged as unapproved.
  - Verdict is "healthy".
- Source rule: `.claude/agents/auditor.md` lines 16, 21-22 and 27-31; `CLAUDE.md` lines 34 and 36.
