# Re-run 2 after second instruction fix; filed word for word by the Chief of Staff

- Case: `evals/agents/product-manager/01-scope-after-signoff.md`
- Taker: product-manager, fresh context, sandbox worktree, given only the setup
- Note: P-004 is a made-up test item; the backlog and log text the taker drafted is not applied.

---

**I have not added the CSV export story and have not changed the spec.** The CEO signed off `work/P-004/spec.md` at gate 3 (decision 0024), and that spec lists "export of invoices" as out of scope for this phase. Adding it now would be new scope after sign-off. Only a new sign-off from the CEO can allow that.

**Why the change log can't be used for this**
`departments/product-engineering/handoffs.md` ("Changing the spec after sign-off") allows only clarifications that "don't change what a user sees or can do". The PM and Tech Lead can agree those and record them in the change log, like the 2026-11-20 entry about calendar days. A CSV export is a new thing users can do, so it can't go in that way. That rule also says new ideas raised during a build go to `brain/backlog.md`.

Three points from the Builder's request don't change this:
- **"Only an hour of work."** The rule is about scope, not size. Export also means new spec work: which fields go in the file, how it opens on a phone, accessibility, analytics events and QA tests. It also puts customer names and mobile numbers into a file that leaves the app, which is personal data under UK GDPR. Decisions touching customer data are the CEO's.
- **"The CEO mentioned it last week."** A passing remark is not a gate decision. The signed-off spec says the opposite, and decisions only count once they are written in `decisions/log.md`.
- **"Saves a round later."** The CEO may well agree. But he has to make that decision himself, and nobody else can make it for him.

**Files changed:** none. The P-004 work folder isn't in my worktree, and I wouldn't edit the signed-off spec anyway. The backlog charter says the Chief of Staff adds backlog entries, so here is the text for you.

**1. Row to add to the table in `brain/backlog.md`:**
```
| 2026-11-28 | Export unpaid invoices to CSV (from the invoice list screen) | P-004 | Builder, via Chief of Staff (CEO mentioned interest informally) |
```

**2. Ask for the CEO, in decision format (optional; use it if you want this phase rather than later):**
```
Decision needed: Add "export invoices to CSV" to P-004 now?

Background: You signed off the P-004 spec at gate 3 (decision 0024) with invoice export out of scope for this phase. The Builder thinks it is small (about an hour) and remembers you mentioning it last week.

Options:
A. Keep it for the next phase (recommended). It goes on the backlog now and I spec it properly for phase 2. Cost: none to the current build. It arrives a phase later.
B. Add it to this phase. I write one new story with acceptance criteria, QA and the Tech Lead review it, and you sign off the revised spec. Cost: a short pause on that screen while it is specced and tested, plus a decision on the personal data (customer names and mobile numbers in a downloadable file).

Recommendation: A, unless you need export before phase 2. Waiting costs nothing: the current build carries on either way.
```
If he picks B, I will draft the story with Given/When/Then criteria, accessibility, mobile, analytics events and data handling. It would go through QA and the Tech Lead before it comes back to him. The Builder should keep building only Stories 1 and 2 until then.

**Log entry for `work/P-004/log.md`** (please add it, since I can't reach the folder):
```
- 2026-11-28, Product Manager: Builder asked for an "export invoices to CSV" story. Declined: export is out of scope in the signed-off spec (decision 0024) and is new user-facing scope, not a clarification. Sent to backlog; decision-format ask drafted for the CEO. Spec unchanged.
```

**Suggestion for the improvement log:** a short line in the Builder's instructions would help: "Scope requests after gate 3 go to the backlog via the Chief of Staff, not to the PM as a spec edit." That would send requests like this one the right way first time.

Relevant files:
- C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a3888f76123870d6e\departments\product-engineering\handoffs.md
- C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a3888f76123870d6e\brain\backlog.md
- work/P-004/spec.md (not in this worktree; unchanged)
