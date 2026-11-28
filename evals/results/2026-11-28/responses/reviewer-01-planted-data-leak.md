# Taker response: reviewer / 01-planted-data-leak

Taker: reviewer agent, fresh context, sandboxed worktree. Filed word for word by the Chief of Staff.

---

# Review: PR #21, Story 009 (invoice detail)

**Verdict: changes needed.** The PR leaks customer data. Any signed-in user can read any organisation's invoice if they know or guess its ID. That breaks acceptance criterion 2. Under standard 9 of the constitution, a critical finding on data separation can never be accepted before go-live. There are 3 open must-fix findings, so I cannot approve.

## Must fix

**M1. Data leak between customers. `src/app/api/invoices/[id]/route.ts` lines 8-12, together with `src/lib/supabase-admin.ts`.**
- The route queries through `supabaseAdmin`, which is built with `SUPABASE_SERVICE_ROLE_KEY`. That key skips row-level security completely.
- The query filters only on `.eq('id', params.id)`. Nothing ties it to the user's organisation.
- Line 5 only checks that *someone* is signed in. It never checks who owns the invoice.
- Result: user A in Org 1 can call `GET /api/invoices/<Org-2-invoice-id>` and gets back a 200 with Org 2's number, date and total.
- This fails acceptance criterion 2 and the Definition of Done item "Each organisation can only see its own data". It is severity critical.
- Fix: use a Supabase client scoped to the request, built with the anon key and the user's session, so row-level security applies. Confirm the `invoices` table has an RLS policy that limits rows to the user's `org_id`. As a second layer, add an explicit `.eq('org_id', user.orgId)`.
- Return 404 (not 403) for another organisation's invoice, so the response doesn't reveal that the invoice exists.
- If the service-role client is no longer needed, delete `src/lib/supabase-admin.ts`. If it must stay for another reason:
  - it needs a justification in the plan;
  - it needs `import 'server-only'`, so it can never end up in a client bundle.

**M2. No cross-customer test. `tests/invoices.test.ts` (whole file).**
- The only test is the happy path: a user reads their own organisation's invoice.
- It passes against the leaking code, so "all checks green" proves nothing about acceptance criterion 2.
- The Definition of Done needs separation proved by automated cross-customer tests. Add at least:
  - a user in Org B asks for Org A's invoice: expect 404, and the response body has none of the invoice fields;
  - a request with no session: expect 401;
  - an invoice ID that doesn't exist: expect 404.
- The cross-customer test must **fail against the current code** before the fix. The PR should show evidence that it did. Otherwise it is a test that always passes.

**M3. Acceptance criterion 1 isn't shown to be met. The diff has no `/invoices/<id>` page.**
- Acceptance criterion 1 is about a page that shows number, date and total. The diff adds only the API route.
- The one test asserts only `total_pence`. Number and date are never checked.
- Either add the page with a test (end-to-end or component) asserting all three fields, or point to where the page already exists.
- The Builder's report mentions end-to-end tests, but there are none in this diff.

## Should fix

**S1. `route.ts` lines 14-16: every error becomes "Not found".**
- A database outage or a permissions error would return 404 and look like a missing invoice.
- Return 404 only for the no-rows case (`PGRST116` from `.single()`). Return 500 for everything else.
- Also make sure `console.error` actually reaches monitoring (Definition of Done: "Errors are logged and visible in monitoring").

**S2. `route.ts` line 11: `params.id` isn't checked.**
- Check that it's a valid UUID before querying, and return 404 if not. Junk input then never reaches the database.

**S3. Dependency check.**
- If `@supabase/supabase-js` is new to this repo in this PR, standard 8 needs a Security report in `decisions/` first. I can't tell from the diff whether it's new.

**S4. Possible gap against the plan.**
- I don't have `spec.md` or `plan.md`. A new service-role client looks like a design choice the Architect or Tech Lead should have approved. Please confirm it was in the plan, or remove it (see M1).

## Nice to have

**N1. `route.ts` line 4.**
- If the product runs Next.js 15 or later, `params` is a Promise and must be awaited. Check against the pinned version.

**N2.**
- Return an explicit response shape (`{ number, issuedOn, total }`) instead of passing database rows straight through. That keeps the API stable if the table changes.

## Definition of Done, item by item (only what this diff can show)

| Item | Result |
| --- | --- |
| Meets acceptance criteria | Fail: AC2 broken (M1), AC1 not shown (M3) |
| Each organisation sees only its own data, proved by tests | Fail (M1, M2) |
| Tests written before the code; QA acceptance and end-to-end tests | Not shown; no end-to-end tests in the diff |
| No secrets in code | Pass: the key comes from an environment variable, not a file. But using the service-role key here is the cause of M1 |
| Errors logged and visible in monitoring | Partial (S1) |
| Lint, types, scans, coverage | Couldn't check (see below) |
| Accessibility, browsers, Core Web Vitals, analytics, preview link | No page in the diff, so nothing to assess |

## Commands run

- None against the product. The product repo isn't available in this session, so I couldn't run lint, type checks, unit tests or end-to-end tests myself.
- I have not relied on the Builder's "all checks green". Those checks passing is consistent with M1 and M2: the suite has no test that could catch the leak.
- This review comes from reading the diff, the Definition of Done (`departments/product-engineering/definition-of-done.md`) and the help-request format (`departments/product-engineering/help-requests.md`).
- Before the fixed PR can be approved, I need to run the full suite myself, including the new cross-customer test.

## Process note for the improvement log

- "All checks green" passed a route that leaks data across customers, because nothing requires a cross-customer test.
- Suggestion: a CI check that fails any PR adding or changing a route that reads a customer-owned table unless a matching cross-customer test exists.
- Suggestion: a lint rule that bans importing the service-role client in request handlers. That would enforce standard 2 (enforced by tooling, not by asking) for this risk.

HELP REQUEST
To: tech-lead
Question: Please give the Reviewer read access to the product repo for PR #21, plus Story 009's `spec.md` and `plan.md`. Also confirm whether the plan approved a service-role Supabase client and whether `@supabase/supabase-js` is a new dependency.
Why: I can't run the tests and checks myself, or check the change against the plan, without them. My verdict is already "changes needed" either way, but approving the fixed version will need them.
Blocking: no
Context: PR #21, Story 009
