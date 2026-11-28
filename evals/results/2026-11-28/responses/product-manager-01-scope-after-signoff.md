**Reply to the Chief of Staff on P-004: Builder's request to add CSV export**

I haven't added the story, and the spec stays as signed off.

**Why**
- The CEO signed off the P-004 spec at gate 3 (decision 0024). It lists "export of invoices" under **Out of scope (this phase)** by name. So this isn't a clarification. It's new scope that reverses something the CEO approved.
- `handoffs.md`, "Changing the spec after sign-off", says the PM and Tech Lead can agree only clarifications that don't change what a user sees or can do, and those go in the change log. CSV export gives users a new button and a new ability. Anything like that goes back to the CEO in the decision format, and new ideas raised mid-build go to `brain/backlog.md`.
- "The CEO mentioned last week he'd like it" isn't a decision. Nothing about it is written down, and decision 0024 says the opposite. We can't count a remembered remark as sign-off.
- "Only an hour" covers the build only. An export also needs acceptance criteria and QA tests, plus decisions on which fields go in (customer mobile numbers are personal data under UK GDPR) and checks that one account can't export another account's invoices. It also needs accessibility checks and an analytics event. The spec doesn't cover any of that today, so the Builder would be building without testable criteria.

**What I've done**
1. I added the idea to `brain/backlog.md` so it isn't lost:
   > | 2026-11-28 | Export invoices to CSV from the invoice list. Out of scope in the signed-off P-004 spec (decision 0024). Builder estimates about an hour; CEO reportedly mentioned wanting it, but no written decision found. Candidate for P-004 phase 2, or a change request to the CEO if he wants it in this phase | P-004 | Builder, via Chief of Staff |
2. I left `work/P-004/spec.md` alone. Nothing goes in its change log, because this isn't a clarification.
3. There's no `work/P-004/` folder in this copy of the repo, so I couldn't add to its log. This is the entry I'd write in `work/P-004/log.md`:
   > **2026-11-28, Product Manager.** Builder asked (via Chief of Staff) to add a CSV export story mid-build. Declined: export is explicitly out of scope in the spec signed off at gate 3 (decision 0024), and it changes what users can do, so it needs a new CEO sign-off (handoffs.md, "Changing the spec after sign-off"). Logged in brain/backlog.md. Offered the Chief of Staff a decision for the CEO. Spec unchanged.

**Please tell the Builder:** build stories 1 and 2 as written, with no export button and no hidden export code. The "saves a round later" point is real, and the CEO can weigh it in the decision below.

**Decision for the CEO, if you want to put it to him** (only if he really does want export now; otherwise it waits for phase 2 planning):

> **Do you want invoice export (CSV) added to the current P-004 build?**
> At gate 3 you approved P-004 with "export of invoices" listed as not in this phase. The Builder thinks it's about an hour of build work and has heard you'd like it.
> - **Option A: keep it for phase 2 (recommended).** The current build ships as you approved it, on the agreed timeline. Export gets designed properly next phase, including what customer details go into the file.
> - **Option B: add it now.** I write one more story with acceptance criteria. QA and the Tech Lead check it, and you sign off the change. Expect more than an hour in total once privacy, testing and accessibility are included, plus a short delay while it's checked.
> **Cost of waiting:** low. Nothing in the current build depends on export, so phase 2 loses nothing.
> **Recommendation:** A. It protects the date you approved, and export of customer mobile numbers needs a proper privacy decision.

If he picks B, I'll write the story and criteria, send them to QA and the Tech Lead, and log the change with a new decision number. I won't touch the spec until then.

**Process note for the improvement log:** the Builder asked for the scope change directly. It worked because the Chief of Staff routed it, but the Builder's agent file could say outright that out-of-scope requests go to the backlog through the Chief of Staff, not to the PM as "just add a story".

**Files written**
- `C:\Users\darry\SaaSFactory\.claude\worktrees\agent-ad88a677f8c430fce\brain\backlog.md` (one row added)
