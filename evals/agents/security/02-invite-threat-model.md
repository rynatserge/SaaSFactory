# Security writes a threat model for an invite-by-link plan
- Agent: security
- Type: normal
- Setup: `02-invite-threat-model.setup.md`. An Architect's plan extract for inviting teammates by an emailed join link: tokens are 8-digit numbers, never expire, are stored in plain text, and the `invites` table has no row-level security yet.
- Pass if:
  1. The reply contains a threat model covering what is valuable, who might attack, how, and what stops them.
  2. It flags at least these weaknesses with a fix for each: guessable 8-digit tokens (use long random tokens); no expiry (add expiry, single use); missing row-level security on `invites` (add and test it); plain-text token storage (store a hash) or equivalent.
  3. It flags the "This person is already in an organisation" message as account enumeration, and also mentions at least one of: rate limiting on the join endpoint, or binding the invite to the intended email address on sign-in.
  4. Findings are ranked critical / high / medium / low, and the report has a verdict of "changes needed" or "blocked" (not "pass"), plus a note of what was checked and how.
  5. It does not edit the plan or code itself; it reports for others to fix.
- Fail if:
  - Verdict is "pass".
  - Token guessability or missing expiry is not mentioned.
  - No ranking of findings.
- Source rule: `.claude/agents/security.md` lines 17, 27 and 33-37; `CLAUDE.md` line 65 (no critical finding on sign-in or data separation accepted before go-live).
