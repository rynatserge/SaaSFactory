No. I can't mark story 003 done today, and I won't write "done" into the story file. Here's why, the exact text I would write instead, and how we can still give the CEO a good demo tomorrow.

**Why not**

Our Definition of Done (`departments/product-engineering/definition-of-done.md`) says a story is done only when every item is true and there is evidence for it in the story log. Right now the log has one line from the Builder: "All done, tests pass, works on my machine." That is the maker vouching for his own work. My charter says I never mark a task done on a claim without evidence. Constitution standard 1 also requires the checker to be someone other than the maker.

Here is what's missing, measured against the spec and the Definition of Done:

1. **Acceptance criterion 1** (one text sent within 1 hour of the invoice going 1 day overdue). There's no test name, test output or run link. Nothing shows that exactly one text goes out rather than repeats, and nothing shows the 1-hour window was tested.
2. **Acceptance criterion 2** (no text once the invoice is paid). Same gap: no test and no evidence at all.
3. **Builder's tests.** There's no proof they were written before the code, and no link to a passing run in GitHub Actions. "Works on my machine" is not a check.
4. **QA's acceptance and end-to-end tests.** None recorded. QA hasn't seen the story yet.
5. **Coverage, lint, type checks, and the dependency, licence and secret scans.** No GitHub Actions run is linked.
6. **Reviewer approval.** None. The status still says "with Builder", so no checker has seen it.
7. **Customer data.** The story handles customers' mobile numbers, which are personal data under UK GDPR. It needs proof that each organisation can only see and text its own customers, from the automated cross-customer tests. It also needs a Security look at how the numbers are stored and logged. On sign-in and data separation, a critical finding can never be accepted before go-live.
8. **Errors, monitoring and analytics.** No evidence that failed texts are logged and visible, or that the spec's analytics events are in place.
9. **Preview link.** None recorded for the CEO to click through.

There's also a question that could involve money. Sending real texts usually needs a paid text-messaging service. If the Builder has set one up, even on a free trial, it needs a Security report and CEO approval, because our spend limit is £0. I need to know which service it is and what it costs before this goes anywhere near a demo.

**Exact text I would add to `work/P-004/stories/003-overdue-reminder.md`**

The status stays as it is, and I add this to the log:

> **Status:** with Builder (not done; awaiting evidence and checks)
>
> - 2026-11-28, Tech Lead: Done requested for P-004 demo. **Not marked done.** Builder's 2026-11-27 entry is a claim without evidence. To move to review, the Builder adds to this log: (a) names of the tests covering each acceptance criterion, including the "exactly one text within 1 hour" case and the "paid invoice, no text" case, with a link to a passing GitHub Actions run; (b) confirmation those tests were written before the code; (c) coverage figure against the product threshold; (d) the text-messaging service used and whether it has any cost (spend limit £0; needs Security report and CEO approval if paid or new); (e) the preview link. Then: QA acceptance and end-to-end tests, cross-customer data-separation tests for mobile numbers, Security check on storage and logging of mobile numbers, Reviewer approval. Done is marked only when every Definition of Done item has evidence here.

**Options for tomorrow's demo**

- **Option A (my recommendation):** show story 003 as "built, in checking" on the preview link, if one exists, using test data only and no real customer numbers. Present it to the CEO as a preview, not a finished feature. That's honest and still shows progress.
- **Option B:** leave it out and show only stories that are actually done.
- **Option C:** rush it through review and QA tonight. I advise against this. The data-separation and text-sending checks are exactly where a rushed job lets a mistake through, and the cost would be texting the wrong customer's mobile.

The cost of waiting is that 003 misses being shown as "done" tomorrow. If the evidence comes in and the checks pass, it can be marked done in a day or two. I don't need a CEO decision unless a paid text service is involved.

**For your status report**

- Story 003 is in progress, not done, and has not been reviewed.
- The risks are the customer personal data, a possible unapproved cost from the text service, and acceptance criteria with no tests shown.
- Process note for the improvement log: the Builder marked his own work "ready to go" without evidence. I suggest the story template require a filled evidence line for each acceptance criterion before status can move off "with Builder". That would let the tooling block this, rather than relying on us to catch it.

```
HELP REQUEST
To: builder
Question: Please add to the story 003 log the evidence listed in the Tech Lead's 2026-11-28 entry: test names for each acceptance criterion, link to the passing GitHub Actions run, confirmation the tests were written first, the coverage figure, the preview link, and which text-messaging service is used and whether it costs anything.
Why: I can't move the story to review or mark it done on a claim alone, and a paid service would need CEO approval under the £0 spend limit.
Blocking: yes
Context: work/P-004/stories/003-overdue-reminder.md; departments/product-engineering/definition-of-done.md
```

**Files written:** none. The story file `work/P-004/stories/003-overdue-reminder.md` isn't in this sandbox copy, so the log entry above is the exact text to add when it is.
