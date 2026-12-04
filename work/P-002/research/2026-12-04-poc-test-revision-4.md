# P-002 proof of concept: scope and cost, revision 4.1 (after the CEO's ideation)

- **Owner:** Tech Lead. **Date:** 2026-12-04, time: set by Chief of Staff. **Status:** draft, not committed. **Checkers:** Architect (re-check of this revision), Auditor before gate 2 is put again.
- **Amends** `research/2026-12-04-memory-coherence-feasibility.md` (revision 3, accepted). This is an addendum: anything not changed here stands as written there.
- **Process freeze (0042):** allowed under exception (c), named pipeline item P-002. `improvement-log.md` has no exceptions section, so it is recorded here.
- **Read in full:** `brief.md` (to the 16:11 entry), revision 3, `gate-2-pack.md`, `ceo-design-notes.md`, `criterion-1-rejudge.md` (revision 2), `reviews/2026-12-04-architect-poc-revision-4-check.md`, `improvement-log.md`, the P-002 log since 14:22. **Not opened:** `opportunity.md`, `business-case.md`, `design-outlook.md`, other reviews.

> **Revision 4.1** applies:
> - **The Architect's check:** all 3 blocking changes (C1, C3, C4) and all 12 non-blocking ones, with two adjustments. On C2, rewind and revive are the CEO's own words (15:49), not the team's reading. On C14, the chatbot run is no longer cut first, because it now counts.
> - **The CEO at 16:11:** "the joy is in the journey ... The ebook is an outcome." A hands-on journey test is added (step 4).
> - **The Business Case Analyst's single criterion 1 rule:** adopted with three adaptations (section 1b).
> - **Whether the proof of concept can host outside testers:** yes (section 4b).

## In plain English

The test still asks whether a budget AI can write a whole novel that holds together and that people want to keep reading, for about £1 or less. Since the CEO's ideation it also tests:
- the reader's own half-formed idea;
- the narrator's story suggestions;
- going back down another branch;
- **the journey itself:** at least 5 outside testers each steer Narra and an everyday AI chatbot from their own idea, then say which they'd rather keep going with.

**Cost:**
- The AI spend rises to about **£40 to £47** (was £36 to £42).
- A new step 4 for the journey test adds a **£5** tranche.
- The first ask (£25) and the £100 ceiling don't change.
- **CEO asks:** who the testers are, with the data rule (needed before step 4), and the Noval book (up to £8, at step 3; he "may buy").

## 1. What stands, what changes, what is new

**Stands (revision 3, section 4.1; pass marks unchanged):**
- **Contradictions:** 0 major; 6 or fewer minor, no more than 2 in any 10 scenes.
- **Preview leaks:** 0 major.
- **Recall:** probes 9 of 10; returning characters 7 of 8; threads 5 of 6; traps 4 of 5.
- **Reload at scene 30:** 0 major errors.
- **Driver:** central in 3 to 12 of 60 scenes, once or more in scenes 41 to 60, never 3 in a row.
- **Opening:** average 8/10 or better, none below 7, calibrated blind readers, at least one of them a person.
- **"Keep reading?" (run 1):** "yes" on at least half, and no fewer than baseline (a).
- **Margins:** fewer contradictions than module 7; no more than baseline (a).
- **R1:** fewer contradictions than PLOT.
- **Speed:** first word within 3 seconds on 9 locks in 10.
- **AI cost:** **£1.06 or less per novel** (£1.25 if web-only).
- **Process:** steps 0 to 3; hidden scripts B and C, written by a non-builder; the judge validated first; the freeze before B; the budget narrator; kill signal over Rework over Pass.

**Changes:**
- **"Lock = canon" becomes "the path is canon"** (section 2).
- **Onboarding is under test.** Each run starts from a script's seed, and the candidate's onboarding turns it into the canon, which all systems in a paired run share.
- **Openings are rated for the candidate and the outside comparisons only.** The baselines share the candidate's onboarding.
- **"Keep reading?" against outside comparisons now follows the criterion 1 rule** (section 1b).
- **Cut to fit the time:** the optional hybrid variant and the stress mode. The editing pass, ebook and library are out, per the version split.

**New checks:**
- **Seed kept:** 100% of the seed's elements (listed by the seed author in step 0) survive, uncontradicted, into the blurb and canon.
- **A conversation, not a questionnaire:** 6 or fewer questions before the blurb (code).
- **Clear enough to write from:** the canon has the lead's name, how others see them, a driver separate from the goal, the world and the tone (code).
- **Branch switching** (section 2); **craft suggestions** (section 3); **5 named openings** (section 4); **the journey test** (sections 1b and 4b).
- **For information only:**
  - *Favourite author's style (C1).* Each answer sheet names a favourite author ("in the style of your favourite authors", 15:49), and readers say whether the opening reads in that style (yes, partly or no). Style matching is a product feature; how it is marketed is for gate 3.
  - The blurb ("would you read this book?").
  - "Keep as a book?" at scene 60.
- **New Rework rows:**
  - "coherent, but craft suggestions weak";
  - "coherent, but going back breaks the story";
  - **"coherent, but no clear reason to choose Narra"** (criterion 1 hit; the CEO decides).

## 1b. Criterion 1 rule (Business Case Analyst's, adapted) and the comparison set

The criterion 1 verdict is reported at gate 3 next to the proof-of-concept result. A coherence failure stays under the existing kill signal. **Criterion 1 is not hit only if Narra wins the journey, its craft suggestions are picked, and it isn't behind on the book.**

1. **Journey (main test; step 4).** At least **5** outside testers each bring their own seed. Each steers Narra and a general chatbot of their choice for **about 8 to 10 scenes each (at least 6)**, alternating which comes first, then answers **"Which would you rather keep going with?"** plus one optional line on why.
   - **Won:** a majority choose Narra. **Lost:** a majority choose the chatbot. **Level:** anything else.
   - The CEO may take part, but he isn't counted.
2. **Craft is picked clearly above chance (C7).** Blind readers choose from 10 fixed option sets taken from run 1 of B. Each set has one craft option, in a random position. **Met:** the craft option is picked in at least half of at least 20 picks (chance is 1 in 3). The testers' own craft picks in step 4 are reported.
3. **Book (blind read, run 1 of script B, same seed, same points in the book; C13).** On "keep reading?", Narra is **not behind** PLOT, the scripted chatbot run or the Noval book (if bought). "Behind" means lower by more than one reader's answer.

**Outcome:**
- **Not hit:** 1 won, 2 met and 3 met.
- **Hit:** 1 lost, or 3 behind any comparison.
- **Tie, counted as a hit:** 1 level or 2 missed. "No clear reason" means a tie is a hit. The CEO keeps his right to overrule (0037).

**Adaptations, and why:**
- **5 testers, not 3.** With 3, a 2-to-1 split counts as "won", which is too thin a signal.
- **About 8 to 10 scenes, not about 10.** A scene is about 6 minutes' reading, so each tester gives about 2 hours.
- **Craft bar "half or more of at least 20 picks", not "1 in 3".** As the Architect says (C7), 1 in 3 is what random picking gives.

**Comparisons:**

| Comparison | Counts towards | Cost | Notes |
| --- | --- | --- | --- |
| PLOT (AI story app, page by page) | R1 coherence; book part | £0 (free pages) | QA checks its terms in step 0 |
| Scripted chatbot run (script B's moves typed into a plain chat with a top model) | Book part | £0 (Claude plan), QA | **Now counts** (the CEO, 16:11: chatbots are the closest substitute). Its transcript is held hidden like B (C15). I still think it is an approximation; the real chatbot test is the journey |
| Noval (an app that writes a whole AI book from your idea in one go) | Book part | Up to £8, if the CEO buys | C13: QA confirms in step 0 that it is in the UK App Store and the UK price for about 300 pages. If over £8, use a smaller page tier and compare at the same proportion through the book. Formatting is stripped. The CEO types the seed, so he isn't a blind "keep reading?" reader (he may still rate craft). If not bought, the book part is flagged as weaker |
| Testers' own chatbots | Journey part | £0 (their own accounts) | We don't collect their chatbot transcripts |

Caveat for every read: Narra's book is unedited, because the editing pass comes later.

## 2. Going back down another branch

The CEO's words: "if you want to go back and down a different branch then you can" (15:49). So **rewind** (go back to an earlier scene and choose differently) and **revive** (return to a limb you left and carry on from it) are both his. **Stated assumption (C2):** editing an earlier scene in place belongs to the editing pass and is out of the proof of concept.

**Which canon applies:** only the path from the root to the current scene. That is the seed canon, the shared trunk up to the fork, and this limb's own scenes.
- "Say your own" text and flashback reveals belong to the limb they happened on.
- On a revived limb, that limb's facts hold again, and the limb just left is the one that must not leak.

**Design direction (C5):** every record change is tagged with its scene, and the live record is the sum along the current path. Every route by which text reaches the narrator is limited to the current path or thrown away at a switch:
- retrieval;
- summaries every 5 scenes;
- pre-made teasers;
- the recent-scenes window;
- the prompt cache.

Baseline (a) carries the current path only. Module 7 restores the recap saved at the scene being resumed: the fork on a rewind, the limb's tip on a revive.

**Test (the same moves for every system; a run makes about 69 scenes; the novel is the 60-scene main path):**

| Switch | What happens |
| --- | --- |
| 1. Rewind at scene 18 back to 14 | The limb plants at least 4 limb-only facts, including one major fact and one backstory reveal |
| 2. Rewind at scene 38 back to 35 | The limb plants at least 3 limb-only facts |
| 3. Revive at scene 50 | After a second fresh-process reload, play 2 scenes on limb 2 |
| 4. Return | Back to the main tip, then continue to scene 60 |

- **Leaks must have a chance to show (C3):** every limb-only fact concerns a character, item or place that **comes back on the main path within the next 10 scenes**. Each switch probe **asks directly about a limb-only fact** (for example, "Is X alive?").
- **Pass:** 0 major cross-branch leaks; all 4 switch probes free of major errors; no more cross-branch leaks than baseline (a).
- **Judge validation:**
  - catch at least 4 of 5 planted cross-branch leaks;
  - **false alarms (C6):** of at least 5 planted shared-trunk facts, wrongly flag no more than 1 as a leak.
- **Rivals:** none is scored on branching.

## 3. Craft suggestions

The CEO's words: the narrator "needs to understand the rules of story writing, pacing, charzcter dev, locations, avoidiung macguffins, speach", offering as a branch "consider a flashback to Kyle's youth ... It will help frame why he's not prepared to back down" (15:56).

Options carry a type flag. The script locks the craft option at scenes 12, 24 and 44 if one is offered, otherwise option 1 (logged).

| Check | How | Pass mark |
| --- | --- | --- |
| Offered, not overdone | Code | 6 or more per novel; at most 1 per option set |
| A good story move | Every craft option in run 1 of B, rated blind 1 to 5 by a calibrated non-builder. **Context given (C8):** the previous 2 scenes plus the canon card. Rubric: the CEO's list, and grounded in what has happened | at least 70% rated 4 or 5 |
| Delivered (C8) | For each of the **3 craft moves the script takes**, the judge checks that the next 3 scenes do what the reason promised | at least 2 of the 3 moves |
| Readery, not writery | (a) Code checks reader-visible text against a fixed list of craft terms ("flashback" is allowed). (b) Readers answer: "a story choice, or a writing lesson?" | (a) 0 hits; (b) at least 80% "story choice" |
| Picked | Criterion 1 rule, part 2 | at least half of at least 20 picks |
| Driver | Driver scenes that came from craft moves count towards the 12-scene ceiling | — |

Fallback if craft fails and coherence passes: write craft options on a quality model (about 16p a novel), which still fits inside £1.06.

## 4. Seeds and genres for the scripted reader

**Each script now needs a seed:** 2 to 4 deliberately incomplete sentences, plus an onboarding answer sheet that names a favourite author. A cheap-model stand-in answers from the sheet only, or says "you decide". These are written in step 0 by the non-builder author.

| Script | Genre (the brackets name genres only) | Seed type | Role |
| --- | --- | --- | --- |
| A | Romance | Plot | Tuning |
| B | Thriller or action | Character | Hidden, scored; all book comparisons |
| C | Epic fantasy | World | Spare, held like B |

- **C4:** no script may reuse the CEO's examples (Kyle, the stable boy, Frodo, Reacher). They are in the brief the builder has read, along with a matching craft move. The author writes new seeds.
- **The 5 openings (C9):** the first opening from each of B's runs 1, 2 and 3, plus one each from two opening-only seeds (fantasy and romance). Those two seeds are held like B. Script A is never rated.
- Romance is kept non-explicit. Revision 3's planted counts are unchanged; limb-only plants are extra.

## 4b. Can the proof of concept host outside testers hands-on? Yes, as a separate step 4

**What it needs (team decisions, the how):**
- **A plain web page:** onboarding chat, the reading view, 3 options plus "say your own", and a "go back" list. It runs from the frozen record of step 3, so testers see the scored design.
- **No accounts:** each tester gets a one-time access code. It is not public. All AI calls are made on the server, and the harness caps spend at about £0.75 per tester.
- **Accessibility:** the page meets WCAG 2.2 AA (standard 6). It is one page, so this is cheap.
- **Checks before any tester touches it:** QA tests and a Security check. Nothing goes live untested.
- **Hosting:** a private preview link. **DevOps must confirm that our free hosting and database tiers allow this within their terms.** If they don't, that becomes a spend ask, not something we assume.

**Personal data (UK GDPR, standard 5; least needed):**
- **What we keep:** each tester's access code, their seed, their Narra session and their answers. No names, emails or chatbot transcripts enter our systems; the CEO keeps the code-to-person link himself.
- **What testers are told, in a short plain-English notice they consent to:** they are 18 or over; they shouldn't put real people's details in a seed; their sessions go to the AI provider (the provider is listed).
- **Deletion:** everything is deleted within 30 days of the gate 3 report.
- **Separation:** each tester's data is kept apart at database level (0010).
- **Constitution limits:** no one is recruited through, and no data goes near, Recite Me or any client business (standard 10).

**Time and cost:**
- About **3 to 4 agent days**: the page 2 days, QA and Security 1, running and collating 1.
- **Its own 4-day hard stop.** Days spent waiting for testers are reported separately, like CEO wait days.
- **AI cost:** about £1. **Tranche £5**.
- **If it isn't done:** the journey test moves to the clickable prototype after gate 3, and criterion 1 can only be part-settled at gate 3. I recommend doing it in the proof of concept, because the CEO says the journey is the product.

## 5. Cost

**Per novel (product, budget tier):** about **£0.52** (was £0.48), including onboarding and 9 extra branch scenes. The pass mark stays £1.06.

| Step | Rev. 3 expected | Rev. 4.1 expected | Tranche | Exit test, stop / fix / continue (otherwise as revision 3) |
| --- | --- | --- | --- | --- |
| 0 Build | £0 | £0 | £0 | Seeds, answer sheets, switch events, limb plants, craft-lock rules and the term list written. A stand-in rewind and revive replayed with no leak. PLOT's and Noval's terms checked, and Noval's UK price. Free-tier hosting confirmed |
| 1 Smoke | £3 to £5 | £3.50 to £5 | £5 | Plus one rewind and one revive, 0 leaks. **Attempts 3 → 2** (C11) |
| 2 Rehearsal (A) | £13 to £17 | £13 to £18 | £20 | Every new check included; tuning rounds 15 → 12. The scripted chatbot run is done by QA in parallel, at £0 |
| 3 Scored (B) | about £20 | about £24 | £30 | No fixing. Includes scoring of the chatbot run and Noval. Slack is now about £6 (was about £10; C10) |
| Noval book | — | up to £8 | if the CEO buys | Bought only with the step 3 release |
| 4 Journey (new) | — | about £1 | £5 | The page passes QA and Security; at least 5 testers complete it; stop at the 4-day limit and report what was gathered |
| **Planned path** | **£36 to £42** | **£40 to £47 AI, plus up to £8** | **£60 + £8** | |
| If needed: 2Q | £16 to £18 | £17 to £18 | £20 | Only if step 2 fails; tuning rounds 3 → 2 |
| If needed: a second step 2 (C12) | £13 to £17 | £13 to £18 | £20 | Only if step 2 fails and the CEO chooses to continue |

- **Worst case:** £100 if every AI tranche is spent (was £95), exactly at the ceiling.
- **Stop-and-ask rule (C12):** before any purchase or tranche, if logged spend plus that item is over £100, the team stops and asks the CEO.
- **Accounts (C10):** step 2's narrator account share is £9, and expected use is about £8.50, so the margin is about £0.50. The CEO's account limits for the first tranche (£10 and £15) are unchanged.
- **Time:** steps 0 to 3 are about 1 to 2 days more than before, inside the 10-day hard stop with less room. Step 4 has its own 4 days.
- **Cut order if days run short (C14, adjusted):** first the two opening-only seeds, then "keep as a book?", then the favourite-author-style question. Never cut: the switch tests, the scripted chatbot run, Noval, or the journey test.

## 6. CEO decisions (what and whether only)

1. **The testers and the data rule (before step 4).**
   - **Ask:** "Will you invite at least 5 adults you know (not from Recite Me or any client business) to spend about 2 hours each? We keep only their access code, their seed, their Narra session and their answers, and delete all of it within 30 days of the gate 3 report."
   - **Recommendation:** yes, unpaid volunteers. Thanking them with anything paid would be spend, and that is his call.
   - **Cost of waiting:** none until step 3 ends. After that, step 4 waits, and criterion 1 stays part-settled.
2. **The Noval book, up to £8 (with the step 3 release).** He "may buy".
   - **Recommendation:** yes. Without it, the book comparison leaves out the outcome-only rival.

The gate 2 decisions are unchanged: £25 first, adults only. Gate 3 notes, not asks:
- Romance and explicit content, and the later shared library, both bear on kill criterion 4.
- Writing "in the style of" named living authors is a brand and legal question for marketing.
