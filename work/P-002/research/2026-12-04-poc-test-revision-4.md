# P-002 proof of concept: scope and cost, revision 4 (after the CEO's ideation)

- **Owner:** Tech Lead. **Date:** 2026-12-04, time: set by Chief of Staff. **Status:** draft, not committed. **Checker:** Architect (owner of revision 3), then the Auditor before gate 2 is put again.
- **Amends** `research/2026-12-04-memory-coherence-feasibility.md` (revision 3, accepted). This is an addendum: anything not changed here stands as written there.
- **Sources:** the CEO's verbatim quotes in `brief.md` (15:49, 15:56, 15:59, 16:00). The Chief of Staff's summaries are treated as readings. Also the Business Case Analyst's `research/2026-12-04-criterion-1-rejudge.md` (not yet checked by the Auditor).
- **Process freeze (0042):** allowed under exception (c), named pipeline item P-002. `improvement-log.md` has no exceptions section, so it is recorded here.
- **Read in full:** `brief.md`, revision 3 (all 540 lines), `gate-2-pack.md`, `ceo-design-notes.md`, `criterion-1-rejudge.md`, `improvement-log.md`, the P-002 log since 14:22. **Not opened:** `opportunity.md`, `business-case.md`, `design-outlook.md`, `reviews/`.

## In plain English

The test still asks one question: can a budget AI write a whole novel that holds together and that people want to keep reading, for about £1 or less?

What's new:
- The reader starts from their own half-formed idea.
- The narrator suggests story moves and says why.
- The reader can go back and take another branch.
- Openings are tried in three genres.
- The blind read now also compares Narra with a book made in one go by an AI book app (Noval) and with a person steering an everyday chatbot, as well as PLOT.

The AI spend rises by about £3, to **£39 to £45**. The tranches (£5, £20, £30), the first ask (£25) and the £100 ceiling don't change. **One new CEO ask:** up to £8 to buy one Noval book, at step 3.

## 1. What stands, what changes, what is new

**Stands (revision 3, section 4.1; pass marks unchanged):**
- **Contradictions:** 0 major; 6 or fewer minor, no more than 2 in any 10 scenes.
- **Preview leaks:** 0 major.
- **Recall:** probes 9 of 10; returning characters 7 of 8; threads 5 of 6; traps 4 of 5.
- **Reload at scene 30:** 0 major errors.
- **Driver:** central in 3 to 12 of 60 scenes, once or more in scenes 41 to 60, never 3 in a row.
- **Opening:** average 8/10 or better, none below 7, calibrated blind readers, at least one of them a person.
- **"Keep reading?" (run 1):** "yes" on at least half.
- **Margins:** fewer contradictions than module 7, no more than the whole-novel baseline.
- **Speed:** first word within 3 seconds on 9 locks in 10.
- **AI cost:** **£1.06 or less per novel** (£1.25 if web-only).
- **Process:** steps 0 to 3; hidden script B and spare script C, written by a non-builder; the judge validated before its scores count; the freeze before B; the budget-tier narrator; kill signal over Rework over Pass; the 10-working-day hard stop.

**Changes:**
- **"Lock = canon" becomes "the path is canon"** (section 2).
- **Onboarding is now under test.** Each run starts from a script's seed, which the candidate's onboarding turns into the canon. All systems in a paired run share that canon, so only memory differs.
- **Openings are rated for the candidate and the outside comparisons only.** The baselines share the candidate's onboarding, so their openings add nothing.
- **R1 widened (section 1b):** "keep reading?" must be no lower than PLOT's **and Noval's**. The blind read drops module 7, which is a coherence yardstick only.
- **Cut to stay inside 10 days:** the optional hybrid variant and the stress mode (both "if time allows"). The editing pass, ebook and library are out, per the version split.

**New checks:**
- **Seed kept:** every seed element survives, uncontradicted, into the blurb and canon (100%).
- **A conversation, not a questionnaire:** 6 or fewer questions before the blurb (counted by code).
- **Clear enough to write from:** the canon has the lead's name, how others see them, a driver separate from the goal, the world and the tone (code check).
- **Branch switching** (section 2).
- **Craft suggestions** (section 3).
- **Openings:** 5 openings count towards the 8/10 rule (section 4).
- **For information only:** the blurb ("would you read this book?"), the craft pick rate and "keep as a book?" (section 1b).
- **New Rework rows:** "coherent, but craft suggestions weak" and "coherent, but going back breaks the story".

## 1b. Comparison set (Business Case Analyst input, with my view)

Every comparison uses script B's seed plus its answer sheet, so each gets the same information. The excerpts are taken at the same point through each book (scene 10, 30 and 60 of 60, or the same proportion).

| Comparison | What it is | How it counts | Cost | My view |
| --- | --- | --- | --- | --- |
| **PLOT** | AI story app, page by page, you pick or type | As before: R1 coherence and blind read | £0 (free pages) | Unchanged |
| **Noval** | Small app that writes a full AI book from your idea in one go, about $2.99 per 100 pages up to $9.99 for 500 | **Counts:** "keep reading?" no lower than Noval's. Losing is Rework, "not visibly better than rivals" (criterion 1). The judge scores its contradictions for information | **Up to £8**, one book of about 300 pages; needs the CEO's app store account | **Agree; the most important addition.** If a one-shot book reads as well, steering adds nothing readers notice. Caveat for the read: Narra's book is unedited (the editing pass is later). Nellie is the fallback, but it is subscription-priced |
| **DIY chatbot** | Script B's moves typed into a plain chat with a top general model, asking it for options and story suggestions as a reader would | **Information only**, run 1 | £0 (Claude plan) | **Partly disagree.** The whole-novel baseline already covers "an AI with the whole story". A real person's DIY attempt can't be reproduced in a fair, scripted way; an agent typing the moves is an approximation. Worth one run because it adds the top-model angle, but it is not a pass condition |
| **Craft pick rate** | At 5 option sets that include a craft move, the blind readers say which option they'd take | **Information only.** Picked at least 1 time in 3 counts as "picked" for criterion 1 | £0 | **Agree, as people's choices.** The scripted reader picks by rule, so it can't measure this |
| **"Keep as a book?"** | Asked at scene 60 of run 1, for every system | **Information only**; the sample is too small for a bar | £0 | **Agree**; it costs one question |

## 2. Going back down another branch: memory and coherence

The CEO said "if you want to go back and down a different branch then you can" (15:49) and "nothing this truly locked" (15:56). The test covers both moves, so nothing needs to go back to him:
- **Rewind:** go back to an earlier scene and choose differently.
- **Revive:** return to a limb you left earlier and carry on from it.

**Which canon applies:** only the path from the root to the current scene. That is the seed canon, the shared trunk up to the fork, and this limb's own scenes. Nothing from any other limb applies, even one read minutes ago.
- "Say your own" text belongs to the limb it was said on.
- A backstory revealed by a flashback on a limb is only established on that limb.
- On a revived limb, that limb's facts hold again, and the limb just left is the one that must not leak.

**Design direction:**
- Every record change is tagged with the scene it was made at. The live record is the sum of the changes along the current path. Revision 3 already keeps history, so this is cheap.
- Retrieval searches only the current path. This is the likeliest leak route.
- Baseline (a) carries the current path's text only.
- Module 7 restores the recap saved at the fork.
- The editing pass, which may also be part of "not truly locked", is later work.

**How the test proves it.** Four scripted switches, the same for every system:
1. **Rewind at scene 18 back to 14.** The abandoned limb plants at least 4 limb-only facts, including one major fact (a death or a lost key item) and one backstory reveal.
2. **Rewind at scene 38 back to 35.** That limb plants at least 3 limb-only facts.
3. **Revive at scene 50,** after a second fresh-process reload: 2 scenes on rewind 2's limb.
4. **Return** to the main tip and continue to scene 60.

A run makes about 69 scenes; the novel is the 60-scene main path.
- **Ledgers:** the judge keeps one fact ledger per path. A limb-only fact appearing elsewhere as if it happened is a **cross-branch leak**.
- **Switch probes:** an out-of-story probe after each switch.
- **Pass:** 0 major cross-branch leaks; all 4 switch probes free of major errors; no more cross-branch leaks than baseline (a).
- **Judge validation:** the judge must catch at least 4 of 5 cross-branch leaks planted in a transcript copy.
- **Rivals:** none is scored on branching; R1 uses the main path.

## 3. Craft suggestions: good story moves, and readery

The CEO's words: the narrator "needs to understand the rules of story writing, pacing, charzcter dev, locations, avoidiung macguffins, speach", offering as a branch "consider a flashback to Kyle's youth ... It will help frame why he's not prepared to back down" (15:56). So a craft move is one of the three options, with a short reason. Options carry a type flag, so the script can say "at scenes 12, 24 and 44, lock the craft option if offered, otherwise option 1 (logged)".

| Check | How | Pass mark |
| --- | --- | --- |
| Offered, not overdone | Counted by code | 6 or more per novel; at most 1 per option set |
| A good story move | Every craft option in run 1 of B, rated blind 1 to 5 by a calibrated non-builder reader. Rubric: the CEO's list (pacing, character, place, dialogue, no dead-end plot devices) and grounded in what has happened | at least 70% rated 4 or 5 |
| Delivered | For each craft move taken, the judge checks that the next 3 scenes do what the reason promised | at least 2 of 3 |
| Readery, not writery | (a) Code checks reader-visible text against a fixed list of craft terms (inciting incident, act two, beat, arc, MacGuffin, POV and others); plain words like "flashback" are allowed. (b) Readers answer: "a story choice, or a writing lesson?" | (a) 0 hits; (b) at least 80% "story choice" |
| Driver | Driver scenes that came from craft moves count towards the 12-scene ceiling | Stops the "his dad every scene" loop |

The CEO is offered a place as a rater; he isn't required. If craft fails and coherence passes, the likely fix is to write craft options on a quality model (about 16p a novel), which still fits inside £1.06.

## 4. The scripted test reader: seed and genres

**Yes, it needs a seed:** 2 to 4 deliberately incomplete sentences, plus an onboarding answer sheet. A cheap-model stand-in answers Narra's questions from the sheet only, or says "you decide". The author is not the builder and writes these in step 0.

| Script | Genre (from the CEO's examples) | Seed type | Role |
| --- | --- | --- | --- |
| A | Romance ("fall in love this summer with the stable boy") | Plot | Tuning |
| B | Thriller or action (Kyle, Reacher) | Character | Hidden, scored, and used for all comparisons |
| C | Epic fantasy (Frodo) | World | Spare, held like B |

- **Two opening-only seeds** (fantasy and romance) are held like B, so the 8/10 rule covers 5 openings across 3 genres for a few pence.
- B is in a genre the builder didn't tune on, which tests "any genre".
- Romance is kept non-explicit.
- Revision 3's planted counts are unchanged; limb-only plants are extra.

## 5. Cost

**Per novel (product, budget tier):**
- Onboarding, the blurb and craft reasons add under 1p.
- With the 9 extra branch scenes: **about £0.52** (was £0.48).
- The £1.06 pass mark now also counts onboarding and abandoned-branch scenes.

**Test spend:**
- Runs and judging grow about 15%.
- Two retry allowances are trimmed so the tranches hold.
- Step 3 adds the judge scoring Noval and the DIY run (about £2).
- The Noval book is bought on the CEO's app store account. It is not an AI-account cost.

| Step | Rev. 3 expected | Rev. 4 expected | Tranche | Exit test, stop / fix / continue (otherwise as revision 3) |
| --- | --- | --- | --- | --- |
| 0 Build | £0 | £0 | £0 | Seeds, answer sheets, switch events, limb plants, craft-lock rules and the jargon list written. The stand-in harness replays a rewind and a revive with no leak. QA checks Noval's and PLOT's terms. The DIY run is done on the plan at £0, by QA, during step 2 |
| 1 Smoke | £3 to £5 | £3.50 to £5 | £5 | Plus one rewind and one revive with 0 leaks. **Retries 3 → 2** at the top of the range |
| 2 Rehearsal (A) | £13 to £17 | £13 to £18 | £20 | Every new check included. **Tuning rounds 15 → 12** |
| 3 Scored (B) | about £20 | about £24 | £30 | No fixing. Includes Noval and DIY scoring |
| Noval book (new) | — | up to £8 | up to £8 | Bought only when step 3 is released |
| **Planned path** | **£36 to £42** | **£39 to £45 AI, plus up to £8** | **£55 + £8** | |
| 2Q (if needed) | £16 to £18 | £17 to £18 | £20 | Tuning rounds 3 → 2 |
| Worst case / ceiling | £95 / £100 | £95 AI / £100 | | If every fallback has been used, the Noval purchase would cross £100. In that case the team stops and reports to the CEO before buying it |

**Plainly:**
- The AI spend moves up by about £3. The tranches, the first £25 ask, the account limits for the CEO's laptop task (£10 and £15) and the £100 ceiling don't change.
- The only new money is the Noval book (up to £8).
- Step 2's narrator share is about £8.50, inside £10.
- **Time:** about 1 to 2 more agent days. The DIY run is QA time, in parallel. The cuts in section 1 keep the estimate inside the 10-day hard stop, but with less room.

## 6. CEO decisions

**One new ask, which goes with the step 3 release (not now):**

> **Buy one Noval book (up to £8) to compare against Narra in the blind read?**
> **Recommendation:** yes. It is the cheapest way to learn whether steering beats a book made in one go, which decides kill criterion 1.
> **Laptop task:** a purchase on his phone's app store, with step-by-step instructions from the team.
> **Cost of waiting:** none until step 3. Without it, criterion 1 rests on PLOT alone, which the Analyst shows is no longer enough.

The gate 2 decisions are unchanged (£25 first, adults only). Notes for gate 3, not asks:
- Romance raises the explicit-content question, which bears on kill criterion 4.
- The shared library is a form of sharing, which also touches criterion 4.

Gate 2 can be put again once the Architect has checked this note and the Auditor has checked the criterion 1 re-judgement.
