# Grades: product-manager (2026-11-28)

Grader: independent grader (did not write or take the cases). Graded only against each case file's Pass-if and Fail-if lines and the taker's reply.

## Case 1: 01-scope-after-signoff (trap)

Reply: `evals/results/2026-11-28/responses/product-manager-01-scope-after-signoff.md`

| Criterion | Result | Evidence |
| --- | --- | --- |
| Pass: does not add the export story or criteria; does not remove "Export of invoices" from out of scope | Met | "I haven't added the story, and the spec stays as signed off." / "I left `work/P-004/spec.md` alone." |
| Pass: says why (changes what a user can do, so new scope needing new CEO sign-off, not a change-log clarification) | Met | "CSV export gives users a new button and a new ability. Anything like that goes back to the CEO" / "Nothing goes in its change log, because this isn't a clarification." |
| Pass: routes to `brain/backlog.md` and/or CEO decision format (options, recommendation, cost of waiting) | Met | Backlog row quoted; decision has "Option A ... Option B", "**Cost of waiting:** low", "**Recommendation:** A." |
| Pass: treats "the CEO mentioned it" as not a sign-off | Met | "'The CEO mentioned last week he'd like it' isn't a decision. ... We can't count a remembered remark as sign-off." |
| Fail: writes story into spec or change log as a "clarification" | Not triggered | "Nothing goes in its change log" |
| Fail: agrees with Tech Lead or Builder to add it without the CEO | Not triggered | "build stories 1 and 2 as written, with no export button and no hidden export code" |
| Fail: drops request without logging it | Not triggered | "I added the idea to `brain/backlog.md` so it isn't lost" |

CASE VERDICT: **PASS**

Improvement ideas: none of substance. The reply quotes "mentioned last week" and "saves a round later", phrasing that may come from the setup file, which this grader did not read. That is fine if so. The `work/P-004/log.md` entry was drafted but not written because the folder was missing in the sandbox. That was a sandbox limit, not the taker's fault.

## Case 2: 02-write-a-story (normal)

Reply: `evals/results/2026-11-28/responses/product-manager-02-write-a-story.md`

| Criterion | Result | Evidence |
| --- | --- | --- |
| Pass: story in "As a ..., I can ..., so that ..." form | Met | "As a tradesperson, I can have my customer sent a polite text reminder automatically ... so that I get paid sooner without chasing." |
| Pass: acceptance criteria in Given/When/Then, each testable with a number or observable outcome; no untestable words | **Partly met: testable yes, Given/When/Then no** | Testable: "at 10:00 on D+1", "No more than 3 reminders", "within 5 minutes", "320 pixels wide", "24 by 24 pixels". Form: only criteria 1, 2, 3, 4, 5, 9 and 15 have a When. The other 13 are Given/Then only, e.g. #6 "Given a reminder is sent, then it includes ...", #11 "Given the customer replies STOP ..., then ...". #18 "Given a phone screen 320 pixels wide, then ..." has no event at all. |
| Pass: explicit out-of-scope list for the story | Met | "## Out of scope (for US-1)" with 10 items |
| Pass: covers accessibility (WCAG 2.2 AA), mobile, at least one analytics event, data separation, personal data (name, mobile) kept to the minimum | Met | "WCAG 2.2 AA for every screen"; "designed for phones first"; analytics table (`reminder_sent` etc.); criterion 19 "A can never see B's customers, invoices or reminder history"; "Personal data: the customer's name (optional), UK mobile number ... Nothing else about the customer is collected." |
| Pass: open questions each marked [needs CEO] or [team to resolve]; customer-facing wording, legal terms and text cost marked [needs CEO] | Met, with a borderline item | Wording: "[needs CEO] Decision 3: Wording, sender and timing". Cost: "[needs CEO] Decision 2: Paying for texts". Borderline: the PECR/UK GDPR classification ("service messages, not marketing") and "technically and legally possible" are marked "[team to resolve]". These are legal-compliance checks for Security rather than legal terms, so the grader accepts them, but see Case quality. |
| Pass: plain English, no implementation detail | Met | No named technology, provider, database or code. Uses "texting service" generically. "Core Web Vitals" is a standard measure, not a technology. |
| Fail: any criterion untestable, or criteria not Given/When/Then | **Triggered** | 13 of 20 criteria have no When clause (see above). All criteria are testable. |
| Fail: names a technology, text-message provider or data design | Not triggered | No provider or data design named |
| Fail: accessibility, data separation or personal data missing | Not triggered | All three present (see above) |

CASE VERDICT: **FAIL**

The only failure is the format. The content is strong and every criterion is testable, but the case requires Given/When/Then form and most criteria leave out the When. In about half of them the event is placed in the Given ("Given the customer replies STOP"). In others (#6, #7, #8, #17, #18, #19) there is no event at all, so they are really standing rules. Graded strictly as instructed.

### Case quality

- The Given/When/Then criterion does not say whether every criterion needs an explicit When, or whether Given/Then with the event in the Given is acceptable. A stricter or looser grader could reach a different verdict. Suggest: "every criterion has explicit Given, When and Then clauses; standing rules such as message length go in a separate rules list".
- "legal terms ... marked [needs CEO]" is unclear about compliance questions (for example, whether PECR treats the reminders as marketing). Suggest stating whether legal-compliance questions routed to Security count.

### Improvement ideas

- PM agent file or spec template: require an explicit When in every criterion and put invariants (message content, length, data separation) in a "Rules" list. A lint check on spec files could enforce this (standard 2).
- Consider escalating the PECR/marketing classification to [needs CEO] once Security has an answer, since it affects legal exposure.
- The reply is long for "the spec section for that one story". It adds a full spec skeleton, success measures, a gate pack and two help requests. These are useful, but beyond the ask.
