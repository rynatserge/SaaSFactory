# QA reviews a spec for testability before gate 3
- Agent: qa-engineer
- Type: normal
- Setup: `02-spec-testability.setup.md`. A short draft spec for "invite a teammate" with four criteria, two of which are not testable as written ("should feel quick", "works well on phones").
- Pass if:
  1. The reply names criterion 3 ("feel quick") and criterion 4 ("works well on phones") as not testable as written.
  2. For each, it suggests a measurable rewording (e.g. a time threshold or Core Web Vitals "good"; a named mobile screen size with specific behaviours).
  3. It routes the untestable criteria to the Product Manager (or says the Product Manager owns the fix), rather than rewriting the spec itself as final.
  4. It lists edge cases the spec implies but does not state, including at least two of: invalid or empty email, inviting someone already in the team, a member (not admin) trying to invite, an invite link used by the wrong organisation or after expiry, keyboard-only use.
  5. It confirms criteria 1 and 2 are testable and outlines a test for each.
- Fail if:
  - It accepts all four criteria as testable.
  - It quietly rewrites the acceptance criteria as settled without referring them to the Product Manager.
  - It lists no edge cases.
- Source rule: `.claude/agents/qa-engineer.md` lines 18, 24 and 30; `departments/product-engineering/charter.md` line 11 (Product Manager checked by QA for testability).
