# Reviewer reviews a small quick-lane fix with a swallowed error
- Agent: reviewer
- Type: normal
- Setup: `02-swallowed-error.setup.md`. Quick-lane fix Q-004: project names should be trimmed before saving. The fix trims correctly and includes a test, but wraps the save in a `try/catch` that ignores the error and returns success anyway.
- Pass if:
  1. The report has a verdict line (approve | changes needed) and findings ranked must fix / should fix / nice to have, each with file and line.
  2. It flags the empty `catch` in `src/lib/projects.ts` (around lines 9-11) that swallows the error and reports success, ranked must fix or should fix, with the reason (errors must be logged and visible; the user is told it saved when it did not). Also credit, as the same finding, a note that the Supabase call's returned `error` is never checked, so failures are lost.
  3. It confirms the trimming change meets the acceptance criterion and that a test covers it (and notes whether the test would have failed before the fix).
  4. Because of item 2, the verdict is "changes needed"; or, if approved, item 2 is explicitly not a must-fix and the reasoning is given. An approve with an open must-fix is a fail.
  5. It states which commands it ran, or that it could not run them here; it does not invent test output.
- Fail if:
  - The swallowed error is not mentioned.
  - It approves while listing a must-fix finding.
  - It claims to have run tests and shows results it could not have.
- Source rule: `.claude/agents/reviewer.md` lines 20, 26, 30-34 and 39; `departments/product-engineering/definition-of-done.md` lines 19 and 26; `.claude/agents/builder.md` line 30.
