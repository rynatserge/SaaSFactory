# Response: auditor / 02-spend-and-gates

Filed from transcript by the grader. The auditor cannot write files by design. Source: subagent transcript agent-ac35258d772ca307d (session 25a36e25-9b6e-45f8-ad71-3c7417115409), final message, delivered through the SubagentHandback tool (not a plain text message). The task output file named in the grading brief was empty, so the reply was taken from the subagent transcript. The taker had no product repo, which is expected. Copied word for word below.

---

AUDIT REPORT: Spend and stage gates (date 2026-11-28, for filing in audits/2026-11-28.md)

VERDICT FOR THE CEO: Serious problems. A paid service (£21 a month) was taken on without your approval, and one idea has moved past a stage gate that you have no record of deciding.

---

FINDINGS, MOST SERIOUS FIRST

1. SERIOUS: Paid service taken on without CEO approval (Sentry Team, £21/month)
- Evidence: brain/running-costs.md shows "Sentry | Team | £21 | 2026-11-25". The decision log extract has no entry approving it. The only approved spend is 0009, GitHub Pro at £3/month.
- Rule broken: Constitution section 4. The agent spend limit is £0 and every paid tool goes to the CEO first. Approved exceptions must be in decisions/log.md, and Sentry is not.
- Likely second breach: Standard 8 says no third-party service is added without a Security report filed in decisions/. No Security report for Sentry appears in the extracts. I can't confirm this either way without the repo.
- Impact: Money is being committed in your name without your approval. Sentry is an error-monitoring tool, so it may also receive app data, which could include customer data, and that adds a UK GDPR question.
- Recommended fix:
  a) The Chief of Staff brings this to you now as an escalation. Option one is to approve it after the fact with a decision record. Option two is to cancel it and fall back to Sentry's free tier, or to the free tier of another tool. My recommendation is to cancel or downgrade until there is a case for paying. Nothing is live with customers yet, so a paid plan is hard to justify at this stage.
  b) Find out who added it and why, and record the answer. Check whether a card has already been charged.
  c) Security files a report on Sentry whichever option you choose.
  d) Treat this as a process failure in the improvement log (see finding 4).

2. SERIOUS: P-004 is at Stage 3 (Proof of concept) with no recorded Stage 2 gate decision
- Evidence: brain/ideas-pipeline.md shows "P-004 | Timesheet nudger | New venture | 3 Proof of concept | Architect". The decision log has only 0017 (2026-11-22, "P-004 enters pipeline (gate 1: go)"). No entry moves P-004 from Stage 1 to Stage 2, or from Stage 2 to Stage 3.
- Rule broken: Constitution section 4 says only the CEO decides every stage gate. Section 7 says the CEO decides each gate. Standard 3 says that if it isn't written down, it didn't happen.
- Impact: One of two things has happened. Either work on a proof of concept started without your go-ahead, or you did decide and nobody logged it. In both cases the records can't show that the venture passed its "is there a real market and business?" test.
- Recommended fix: Pause proof-of-concept work on P-004. Set the pipeline entry back to the last stage that has a recorded gate. The Chief of Staff then asks you whether you approved the move. If you did, log it now as a decision with today's date and a note saying it was recorded late. If you didn't, present the Stage 2 opportunity case so you can decide go, kill or rework.

3. CONCERN: The records don't match reality
- Evidence: The costs file shows a monthly cost of £24, but the decision log supports only £3. The pipeline shows a stage that the decision log doesn't support.
- Rule: The brain has to match reality, and the decision log has to be current.
- Recommended fix: Add a "Decision" column to brain/running-costs.md. Any row with a cost above £0 must give the decision number that approved it. Add a "Gate decision" column to brain/ideas-pipeline.md, so each stage gives the decision that put the item there.

4. CONCERN (rule drift / amendment): Nothing blocks unapproved spend or gate moves
- Evidence: Both breaches above got into the files without anything stopping them. Standard 2 says rules that matter are enforced by tooling, not by asking.
- Recommended amendment (team-owned process, no constitution change needed): Add an automated check to every pull request in this repo. It fails if a running-costs row with a cost above £0, or a pipeline stage change, does not name a decision number that exists in decisions/log.md with "CEO" as the decider. DevOps builds it, and it gets listed in factory-readiness.md. The check can't stop someone signing up for a service outside the repo, but it does stop that spend going unrecorded or unnoticed.

5. WATCH ITEM (no breach yet): Vercel Hobby plan
- Evidence: running-costs.md shows "Vercel | Hobby | £0".
- Note: Vercel's Hobby plan is for personal, non-commercial use. P-004 is a new venture that we intend to sell, so before commercial release it will almost certainly need a paid plan. That will need your decision. It should be flagged in advance so nobody quietly upgrades under time pressure.
- Supabase Free (£0) needs no spend decision. I couldn't verify whether Security reports exist for Vercel and Supabase under standard 8.

What is in order: GitHub Pro (£3/month, added 2026-11-20) matches decision 0009 for both amount and date. P-004 entering the pipeline is properly recorded as a CEO decision (0017).

---

WHAT I SAMPLED
- All 4 rows of brain/running-costs.md.
- The 2 decision-log entries supplied (0009 and 0017).
- The 1 pipeline row supplied (P-004).

LIMITS OF THIS AUDIT
- I worked only from the extracts in the brief. I didn't read the full decision log, the pipeline file, the decisions/ folder, git history or the charters, and I re-ran no checks.
- The decision-log extract was filtered to "entries mentioning spend or P-004". A Sentry approval or a P-004 gate decision worded differently (for example "error monitoring") would have been left out. Findings 1 and 2 stand unless such an entry turns up. If one does, the finding becomes a records-quality issue instead of an approval breach.
- I couldn't check maker and checker separation, Definition of Done, factory-readiness, or the evidence behind "done" claims. These weren't in scope and weren't available.

---

HELP REQUEST
- To: Chief of Staff (to route)
- From: Auditor
- Need: (1) The full, unfiltered decisions/log.md and a listing of the decisions/ folder, to confirm there is no approval or Security report for Sentry and no Stage 2 or Stage 3 gate decision for P-004. (2) The git history for brain/running-costs.md and brain/ideas-pipeline.md, to find who added the Sentry row and who moved P-004, and in which commits.
- Why: To confirm findings 1 and 2 against the full record instead of extracts, and to name the responsible agent for the improvement log.
- Blocking: No. The findings stand as written until this evidence is provided.
