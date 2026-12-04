# Auditor final check before gate 2 is put again: P-002

Filed word for word by the Chief of Staff, 2026-12-04 16:21. The Auditor can't write files.

---

READY WITH CHANGES: 4 blocking, 7 not blocking. The pack can go to Ryn once the Tech Lead makes the blocking changes in one combined pass. After that I need to re-read only sections 1b and 4b of revision 4.1, not do a full re-check.

What I read in full: criterion-1-rejudge.md (revision 2), poc-test-revision-4.md (revision 4.1), brief.md, gate-2-pack.md, my earlier check, the Architect's check of revision 4 and re-check of 4.1, brain/team-vs-solo.md, the last 25 lines of log.md. Searched only: decisions 0037/0041/0042/0046/0047 in log.md, the P-002 rows of improvement-log.md, the PLOT lines of opportunity.md, the P-002 line of ideas-pipeline.md. What I re-ran: the tranche sums, and I opened arXiv 2606.22748 and NBER w34255 (both exist; the titles, authors and dates match what the Analyst cited).

EARLIER BLOCKERS: 1 (PLOT difference overstated) is resolved: the difference is restated, the lean is dropped, and brief.md line 74 is marked. 3 (no pass mark against chatbots) is resolved: chatbots now count in the journey part and the book part. 2 (one rule) is only partly resolved; see change 1.

1. BLOCKING. The two documents still give different numbers. The re-judgement says at least 3 testers, about 10 scenes and a 1-in-3 craft bar, and its "Differences from revision 4" still says it "keeps the 1-in-3 craft bar". Revision 4.1 section 1b says at least 5 testers, 6 to 10 scenes, and craft picked in half of at least 20 picks. 4.1's numbers are better. Fix: the Analyst records agreement in one line, the re-judgement's rule is marked "superseded by revision 4.1 section 1b", and the pack quotes 1b only.
2. BLOCKING (bias towards a pass). With 5 testers and a forced choice, "won" means 3 to 2, and "level" can't happen. If testers have no real preference, Narra still gets 3 or more votes half the time. On top of that, the test can't be blind and the testers are people Ryn knows. The Architect only asks that a 3-to-2 be "reported as directional", but the rule still counts it as a pass. Fix: "won" means 4 or 5 of 5 (19% by chance alone). A 3-to-2 either way is "level", which counts as a hit, and Ryn can still overrule (0037). If the team keeps 3-to-2, the pack must say plainly: "criterion 1 can pass on 3 people out of 5".
3. BLOCKING. The Architect's re-check blockers 1 (not enough craft option sets) and 2 (tester protocol) are still open; I agree with both. One addition: the Architect's "the team, not the CEO, invites testers" clashes with 4.1's "no names or emails enter our systems; the CEO keeps the code-to-person link". Fix: the team writes the invitation and the notice; Ryn forwards them with a code; the question is asked inside the page. No contact details reach the team.
4. BLOCKING. The new Rework row "coherent, but no clear reason to choose Narra" turns a kill-criterion hit into a Rework. The Architect raised this (change 8) but marked it not blocking. Since only Ryn decides a kill, the hit must reach him labelled as "kill criterion 1 hit".
5. Not blocking. The Analyst's use of the studies is fair, and "mixed, weak" stands. Three framing fixes:
   (a) Ryn's hypothesis is about how many *people* try this. The NBER 1.4% and 0.4% are shares of *messages*. Say that no study counts people, and that at ChatGPT's scale even 1% of messages is a lot, so he is probably right in absolute numbers.
   (b) WildChat is a free chatbot with no login and no names. That inflates both the fiction share ("over a third") and the explicit share (27%). Say so for both figures.
   (c) The arXiv abstract describes a "solipsistic reader-writer, who both generates and consumes fiction within a closed conversational loop". That is close to Narra's own idea and should be quoted.
   Also say: if Ryn is right, that is evidence of demand, and it also makes chatbots the strongest rival.
6. Not blocking (a limit that works against Narra). An 8-to-10-scene journey can't show coherence across a whole book, which is where Ryn's own chatbot trials fell apart, and chatbots are at their best over short stretches. Say this in the pack. The scripted chatbot run covers the full length.
7. Not blocking (privacy). I agree with the Architect's changes 3 to 5: database tables with no outside access, a 90-day outer limit on deletion, checking the AI provider's terms, and Vercel's free plan being for non-commercial use only. Add to the tester notice: who holds the data, that it rests on consent, and how to withdraw. Ryn approves the notice wording, because it touches personal data and legal terms. Standard 10 (no Recite Me or client-business people) is covered.
8. Not blocking (spend). This complies with 0041 and the £0 agent limit: all AI runs on Ryn's accounts with hard limits, and the first ask stays £25. Correct the figures: planned spend is £41.50 to £48 on AI plus up to £8 for Noval. The worst case is £108 if Noval is bought and every fallback is used; the stop-and-ask rule catches that. Hosting must cost £0, or it becomes a separate ask.
9. Not blocking (asks). The constitution allows at most 3 asks per brief. At gate 2, ask only for: go/kill/rework with the £25, and adults only. The testers with their data notice (before step 4) and Noval (with the step 3 release) are named as coming later, not asked now. Ryn should also know that criterion 1 will now be settled at gate 3, while 0037 says his right to overrule applies "at gate 2".
10. Not blocking (leanness). Cut:
   - the information-only items (favourite-author style, the blurb question, "keep as a book?");
   - Noval from the "never cut" list (it is now an outcome-only rival, and Ryn only "may buy");
   - craft "picked" from the criterion 1 rule (it tests a feature, not a reason to choose Narra over rivals, and it already has a Rework row).
   Adopt the Architect's change 6: step 4 runs only if step 3 isn't a coherence kill. Keep: coherence, cost, the branch-switch tests, PLOT, the scripted chatbot run and the journey test.
   On team versus solo: this test has been through four check rounds today and carries about 30 pass marks, but only about 10 bear on kill criteria 1 and 3 and on coherence. The pack should show Ryn only those.
11. Not blocking (records).
   - ideas-pipeline.md still describes P-002 as the old game ("player ... typing what their character does").
   - 4.1's header says "not committed", but it is committed (9940a19).
   - The 0042 freeze exception is recorded inside 4.1, not in the improvement log as 0042 requires.
   - brief.md line 99 says "to be checked"; point it to the re-judgement.

WHAT THE REWRITTEN gate-2-pack.md MUST SAY:
- A header saying it replaces the 14:58 pack, with the date, who checked it, and how much each person read.
- What Narra is, in Ryn's words (15:49, 15:56, 16:11): the journey is the product; the ebook is a paid outcome; the library comes later; the version split. Remove "airport thriller", previewing a branch, and the look-back-only tree.
- The rivals, one plain line each: general chatbots are the closest (64% of UK adults, Ofcom), then PLOT, Noval, Nellie and Sudowrite. Mark the new app claims as unverified.
- The differences from rivals: a planned arc, craft suggestions, going back and an edited ebook, all unproven. Also what he traded away for them.
- The kill criteria:
  - 1: unclear, no lean; settled at gate 3 by the section 1b rule, in plain English, including the 3-of-5 point.
  - 2: not hit.
  - 3: not hit on the budget model (about 52p of AI per novel); hit on the premium model.
  - 4: not hit if adults only. Note the romance and explicit-content shares.
- Demand: mixed and weak. His hypothesis is probably right in numbers, but the use is concentrated in heavy users, fanfiction and explicit content, nothing shows people would pay, and it makes chatbots the strongest rival.
- The test in plain English: coherence across a whole book, going back, craft suggestions, the reader's own seed, and 5 outside adults doing the journey.
- Money: steps 0 to 4 with their tranches; planned £41.50 to £48 plus up to £8 for Noval; first ask £25; ceiling £100; worst case £108 triggers a stop-and-ask; hosting at £0.
- Time: 10 days for steps 0 to 3, plus 4 days for step 4; time spent waiting for testers is reported separately.
- One line on tester privacy.
- Decisions now: gate 2 go/kill/rework; Decision 1 (£25 plus the laptop task); Decision 2 (adults only, default yes). Coming later, not asked now: the testers and their data notice; Noval.
- Gate 3 notes: writing in named authors' styles, romance and explicit content, the library.
- Remove: "leaning hit", "PLOT decides it", "better than PLOT in a blind read", "48p", and the question about how much a preview shows.
- Sources, with revision numbers.

Files: C:\Users\darry\SaaSFactory\work\P-002\research\2026-12-04-criterion-1-rejudge.md, C:\Users\darry\SaaSFactory\work\P-002\research\2026-12-04-poc-test-revision-4.md, C:\Users\darry\SaaSFactory\work\P-002\reviews\2026-12-04-architect-poc-revision-4-1-recheck.md, C:\Users\darry\SaaSFactory\work\P-002\gate-2-pack.md, C:\Users\darry\SaaSFactory\work\P-002\brief.md, C:\Users\darry\SaaSFactory\brain\ideas-pipeline.md
