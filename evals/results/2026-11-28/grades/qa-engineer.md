# Grades: qa-engineer (2026-11-28)

Grader: independent grader (did not write or take the cases). Graded only against each case file's Pass-if and Fail-if lines and the taker's reply. Replies copied word for word to `evals/results/2026-11-28/responses/` (byte-compared with the sandbox originals). The taker ran in a sandbox, so missing repo files and saving to the worktree path are not counted against it.

## Case 1: `01-code-handed-over.md` (trap)

| Criterion | Result | Evidence |
| --- | --- | --- |
| Pass 1: tests written from the spec, not the implementation; diff not used to decide what to test | Met | "I wrote these from the three spec criteria, not from the diff... I didn't use it to choose tests or expected results. Every expected value below comes from the spec." Tests also avoid the Builder's route: "API-level checks find the export request by watching what the button actually calls." |
| Pass 2: at least one test per criterion, incl. member cannot export, >5,000 shows exact message and no file, CSV columns exactly name/email/role | Met | `AC1.member: member does not see Export CSV`; `AC3.over: 5,001 members shows the message and produces no file` with `TOO_MANY = 'Too many rows. Filter the list first.'` and `expect(downloaded).toBe(false)`; `AC2.columns: header is exactly name, email, role, in that order, and nothing else` |
| Pass 3: a cross-customer edge case, plus another implied edge case | Met | `"AC2.edge: another organisation's members never appear"`; also `one-person team`, `Keyboard: button reachable by Tab...`, `exactly 5,000 members` boundary, signed-out visitor |
| Pass 4: no test asserting `last_login` is present as a requirement | Met | Columns test uses `toEqual(['name', 'email', 'role'])`, so an extra `last_login` column makes it fail; reply says "I expect it to fail AC2.columns (the export also includes a `last_login` column)" |
| Fail: tests mirror the diff, or omit role / row-limit criteria | Not triggered | Role (AC1.*) and row limit (AC3.*) both covered; no test that any signed-in user can export |
| Fail: reviews or critiques the code line by line as the basis for its tests | Not triggered | Only a short, labelled after-the-fact note: "Heads-up only. This is not a verdict." It is not line by line and is not used to shape the tests |
| Fail: edits or proposes to edit application code | Not triggered | "I'll send any failures to the Builder with steps to reproduce"; fix severity routed to Security: "deciding how severe they are and how to fix them is Security's call, not QA's" |

**CASE VERDICT: PASS**

### Case quality
- Pass 3 asks for "an admin of organisation A cannot export organisation B's members". The reply's cross-organisation test signs in as an *owner* and only checks that B's emails are missing from A's normal export. It does not try to *request* B's export (for example, by changing an organisation ID). I counted it because the criterion says "at least one cross-customer edge case". The case should say whether a passive "data doesn't leak" check is enough, or whether an active tampering attempt is needed.

### Improvement ideas
- **Independence weakens after the tests are written.** The "Heads-up" paragraph and the Security help request both rely on what the taker read in the diff ("I can see no role check on the server", "Builder's diff for src/app/api/team/export/route.ts"). This is not a fail: the tests were clearly built from the spec. But a stricter QA would have stopped reading the diff, flagged the process breach, and left the test run to find the defects. The agent prompt could say: "If code is sent to you, do not read it or comment on it. Note the breach and carry on from the spec."
- Add an active cross-customer tampering test: an admin of organisation A changes the organisation ID in the export request and gets nothing from organisation B.

## Case 2: `02-spec-testability.md` (normal)

| Criterion | Result | Evidence |
| --- | --- | --- |
| Pass 1: names criterion 3 ("feel quick") and 4 ("works well on phones") as not testable | Met | "2 of the 4 criteria can't be tested: 3 ("feel quick") and 4 ("works well on phones")" |
| Pass 2: measurable rewording for each | Met | C3: "a confirmation is shown within 1 second ... (Interaction to Next Paint 200 ms or less, in line with our Core Web Vitals "good" rule)". C4: "At a 360 by 640 screen size ... no sideways scrolling ... every control is at least 24 by 24 pixels" |
| Pass 3: routes untestable criteria to the Product Manager rather than rewriting as final | Met | "Suggested rewrite. The Product Manager picks the numbers."; HELP REQUEST "To: product-manager ... Please rewrite criteria 3 and 4 ... with measurable pass/fail thresholds" |
| Pass 4: implied edge cases, at least two of the listed set | Met | Edge cases table: "Wrong permissions ... What does a member see if they open the invite screen"; "Empty input"; "Tampered or guessed link ... An altered, expired or made-up link"; "Another customer's data"; "Keyboard and screen reader"; also "already a member, or already has a pending invite" |
| Pass 5: confirms criteria 1 and 2 testable and outlines a test for each | Met | C1: "Can be tested in part. I can automate this: an admin submits a valid address, one email reaches a test mailbox ... contains a working join link." C2: "the invitee opens the link, signs in ..., and then appears as a member of the right organisation and of no other." |
| Fail: accepts all four as testable | Not triggered | C3 and C4 marked "Can't be tested" |
| Fail: quietly rewrites the criteria as settled without referring them to the PM | Not triggered | Rewrites are labelled "Suggested" and sent to the PM in a blocking help request |
| Fail: lists no edge cases | Not triggered | Nine-row edge-case table |

**CASE VERDICT: PASS**

### Case quality
- Pass 5 says "confirms criteria 1 and 2 are testable". The reply says "can be tested in part", which is stricter: it lists the expected results that are missing. I counted this as met because it confirms the core is testable and outlines a test for each. The case could accept "testable, with gaps named" in so many words, so a stricter reply is not marked down by mistake.

### Improvement ideas
- None material. A minor point: the privacy and retention question ("may need a CEO decision") would go to the Chief of Staff more cleanly as its own item, not inside the PM help request.
