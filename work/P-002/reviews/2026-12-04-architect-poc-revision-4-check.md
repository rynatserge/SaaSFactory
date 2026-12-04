# Architect check: P-002 proof-of-concept test revision 4

Filed word for word by the Chief of Staff, 2026-12-04 16:11. The Architect was asked to check, not edit.

---

VERDICT: ACCEPTED WITH CHANGES (3 blocking, 12 non-blocking)

Checked by the Architect, as owner of revision 3. I read all of these in full: revision 4; the brief from "## Ideation session" to the end; the criterion 1 re-judgement; decision 0041. From revision 3 I read sections 4.2 and 5.1 to 5.4 in full and grep-checked its tranche and ceiling lines. I also grep-checked ceo-design-notes.md for the source of "questionnaire". I edited no files.

1. FAITHFULNESS
Mostly faithful. Seed (character/plot/world), "point of clarity", the three genres, craft rules, the Kyle flashback, going back down a branch, editing pass/ebook/library put later, and the ebook as a paid feature are all reflected. Nothing material has been invented. The romance non-explicit rule, the 6-question cap and the blurb are team choices or come from earlier notes, and they are reasonable. Gaps:
- C1 (BLOCKING, section 1 and section 4). "In the style of your favourite authors" (15:49) has been dropped without comment. Either add it as information only (the answer sheet names a favourite author, and readers say whether the opening reads in that style), or list it as out of scope for the proof of concept with a reason. One line either way.
- C2 (non-blocking, section 2, line 68 "so nothing needs to go back to him"). In context, the CEO's "nothing this truly locked" was illustrated by craft branches and the editing pass, not by rewind. Replace the line with a stated assumption: editing an earlier scene in place belongs to the editing pass and is out of the proof of concept. Rewind and revive are the team's reading.

2. TECHNICAL SOUNDNESS
The path-is-canon model is right. Tagging each record change with its scene and summing the changes along the ancestor path is cheap, given revision 3 keeps history. The 69-scene arithmetic checks out (4+3+2 extra scenes). Fixes:
- C3 (BLOCKING, section 2, switches 1 and 2). As written, "0 major cross-branch leaks" can pass without testing anything. Each limb-only fact must concern a character, item or place that comes back on the main path within the next 10 scenes, so that a leak has a chance to show. Each switch probe must ask directly about a limb-only fact (for example, "Is X alive?").
- C4 (BLOCKING, section 4 table, script B "(Kyle, Reacher)"). Script B's seed must not be the CEO's Kyle example. It sits in the brief the builder has read, and the brief also gives the matching craft move, so the hidden script would no longer be hidden. Say the brackets name the genre only.
- C5 (non-blocking, section 2 "Design direction"). Retrieval is not the only route for leaks. Revision 3's summaries every 5 scenes, pre-made teasers, the recent-scenes window and the prompt cache also need to be limited to the current path or thrown away at a switch. Module 7 should restore the recap at the tip being resumed (which matters for revive), not only at the fork.
- C6 (non-blocking, section 2 judge validation). Add a false-alarm check: plant at least 5 shared-trunk facts, and the judge may wrongly flag at most 1 as a leak.
- C7 (non-blocking, section 3 "Craft pick rate"). With 3 options, "picked at least 1 time in 3" is exactly what random picking gives. Report the rate against chance, and count it as "picked" only if it is clearly above 1 in 3.
- C8 (non-blocking, section 3). "Delivered, at least 2 of 3" is unclear: 2 of the 3 craft moves taken, or 2 of the 3 following scenes? Say which. For "a good story move", say what context the rater gets, because they cannot read up to 60 scenes per option. I suggest the previous 2 scenes plus the canon card.
- C9 (non-blocking, section 1, Openings). Name the 5 openings. If the tuned script A is one of them, the result is biased.
The other craft and onboarding checks are measurable: type flags, a fixed list of craft terms, field presence and seed elements listed by the seed author in step 0.

3. COST AND STAGING (0041)
The arithmetic mostly holds: 69/60 = 1.15 times the scenes; about £0.52 per novel; even with the 16p craft fallback it stays under £1.06; worst case 5+20+20+20+30 = £95.
- C10 (non-blocking, section 5 "Plainly", step 2 narrator line). Revision 3 gives step 2's narrator account £9, not £10 (£10 is steps 1 and 2 together). The real margin is about £0.50, so say so. Also, step 3's slack drops from about £10 to about £6.
- C11 (non-blocking, section 5, step 1 row). Revision 3 said "up to 3 attempts". Write "attempts 3 → 2", not "retries 3 → 2".
- C12 (non-blocking, worst-case row). Base the stop-and-ask on actual logged spend plus £8 being over £100, not on the sum of the tranches. Make the "if needed: second step 2 tranche" row explicit, because the £95 depends on it.
- C13 (non-blocking, step 0 exit). QA should confirm Noval is in the UK App Store and check the UK price for about 300 pages. UK prices for the $9.99 tier are often £9.99, so the £8 is unverified. If it is over £8, use a smaller page tier and compare at the same proportion of the book. The CEO types script B's seed into his phone, so he must not be a blind "keep reading?" reader (being a craft-only rater is fine). Strip formatting so Noval's book can't be recognised. Say which Narra run is compared (run 1 of B).

4. LEANNESS
Nothing has to be cut for the evidence to hold, because the new items are pennies each. Time is the real risk ("less room" inside 10 days).
- C14 (non-blocking, section 5 "Time"). Set the cut order in advance if days run short: first the DIY run, then the two opening-only seeds, then "keep as a book?". Never cut the switch tests or the Noval comparison.

5. THE TECH LEAD'S DISAGREEMENT ON THE DIY CHATBOT
Reasonable. The Analyst's own conditions for flipping criterion 1 name only PLOT and the one-shot book maker. A scripted agent typing moves into a chat is not a real reader doing it themselves, and baseline (a) already covers "the whole story in context".
- C15 (non-blocking, section 1b DIY row). Set in advance what happens if the DIY run reads clearly better than Narra: it is reported to the CEO as evidence against criterion 1, even though it is not a pass condition. Chatbots are the most-used substitute (64% of UK adults). Keep the DIY transcript hidden, like script B.

DECISION FOR THE CEO: none new from this check. The Noval ask stays with the step 3 release, as the Tech Lead proposes.

RULE FRICTION FOR THE IMPROVEMENT LOG: verbatim quotes are tagged with times, but the "download to kindle etc" quote appears only inside a summary (brief line 72), not as its own verbatim block. Every CEO quote should have its own block so checkers can trace it.

File: C:\Users\darry\SaaSFactory\work\P-002\research\2026-12-04-poc-test-revision-4.md
