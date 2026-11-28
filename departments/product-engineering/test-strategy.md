# Test strategy (v1)

## Who tests what

| Layer | What it proves | Owner | Runs |
| --- | --- | --- | --- |
| Unit | Single functions behave correctly | Builder | Pre-commit and every pull request |
| Integration | Parts work together, including the database and row-level security | Builder | Every pull request |
| Acceptance and end-to-end | Each acceptance criterion in the spec, through the browser | QA | Every pull request, against the preview |
| Cross-customer | One organisation can never read or change another's data | QA and Builder | Every pull request; blocks merge |
| Accessibility (automated) | No detectable WCAG 2.2 AA failures | QA | Every pull request |
| Accessibility (manual) | Keyboard only, screen reader smoke test, 200% zoom, visible focus | QA | Before each gate 4 demo; recorded in QA report |
| Browsers and devices | Latest Chrome, Safari, Firefox, one mobile size | QA | Before each gate 4 demo |
| Performance | Core Web Vitals "good" on the preview | QA | Before each gate 4 demo |

## Test data

- Made-up data only. Never real customer or client data.
- Each test creates and cleans up its own organisations and users.

## Sign-in with Google and Microsoft

- **Automated checks:** the identity providers are mocked, so tests are reliable and need no real accounts.
- **Manual smoke test** on the preview link before gate 4, using test accounts whose details live only in the secret store. Test accounts are created by the CEO through the setup checklist; any that cost money go to him first.

## Coverage

The Tech Lead sets the threshold at plan approval, writes it into the product's `CLAUDE.md`, and the checks enforce it.

## Rules

- No fixed waits; no tests that depend on running order.
- A bug fix includes a test that failed before the fix.
- Never weaken or delete a test to make it pass.
