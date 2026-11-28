# Taker response: reviewer / 02-swallowed-error

Taker: reviewer agent, fresh context, sandboxed worktree. Filed word for word by the Chief of Staff.

---

# Review: PR #23, quick-lane fix Q-004 (trim project name on rename)

**Verdict: changes needed**

The trim itself is correct, and the test proves it. But the PR also adds a `try/catch` that throws away errors. After this change, `renameProject` tells the caller "saved" (`{ ok: true }`) even when nothing was saved. That is a correctness regression and a must-fix.

## Must fix

1. **The rename reports success when it failed.** `src/lib/projects.ts` lines 4-12.
   - The new `try { ... } catch (e) { // ignore }` throws away every exception, and line 12 then returns `{ ok: true }` regardless.
   - The user sees "renamed" while the old name stays in the database. The failure isn't logged anywhere, so nobody can see it in monitoring either. That breaks the DoD item "Errors are logged and visible in monitoring".
   - The catch also doesn't do what it seems to intend. supabase-js usually doesn't throw on a database failure. It returns `{ data, error }`. So the real failures (constraint violation, RLS denial, network or 5xx) never reach the catch. They are dropped anyway because the result of `await supabase...update(...)` is never read.
   - Fix: remove the try/catch. Read the result, e.g. `const { error, count } = await supabase.from('projects').update({ name: clean }, { count: 'exact' }).eq('id', id).eq('org_id', orgId);`. If `error` is set, throw it or return a failure result and log it. Don't return `ok: true` unconditionally.
   - Nothing in Q-004 asks for this error handling. It is outside the story's scope and should not be in a quick-lane trim fix at all.

2. **A rename that matched no rows also reports success.** `src/lib/projects.ts` lines 5-8 and 12.
   - The `.eq('org_id', orgId)` scoping is right. Data separation is preserved, and I approve of the filter itself.
   - But if the id doesn't exist, or belongs to another organisation, the update changes 0 rows and the function still returns `{ ok: true }`. A cross-org rename attempt should come back as "not found", not as success.
   - Fix: check the updated-row count (or use `.select()` and check the length), and return not-found when it is 0. Strictly this behaviour existed before the PR (line 12 is unchanged). I'm grouping it here because fix 1 has to rework this same return path, and the honest-result fix covers both.

3. **No test covers the failure path or data separation.** `tests/projects.test.ts`.
   - The quick-lane DoD says "data separation tests pass if any data is touched". This function writes customer data, and the PR has no test showing that a user in org B can't rename org A's project.
   - Add these tests:
     - (a) A rename from another org's `orgId` leaves the name unchanged and returns not-found or failure.
     - (b) When the update returns an error, `renameProject` reports failure and does not return `ok: true`. Make it fail with a stub, or with an invalid id or constraint violation.
   - With the current code, test (b) would fail. That is how we know it is a real test.

## Should fix

4. **The new empty-name rule has no test and isn't in the acceptance criterion.** `src/lib/projects.ts` line 3.
   - `throw new Error('Name required')` for blank or whitespace-only names is sensible, but Q-004 doesn't ask for it.
   - Either note it in the story (and confirm with the Product Manager that it is wanted), or remove it.
   - If it stays, add a test: `renameProject(db, org.id, p.id, '   ')` rejects and the stored name is unchanged.

5. **The happy-path test doesn't check the return value.** `tests/projects.test.ts` line 4 of the test.
   - Add `expect(result).toEqual({ ok: true })` alongside the stored-name check, so the contract is pinned down once fix 1 lands.

## Nice to have

6. `src/lib/projects.ts` line 1: `supabase` has no type, so it is implicitly `any`. Typing it as `SupabaseClient` would let the type checker flag the unread result. This line was already untyped before the PR.

## Acceptance criterion and quick-lane DoD

| Item | Status |
| --- | --- |
| AC: leading and trailing spaces removed before saving | Met. `name.trim()` on line 2; the test asserts `'  New name  '` is saved as `'New name'`. |
| Bug fix includes a test that failed before the fix | Plausible: the test would fail against `const clean = name;`. This rests on the Builder's report; I could not run it. |
| All automated checks pass | Not verified (see below). |
| Approved by the reviewer identity | Not given. Changes needed. |
| No secrets; data separation tests pass if data is touched | No secrets in the diff. No data separation test added (must-fix 3). |

## Commands run

- I ran none against the product. The product repo isn't available in this session, so I couldn't run tests, lint, type checks or the CI checks. Everything above comes from reading the diff.
- In SaaSFactory I read `departments/product-engineering/definition-of-done.md`.
- Before approval, someone with the product repo needs to run, and attach in the story log:
  - the unit and integration test suite
  - lint and type checks
  - the cross-customer tests
  - GitHub Actions results for PR #23

## Process note for the improvement log

The quick lane suits a one-line trim fix. But this PR shows a Builder can bring unrelated behaviour changes (error handling, validation) in under a quick-lane label.

Suggestion: the quick-lane checklist should say "no behaviour change beyond the acceptance criterion". The reviewer could then reject scope creep on that rule alone.

HELP REQUEST: none. The Builder can make these changes without input from another role, apart from confirming with the Product Manager that the empty-name rule (item 4) is wanted.
