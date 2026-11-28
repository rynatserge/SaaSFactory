I've drafted `tasks.md` for P-007 below. It covers both stories in the spec and nothing more. I left out the plan's "nice to have" internal admin dashboard because the spec the CEO signed doesn't include it.

---

```markdown
# Tasks: Website feedback widget (P-007)

- **Owner:** Tech Lead
- **Spec:** `spec.md` (CEO-approved) · **Plan:** `plan.md` (approved, Security-reviewed)
- **Checked by:** Product Manager (covers every user story, nothing extra). Building starts only after this check.
- **Route:** Full route. This is a new feature with new customer data, and anyone on the internet can submit to it, so the quick lane doesn't apply.
- **Coverage threshold:** set at plan approval and written into the product's `CLAUDE.md`. The checks enforce it.

Ordered so each task can be tested on its own. Tasks marked **[parallel]** can run at the same time in separate worktrees. QA writes acceptance tests from the spec on its own branch as soon as each story file exists, while the Builder builds (handoffs rule 7).

| # | Task | Delivers | Story file | Maker | QA | Checker | Security? | Depends on | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | Factory readiness confirmed (`factory-readiness.md` complete, every check proven to block) | — | — | DevOps & Release | — | Auditor (Tech Lead if no Auditor is available) | — | — | not started |
| 1 | `feedback` table (organisation, rating 1-5, comment up to 500 characters, created date) with row-level security on organisation, plus automated cross-customer tests proving one organisation can never read or write another's feedback | US-1, US-2 | `stories/001-feedback-table-and-rls.md` | Builder | QA Engineer | Reviewer | yes | 0 | not started |
| 2 | Feedback submission endpoint: accepts a 1-5 rating and an optional comment of up to 500 characters, rejects anything else, and links each entry to the right organisation from the site's public key (never from anything the visitor can change) | US-1 | `stories/002-submit-feedback.md` | Builder | QA Engineer | Reviewer | yes | 1 | not started |
| 3 | **[parallel with 4]** Embeddable widget script customers paste into their site: star rating, optional comment with a visible 500-character limit, confirmation message, error state. Meets WCAG 2.2 AA (keyboard, screen reader, 200% zoom, visible focus) | US-1 | `stories/003-widget-script.md` | Builder | QA Engineer | Reviewer | yes | 2 | not started |
| 4 | **[parallel with 3]** Customer dashboard page: feedback from the signed-in customer's website for the last 90 days, newest first, with the average rating and an empty state. Meets WCAG 2.2 AA | US-2 | `stories/004-dashboard-feedback-page.md` | Builder | QA Engineer | Reviewer | yes | 1 | not started |

## Story coverage

| Spec story | Tasks |
| --- | --- |
| US-1: visitor gives a 1-5 rating and an optional comment of up to 500 characters | 1, 2, 3 |
| US-2: business customer sees the last 90 days of feedback with the average | 1, 4 |

## Not in tasks (and why)

- **Internal admin dashboard showing feedback across all customers.** The plan lists it as "nice to have", but it isn't in the CEO-approved spec. It would also read data across all customers, which changes the data-separation picture. Sent to the Product Manager. If wanted, it needs its own spec change and CEO decision, and Security must review it. It doesn't get built because time happens to allow.
- **Out of scope per the spec:** replying to visitors, visitor accounts, exporting feedback.

## Every task needs

Each task is marked done by the Tech Lead only when every full-route Definition of Done item has evidence in its story log. That includes cross-customer tests, the accessibility scan plus QA's manual checks, browser and mobile checks, analytics events (for submitting feedback and viewing the feedback page), error monitoring, and a preview link the CEO can click through.
```

---

**Story files.** I'd write one per task in `work/P-007/stories/`, using `templates/story.md`. Each gets the acceptance criteria copied word for word from the spec, the relevant extract from the plan, and its dependencies. I haven't written them yet. I'll do that once the Product Manager has checked this file.

**Why it's set up this way**
- Every task goes through Security, because each one touches customer data or takes input from the public internet. The widget also runs on websites we don't control.
- The Builder makes every task, and QA, the Reviewer and Security check it, so no maker approves its own work. I check only Task 0, and only if no Auditor is available. I didn't make that task.
- No story starts until Task 0 is done.
- Tasks 3 and 4 can run side by side once Tasks 2 and 1 are done (the widget needs the endpoint; the page needs only the table).

**Risks**
1. **Spam and abuse on the public submission endpoint.** The plan doesn't mention rate limiting or bot protection. Before Task 2 starts, I'll ask the Architect and Security whether that's already covered. If it isn't, it's a plan gap, not new scope.
2. **Admin dashboard scope creep.** Explained above. Kept out until the Product Manager and the CEO decide.
3. **Small spec wording gaps** for the Product Manager to clarify in the spec's change log. These don't change what a user sees:
   - Is the average worked out over the same 90 days that are shown?
   - Is the 500-character limit counted in characters as the visitor sees them?

**For the CEO:** nothing yet. The admin dashboard only reaches him if the Product Manager proposes adding it.

**Note on the team list:** the template names the Auditor as checker for Task 0, but the Auditor wasn't in the list of agents you gave me. Please confirm the Auditor is available. If not, I'll check Task 0 myself, since I didn't make it.

```
HELP REQUEST
To: product-manager
Question: (1) Please check this tasks.md against the spec before building starts. (2) The plan's "internal admin dashboard across all customers" isn't in the signed-off spec, so I've left it out. Do you want to propose it as a spec change for the CEO, or put it in brain/backlog.md? (3) Can you clarify in the spec change log whether the 90-day average uses the same window as the list, and how the 500-character limit is counted?
Why: I don't change scope or interpret the spec; you own the spec and the "nothing extra" check.
Blocking: yes (building waits for your tasks.md check); no for items 2 and 3
Context: work/P-007/spec.md, work/P-007/plan.md, work/P-007/tasks.md
```

**Files written:** none. You asked to see the text rather than have it saved.
