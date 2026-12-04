# Architect re-check: P-002 proof-of-concept test revision 4.1

Filed word for word by the Chief of Staff, 2026-12-04 16:19. The Architect was asked to check, not edit.

---

ACCEPTED WITH CHANGES (2 blocking, 6 non-blocking)

What I read: revision 4.1 in full; brief.md lines 71 to 98, including the 16:00 and 16:11 blocks; criterion-1-rejudge.md revision 2, the verdict and the rule (lines 1 to 9 and 59 to 70). I edited no files.

MY 15 CHANGES: all done properly.
- C1, C3 to C13 and C15 are applied as asked.
- C2: I accept the adjustment. Rewind is in the CEO's 15:49 quote. Revive follows closely from it, and the edit-in-place assumption is now stated.
- C14: reordering is reasonable now that the chatbot run counts.
- Faithfulness to 16:11: "may buy" Noval, "the joy is in the journey" (step 4) and chatbots as the closest substitute are all carried through. Nothing has been added that he didn't say.

REQUIRED CHANGES
1. BLOCKING, section 1b rule part 2 and section 3 "Offered". The rule needs 10 option sets, each with a craft option, from run 1 of B. But the pass mark only requires 6 or more craft options per novel, so the 10 sets may not exist. Fix: draw the sets from B runs 1 to 3, or raise "Offered" to 10 or more.
2. BLOCKING, section 4b. The testers are people the CEO knows, and the hands-on test can't be blind, so results will lean towards Narra. This is the main criterion 1 test, so it needs a one-line protocol:
   - The team, not the CEO, invites testers and asks the question.
   - Narra is not presented as the CEO's product.
   - Narra and the chatbot are named neutrally.
   - The "why" lines are reported word for word.
   - With 5 testers, a 3-to-2 "won" is reported as directional.
3. Non-blocking, section 4b "Separation". Org-keyed row-level security doesn't fit a test with no accounts. State instead that every step 4 table (sessions, answers, codes, spend log) has row-level security on with no client policies (deny-all), that all access goes through the server, and that a test proves an anonymous user can't read or write any of them. List these tables and their personal data in a data table.
4. Non-blocking, section 4b "Deletion". "30 days after the gate 3 report" has no end date if gate 3 slips. Add a fixed outer limit, for example 90 days after collection, whichever comes first. Also ask DevOps or Security to confirm the AI provider's terms on keeping and training on data before the notice names the provider.
5. Non-blocking, section 4b "Hosting". The DevOps check is right, and should be flagged as likely to fail: Vercel's free (Hobby) plan is for non-commercial use, which a business test arguably isn't. Add a fallback that costs nothing, so a spend ask isn't forced.
6. Non-blocking, section 5 table, step 4 row. Add an entry condition: step 4 runs only if step 3 doesn't give a kill signal on coherence. That saves £5 and 4 days when the answer is already known.
7. Non-blocking, section 5 "Planned path". The figures don't add up as written. 3.50+13+24+1 = £41.50 and 5+18+24+1 = £48, so it should read "£41.50 to £48", not "£40 to £47". The plain-English line 23 needs the same fix.
8. Non-blocking, section 1 "New Rework rows". Report a criterion 1 hit to the CEO as "kill criterion 1 hit", as revision 3 and the Analyst's "Fail (hit)" do. Don't soften it into a Rework row.

STEP 4: technically sound and lean, once changes 1 to 3 are made.
- One server-side page using the frozen step 3 record, access codes and no accounts, with a per-tester spend cap, is the simplest workable design.
- The £0.75 cap times 5 testers is £3.75, inside the £5 tranche. Expected cost: 5 testers × about 10 scenes × about $0.01 plus onboarding comes to under £1.
- The CEO's ask is about 2 hours per tester. That is heavy, but it is the cost of testing the journey hands-on.

COST: the worst case holds at exactly £100. The tranches are £5 + £20 + £20 (2Q) + £20 (second step 2) + £30 + £5 = £100, and the planned tranches total £60. If Noval is also bought, every-fallback spending reaches £108. The C12 rule (logged spend plus the next item over £100 means stop and ask) catches that before the step 3 or step 4 tranche. Under 0041, the CEO pack should say plainly that buying Noval leaves no room for every fallback inside £100.

ANALYST RULE ADAPTATIONS: all three are reasonable.
- 5 testers rather than 3.
- 8 to 10 scenes, with at least 6.
- Craft bar of half of at least 20 picks. Random picking reaches it about 9% of the time, which is acceptable as "clearly above chance".

File: C:\Users\darry\SaaSFactory\work\P-002\research\2026-12-04-poc-test-revision-4.md
