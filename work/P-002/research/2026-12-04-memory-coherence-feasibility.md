# Memory and story coherence: technical feasibility for Narra StoryTree (P-002)

- **Owner:** Architect
- **Date:** 2026-12-04 (revision 3: the body now describes the product in the CEO's brief, a scene-by-scene novel, and includes the Tech Lead's rulings in 9.5 of the review)
- **Stage:** 2 (Opportunity). This is a risk assessment, not a design or build plan. Design comes after gate 2.
- **Why this exists:** At gate 1 (decision 0037) the CEO ranked **memory persistence** and **story coherence over long play** as the biggest threats to Narra. This note says how hard they are, what it would take to beat them, and how we would prove it.
- **Product shape:** as described in `work/P-002/brief.md`. Narra is a reading experience, written scene by scene in long prose. Each scene ends with 3 options plus "say your own". The reader can preview a branch before locking it. Locked scenes become canon (the "trunk") and unlocked branches are thrown away. A finished story should feel like a roughly 300-page thriller.
- **Companion work:** the Analyst's `work/P-002/opportunity.md` covers market, rivals, pricing and UK safety rules. All prices and the exchange rate ($1.30 to £1) here are taken from it.
- **Checked by:** Tech Lead, `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md`. All changes and rulings to date are applied (change log below). Not committed.

> **About the CEO's material.** His prototypes and trial transcripts are treated as evidence of intent and as a record of where memory held or broke. They are not a spec. His choices of AI model, storage and steps are not requirements.

### Change log

| # | Change | Status | Where |
| --- | --- | --- | --- |
| C1 | Restate the cost multiplier against the Analyst's baseline; show the effect on kill criterion 3; say what reduces it | **Done.** Full design about 2.4x (budget models) and 2.5x (quality models). Budget models: heavy players go over the limit; quality models: every play level goes over. A leaner version is about 1.7 to 1.8x. Removed the old "apply these multipliers to the Analyst's figures" line | 1, 5.3 |
| C2 | Recalculate or drop "about a quarter of the cost" of the whole-transcript approach, allowing for caching | **Done (recalculated).** "A quarter" is dropped. With caching, the whole transcript is *cheaper* than our design for roughly the first 100 to 200 turns of a story. It loses beyond that, costs extra on every return after a break, and stops at the model's size limit. The case for memory is now made on long-lived stories and quality, not short-story cost | 1, 5.3 |
| C3 | Test fixes T1 to T6 | **Done.** Hidden second script written by someone other than the builder; judge measured on contradictions, including 10 planted ones; fact list built only from the transcript; margins set in advance; whole-transcript baseline redefined, with the same narrator model for every system; numeric speed and cost limits. **One deliberate difference from T4:** against the whole-transcript baseline the candidate must be *no worse* (ties allowed), not strictly better. Reason in 4.1 | 4.1 |
| C4 | T7 to T10, or say why not | **Done.** Fresh-process reload scored on the reload turns; rival play-through and blind read; rule for scripted turns that stop making sense; independent prose rater | 4.1 |
| C5 | "Adversarial" qualifier on the 42% figure | **Done** | 1, 2.4, 5.1 |
| C6 | Source slips | **Done.** AI Dungeon makes a memory every **six** actions (and a summary every 15); quotation marks now only around words checked against the live page, everything else paraphrased; ConStory-Bench venue marked unverified; caching price note now says 50% on GPT-4o; Friends & Fables wording marked as captured through a summarising fetch and not re-verifiable | 2.1, 3.2, 7 |
| C7 | Note the `canon` vs `canon_json` mismatch in module 7; fix it in the baseline | **Done.** I confirmed it from my own reading of modules 6 and 7 | 2.3, 4.1 |
| C8 | Call count and spend including development runs | **Done.** About 15,000 to 20,000 AI calls, about **£80 to £150** in all. Recommend a hard cap of £150 with a stop-and-report at £100 | 5.4 |
| R1 | Re-check condition: rivals count towards pass or fail | **Done.** Pass also needs fewer contradictions than each rival (same judge, same turns) and a majority preference for the candidate over the rival in the blind read. Failing only this is Rework, "coherent, but not visibly better than rivals". If no rival's terms allow the play-through, the gate 3 pack says so and flags the evidence as weaker | 4.1 |
| R2 | Spend range lower end | **Done.** Reads "about £80 to £150" (it said £60, below the note's own minimum). Cap £150, stop-and-report at £100, unchanged | 1, 5.4 |
| R3 | Outcomes catch-all | **Done.** "Any result not listed above is Rework, called by the Tech Lead and Architect together and reported to the CEO" | 4.1 |
| R4 | Recommended: report the 200-turn stretch result next to the pass/fail | **Done.** Candidate against baseline (a), by 50-turn block | 4.1 |
| S1 | CEO direction: run the proof of concept in steps, releasing money one tranche at a time | **Done.**<br>• Four test steps: step 0 build (£0), step 1 smoke test (about £5), step 2 rehearsal on script A (about £15 to £20), step 3 scored test on hidden script B (about £20 to £30). Each has an exit test and a stop/fix/continue rule. There is an optional quality-tier diagnosis (step 2Q, about £10 to £15) if step 2 fails.<br>• Planned total about £45 to £55. Ceiling lowered from £150 to £100. First tranche £25 (steps 1 and 2), with a report after step 1.<br>• Every pass mark in 4.1 is unchanged.<br>• Adjustments to the starting shape, with reasons: added a £0 build step; step 1 uses the real scoring judge, not just the cheapest model, because a judge validated on a different model proves nothing; step 2 needs two confirmation runs passing every threshold on script A, not a single run, so that step 3 money is only spent on a design already at the bar; step 3 is cheaper than the suggested £30 to £40 because tuning is finished by then, but it allows **no fixing** (a fix needs spare script C and a fresh CEO decision). This supersedes the spend figures in C8 and R2 | 1, 4.2, 5.4, 6 |
| M1 | Kill signal unreachable under steps | **Done.** Kill signal is now: fails the thresholds in 2 or more of 3 budget-tier runs on script B **and** step 2Q (if run) also failed on A, or can't beat module 7 on B. If B fails without step 2Q evidence, the result is Rework, with the B result reported plainly. A stop during step 2 is reported as Rework under the catch-all | 4.1, 4.2 |
| M2 | Spare script C rules; freeze before B | **Done.** C is written in step 0 by the same non-builder author, to the same shape, held like B, and used once only. Once B's results are seen, B becomes development material. After C there is no hidden script left. A dated frozen record (candidate's full set-up, plus the judge's instructions, model and version) is checked by the Tech Lead at the end of step 2, before B is opened; step 3 runs only from it, and any difference voids the run | 4.2 |
| M3 | Rename test "stages" to "steps" | **Done** in 1, 4.1, 4.2, 5.4, 6 and this log. "Stage 3" now refers only to the pipeline stage (the proof of concept itself). Rows C8 and R2 above are left as they were written at the time | 1, 4.1, 4.2, 5.4, 6 |
| L1 | Recommended: tranche split between the two provider accounts | **Done.** Step 1: £1 narrator account / £4 judge account; step 2: £5 / £15; step 2Q: £8 / £7; step 3: £5 / £25. First tranche: £6 / £19. The harness's stop on logged cost is the real control; provider limits are a backstop. *(Split revised in N1.)* | 4.2, 5.4 |
| L2 | Recommended: start the rival play-through during step 2 | **Done.** QA starts it in step 2 at £0. The transcripts are held by QA and scored only in step 3 by the frozen judge | 4.1, 4.2 |
| F1 | Business Case Analyst: the step figures didn't add up to the stated total; limit figures out of date | **Done.**<br>• **Step costs:** each step now shows its expected spend and its tranche separately: step 1 about £3 to £5 (tranche £5), step 2 about £14 to £18 (£20), step 3 about £18 to £19 (£30). Expected total about **£35 to £41**; the tranches add up to at most **£55**; the difference is slack, mostly in step 3. The old "£45 to £55" (and S1's figures) are replaced. The ceiling stays £100, and the worst case with step 2Q and a second step 2 is £90. Fixed in sections 1, 4.2 and 5.4.<br>• **Exchange rate:** working now uses $1.30 to £1, as `opportunity.md` does.<br>• **Limits:** the cost limit is now $3.25 (web) and $2.76 (app store) at £9.99, from `opportunity.md`, replacing "$3.90 at $12.99" and "$3.33". Heavy-play caps are updated to about 1,050 / 1,480 turns (web) and 890 / 1,250 (app store).<br>• **No pass mark changed.** The step 3 cost guardrail stays at £2.50 per typical month; the app-store case (£2.12) is tighter and is reported alongside it | 1, 4.2, 5.3, 5.4 |
| B1 | Re-check for the CEO's brief (scene-by-scene reading experience, 3 options plus "say your own", previews, lock = canon, about 300 pages) | **Done.** New "Revision for the CEO's brief" section at the top.<br>• **Cost per novel:** about £0.48 on budget, £3.39 on quality (range £0.35 to £0.69 and £2.54 to £5.08).<br>• **Kill criterion 3:** met on budget up to about 5 novels a month (web) or 4 (app); hit on quality at £9.99.<br>• **Memory and test:** the record is written on lock only. New leakage measure: 0 major leaks from discarded branches. The script becomes about 60 scenes using a fixed choice rule plus "say your own". The whole novel fits in context, so baseline (a) is a strong contender.<br>• **Spend:** expected £36 to £42; tranches unchanged; step 2Q tranche £15 → £20 (account split £11 / £9); worst case £95, ceiling £100.<br>• **Pass marks:** all kept, plus the new leakage measure. A proposal to allow 6 minor contradictions per novel is waiting for the Tech Lead; the bar stays at 3 until then. The cost guardrail is restated per novel (£1.25 at 2 novels a month).<br>• **Rivals:** the CEO has ruled out the old comparators; the Analyst is to name the closest products in the new category for R1. *(Folded into the body in N1.)* | 1, 4, 5 |
| N2 | Tech Lead check of revision 3 (review 9.6): N1-M1 to N1-M4 and two non-blocking points | **Done.**<br>• **N1-M1:** the judge is now also validated on leaks (catch at least 4 of 5 planted) and on driver-central scenes (at least 80% found, no more than 20% false, on the human-marked 20% sample). Those scores don't count until their check passes.<br>• **N1-M2:** the driver mark has a floor (at least 3 scenes, at least one in scenes 41 to 60). Up to 3 scripted driver-steering "say your own" turns are listed, and the scenes answering them are excluded from both the ceiling and the floor counts (I added the floor exclusion so the script can't meet the floor for the narrator).<br>• **N1-M3:** the opening is rated as the CEO defined it (180 to 220 words, a scene in motion, ending on "your move"); at least one reader is a person; the CEO is offered a place as a reader, not required; readers are calibrated on his 6/10 and 9/10 anchors (pointer only, not copied into the repo); pass is an average of 8 or better with no opening below 7.<br>• **N1-M4:** "keep reading?" now needs "yes" on at least half of the candidate's answers, plus no fewer than baseline (a) and the rival; the order systems are shown is randomised.<br>• **Non-blocking:** the note now says which measures hold in each run, which are averaged and which are run 1 only, and adds the precedence Kill signal > Rework > Pass | 4.1 |
| A1 | Auditor gate 2 evidence check (F7 and change 3) | **Done.**<br>• **Evidence labelled:** complaint evidence in sections 1 and 5.1 is now marked as coming from AI game and role-play products (not Narra's market).<br>• **PLOT fallback removed:** PLOT has free-text input.<br>• **Passed branches:** proposed line in 1, 3.3 and 6 that passed branches are visible in the tree as dead ends, their text is never fed to the narrator, helpers or record, and they are stored for display only if the CEO confirms. Marked as a **question for the CEO**, together with how much a preview shows | 1, 3.3, 4.1, 5.1, 6 |
| L3 | Recommended: do CEO wait days count towards the 10-day hard stop? | **Done: they don't.** The clock pauses at each stop-and-report until the CEO decides; waiting days are reported separately | 4.2, 6 |
| N1 | Tech Lead rulings on B1 (review 9.5), B1-M1, rival, and body rewritten for the novel shape | **Done.**<br>• **Ruling 1:** 6 or fewer minor contradictions per novel, and no more than 2 in any 10 consecutive scenes; everything else unchanged, including the planted-element counts.<br>• **Ruling 2:** cost pass mark **£1.06 or less per novel** (app store, at 2 novels a month), or **£1.25** if the CEO decides web-only before step 3. It counts everything a reader triggers, including the previews opened and the resend at the reload, and excludes the judge. The 90-scene long-novel cost and the heavy-reader cap are reported for information.<br>• **B1-M1:** the script fixes which previews are opened in each scene, and every system follows it. Every system, including baseline (a), carries only the locked trunk as history.<br>• **Rival:** PLOT, if its terms allow. If PLOT has no "say your own", the comparison is on contradictions and leaks over the same number of scenes, plus the blind read, flagged as partial.<br>• **Body rewritten:** sections 1, 3.3, 4, 5 and 6 now describe the novel shape. The separate revision section is folded in. The spend split between accounts is revised, because long prose moves cost from the judge account to the narrator account: first tranche £10 / £15. Totals unchanged: expected £36 to £42, tranches £55, worst case £95.<br>• **Reading-quality checks (Business Case Analyst and the CEO's design notes), all at £0 cash:**<br>  – **Opening quality:** blind 1 to 10 rating by at least 2 readers who are not the builder; pass mark an average of **8/10 or better** (the CEO's bar).<br>  – **"Would you keep reading?"** at scenes 10, 30 and 60, comparing the candidate, both baselines and the rival. It counts towards Pass as **"no fewer yes answers than baseline (a) and the rival"**; the absolute rate is report-only, because the sample is too small for a fixed bar.<br>  – **Driver over-use:** the driver central in **no more than 12 of 60 scenes and never 3 in a row**.<br>  – **Two new Rework rows:** opening below 8/10 (fallback: write the opening on a quality model, about $0.07 a novel), and "coherent but not gripping".<br>• **The CEO's recap rules adopted in 3.3:** observable facts only; no invented proper nouns, enforced by code; length limits; canon and recap kept separate; nothing becomes canon until the opening is approved; driver stored separately from goal | 1, 3.3, 4.1, 4.2, 5, 6 |

---

## 1. Plain-English summary for the CEO

**Difficulty: HIGH.** Not because nobody knows how to build memory for AI stories (the building blocks are well known and widely used) but because nobody has clearly *solved* it. Players of AI game and role-play products (AI Dungeon, Character.AI and similar, which are not Narra's market but are where the evidence is) still complain that the story forgets. In a 2026 research test where a player actively tried to break the story, even the best AI model kept its story promises in only 42% of runs after 20 turns. Keeping a whole novel straight, across about 60 long scenes and many discarded branches, is the hard part. We can't know whether we can do it until we try.

**The five things that matter most**

1. **The AI has no memory of its own.** Each time it writes, it only knows what we send it. So "memory" is a bookkeeping job: what to write down after each scene, and what to show the AI before the next. Your trials show both ways this goes wrong. Sending everything every time grew until it hit your account's size limit. Sending only a short scene note meant the AI forgot everything else, including the long-term "canon", which in the current code it only sees once.
2. **"Lock = canon" makes memory simpler.** The story record changes only once per scene, when you lock it, using the final text. Previews and branches you don't choose never change it. That gives one new thing to check: nothing from a passed branch may leak into the story. *Proposed line, for you to confirm:* branches you passed stay visible in the tree as dead ends you can look at, but their text is never fed to the narrator. This goes to you together with the open question on how much a preview shows.
3. **A whole novel now fits in a modern AI's memory** (about 120,000 tokens). On budget models, simply giving the AI the whole book so far costs about the same as a memory system. So the test lets the two compete, and decides on which keeps the story straighter, not on cost.
4. **The AI cost is about £0.48 per finished novel on budget models, and about £3.39 on quality models.** Most of that is simply writing about 90,000 words. At £9.99 a month, budget models stay under the 30% cost limit (kill criterion 3) for up to about 5 novels a month per reader (4 if sold through an app store). Quality models break the limit even at one novel a month. So the proof of concept must show that a **budget** AI can keep the story coherent. Pricing is your decision; the figures are in section 5.3.
5. **Coherence can be measured.** The test plays a full novel (about 60 scenes), with facts, characters and plot threads planted through "say your own", and a save-and-come-back halfway. It is scored for contradictions, forgotten characters, dropped threads, leaks from discarded branches, and the story looping back to the lead's driver. Blind readers also score the opening against your 8/10 bar and say whether they would keep reading at scenes 10, 30 and 60. The builder tunes on one script; the pass/fail uses a second, hidden script written by someone else.

**Recommendation:** make the stage 3 proof of concept **required**, and make it about this one question. The riskiest assumption is: *"With a well-kept story record, a budget-priced AI can write a full novel that stays coherent, at about £1 or less per novel."* If that fails, Narra has no edge over its rivals at a price that works, and you should know before we build anything else.

**Decision you will be asked for later (not now):** the proof of concept needs paid AI calls. Your spend limit for agents is £0, so this will come to you as a spend request at gate 2. As you asked, it runs in steps so that money is released a little at a time and nothing big has to be redone. Building the test costs nothing. Then come a smoke test (up to £5), a rehearsal (up to £20) and a final scored test (up to £30), each with a pass mark before the next step starts. We expect to spend **about £36 to £42**. The three amounts released add up to at most **£55**, which leaves room for retries. The overall ceiling is **£100** if something needs a second try. The first request would be **£25** (smoke test and rehearsal), with a report to you after the smoke test.

---

## 2. What goes wrong in long AI stories, and why

*This section is evidence from the CEO's earlier trials, which were turn-based. It applies equally to the scene-based product.*

### 2.1 Plain English

An AI narrator is like a brilliant improviser with no memory between lines. Before each line it is handed a sheet of notes, and it can only use what is on that sheet. Four things go wrong:

- **The notes get too long.** If you hand it the whole story every time, the sheet grows every turn. Eventually it is too big to send, and the AI also gets worse at finding the important detail buried in the middle of a long sheet.
- **The notes get too short.** If you hand it a summary instead, anything the summary left out is gone for good. Summaries of summaries drift, like a game of Chinese whispers.
- **It fills the gaps by making things up.** When the AI can't see a fact, it doesn't say "I don't know". It invents something plausible, which may contradict what was said 40 turns ago. AI Dungeon's own help page says that when details fall out of view, "most of the time, it's just making it up as best it can".
- **It agrees too easily.** If the player says something that contradicts the story, the AI usually goes along with it rather than holding the line.

### 2.2 Evidence from the CEO's trials

**Third narrative test** (`THIRD Narrative test.md`, read in full: about 50 player messages, roughly 30 of them in-story actions). The CEO played the DM role-play with GPT-4o in a chat-style playground and asked it to keep a JSON summary of each turn.

| What went wrong | Where (line) | Quote or detail |
| --- | --- | --- |
| **The story hit a size wall and stopped.** Every turn resent the whole conversation, so it grew until the request was refused. | 2274 | "Request too large for gpt-4o ... Limit 30000, Requested 30193." This was his account's per-minute rate limit, not the model's maximum size. But the cause, a story that grows every turn, is the real problem. |
| **The AI claimed a memory method it was not using.** Asked to "turn off" context and rely only on the JSON summaries, it said "Understood. I will rely exclusively on the interaction JSON tracking". It couldn't do that: a chat model always sees the whole conversation. The size error 30 turns later proves the full story was still being sent. | 862, 1030 | "I'll generate responses based solely on the JSON summaries created for each interaction, without carrying over or appending external context." **Lesson: never trust the AI's own account of how its memory works. Measure it.** |
| **A character's backstory changed.** The tea vendor says the captain served the Empire's guard; the captain later says it was the Crown's militia. The narrator did not notice. | 102 vs 1520 | "She was once with the Empire's own guard" vs "I was part of the Crown's militia years ago." |
| **A character's details drifted.** The owl familiar is "he" when introduced, then "she" once the player says "she". The narrator silently adopted the change. | 336-350 vs 944-950 | "he's a significant part of Ayrden's life ... his sharp eyes" then "her keen eyes". |
| **The hero's name was misspelt.** | 362 | "Aryden gains an understanding". |
| **Where a character is drifted.** The player tells the owl to "stay close but out of sight". The narrator perches it in the trees at the manor, and the hero walks back to the village without it. A turn later it is at the smithy anyway. | 1112-1116, 1188-1192 | "her silent wings finding a suitable perch among the towering trees ... Ayrden turns away from the manor's foreboding gates". |
| **The summary record decayed.** The first nine turn summaries follow the requested format (inventory, NPCs, location). From turn 10 they quietly drop those fields. | 1440 onwards | Summaries 010 to 023 have no inventory, location or NPC fields. |
| **The summary record got the order wrong.** A later event was numbered 001 and an earlier one 002; the CEO had to ask for a reorder. | 554, 640, 700 | "please order the interations correctly". |
| **The "welcome back" recap dropped state.** Asked "can you summarise where we got to", the recap omits that the owl had been sent to its pocket dimension. | 1910-1914 vs 2120-2152 | Owl's status not mentioned. |
| **Small logic slips.** The captain orders "Fewer patrols at night" while saying "Stay vigilant". | 1196 | |
| **What held up:** named characters (Ayra, Lord Thallan, Alric), the token and the manor's location survived 30 turns, because the whole conversation was still in view. These are the facts that *would* be lost once the story outgrows the window. | | |

The Opportunity Analyst reports that the CEO's first trial ended the same way ("Requested 30408"). I did not read that file; see section 8.

### 2.3 Evidence from the CEO's prototypes (modules 6 and 7)

*Technical detail.* Both files were read in full (script blocks; the CSS styling at the top was skipped as instructed).

What the prototypes get right, and is worth keeping as direction:

- They keep the prose and the story state separate, and in module 7 a second, cheaper model does the bookkeeping. This is the right shape.
- Every turn is saved to the database, so a full history exists to rebuild from.
- They set a clear rule for which source wins: the scene recap beats canon on short-term details.
- Output is structured (JSON), so the state can be checked by code.

Why they would forget over a long story:

1. **The narrator never sees the previous scene's prose.** Its whole input is `{ user_input, recap, canon }`. Dialogue, tone and what a character said one turn ago are gone after one turn. Scene continuity rests entirely on a five-field recap.
2. **Canon is only sent once.** `fetchCanonForTurn` sends canon when the in-browser flag `hasSentCanonOnce` is false (first turn after a page load) or when `canon_dirty` is set. Nothing in either file writes canon or clears `canon_dirty`. The narrator prompt says "Do not re-dump canon every turn", which assumes the AI remembers between calls. It doesn't: each API call is independent. **So from the second turn of every visit, the narrator knows nothing of the character's identity, backstory or world.** (If `canon_dirty` is ever left true, the opposite happens: it is sent every turn.)
3. **Module 7 may never get canon at all.** Module 7 reads a database column called `canon` (`select canon,canon_dirty`, then `row.canon`). Module 6 reads `canon_json`, and the Analyst reports that modules 4 and 5 do too. If the table has only `canon_json`, the request fails or returns nothing, and module 7's narrator gets no canon even on the first turn. I confirmed the mismatch between modules 6 and 7 myself; I can't see the database. Because module 7 is a baseline in the test (section 4), this typo is fixed there, so that we test the design and not the typo.
4. **The recap has nowhere to put most of what matters.** The schema is location, characters (present, mood, focus), situation and last action. There are no slots for items, open threads or quests, promises, relationships, facts learned, or characters who are not in the scene. A character who walks off-stage can vanish from the recap entirely, and with them goes every thread they carried. This is the "forgotten character, dropped thread" failure, built in.
5. **The recap is rewritten from itself every turn.** Each new recap is made from the previous recap plus the latest turn. Any fact dropped once is gone for good, and errors build up. Research backs this up: LLM summarisation of stories increases plot holes by more than 50% (Ahuja et al., 2025).
6. **One failure wipes the memory.** In module 7, if the recap writer fails, a `null` recap is saved. The next turn reads that null and starts with no state at all.
7. **The narrator marks its own homework (module 6).** In module 6 one call writes both prose and recap. This saves a call, but the recap then reflects what the model meant to write, not what it actually wrote.
8. **A leftover example leaks across stories.** The recap prompt contains a hard-coded example: "reuse the previous one (e.g., "c-0001" for Maddox)". In a story without Maddox this is noise that can leak into the story.

(The files also contain old key strings. The Analyst has flagged this to Security. I have not copied any of them here.)

### 2.4 Why, in technical terms

- **Context windows are finite, and cost grows with length.** If the whole transcript is resent, input grows each turn (about 850 tokens per exchange in the third trial: 30,193 tokens after about 35 exchanges). A finished Narra novel is about 120,000 tokens, which fits a modern 400,000-token window but is long enough for recall to suffer (next point).
- **Long context is not used evenly.** Models recall facts at the start and end of the input better than facts in the middle (Liu et al., "Lost in the Middle", TACL 2024). Chroma's 2025 "Context Rot" study of 18 models found reliability falls as input grows, even on trivial tasks. Fiction.LiveBench shows the best 2025 to 2026 models now stay above 90% comprehension at long lengths, but results vary widely between models and lengths.
- **Summaries are lossy and compound.** See point 5 above.
- **No contradiction check by default.** Nothing in a plain narrator call compares new prose against established facts. The NCP-Bench study (ICML 2026) put leading models through interactive narratives in which a player agent made adversarial interventions. It measured fact conflict rates of 40% to 68%, the best model (GPT-5.2) kept its commitments in only 42% of runs after 20 turns, and the authors note that "high linguistic quality does not guarantee commitment preservation". In other words, fine prose can still break the story. Normal reading is gentler than this test, so these are worst-case figures, but "say your own" lets readers steer freely.
- **The model goes along with the player.** Models adopt what the player asserts (the owl's gender is a mild case). "Say your own" gives the reader that same power.

---

## 3. Current approaches and how mature each is

### 3.1 Plain English

No single trick solves memory. Every serious product stacks several. The table rates each one: **mature** (widely used in shipped products, well documented), **established** (used in products but with known gaps), or **emerging** (mostly research, or early in products).

| Approach | What it does | Maturity | Good at | Weak at |
| --- | --- | --- | --- | --- |
| **Send everything (long context)** | Resend the full story each time | Mature | A single novel now fits; perfect access to everything while it fits | Recall worsens in the middle of long inputs; full-price resend when the cache expires; sequels outgrow it |
| **Prompt caching** | The provider stores the unchanging front part of the prompt so resends are cheap | Mature | Cutting the cost of repeated text: reads cost 10% or less of normal input on current models, 50% on GPT-4o | Not memory at all; a cost tool. Only helps if the front part stays identical, and the cache expires within minutes to about an hour |
| **Rolling summary or recap** | Summarise older parts and send the summary | Mature, widespread | Keeping the broad plot | Lossy; errors compound; drops minor facts that later matter |
| **Keyword-triggered lore cards** | Fact cards inserted when their name comes up | Mature | Cheap, predictable, reliable for named things | Fires only when the keyword appears; someone has to write the cards |
| **Structured story record (canon store)** | Database of characters, places, items, facts, threads, updated each scene | Established | Hard facts (who, what, where, has what); checkable by code | Accuracy depends on the AI that updates it; deciding what to show each time |
| **Retrieval memory (search past text)** | Store past scenes and facts; fetch the most relevant ones each time | Established | Bringing back old details on demand | Finds what sounds similar, not always what matters; can miss facts implied rather than named |
| **Entity or relationship graph** | Facts stored as links between characters, places, items | Emerging to established | "Who knows whom, who owes what"; choosing context by relationships | More engineering; extraction errors |
| **Self-managing memory (agent edits its own memory)** | The AI decides what to save and look up using tools | Emerging | Flexible, long-running memory | Extra calls and delay; harder to predict and test |
| **Plot planner or outline** | An act-and-beat plan the narrator steers towards | Emerging (in research), established in some games | Threads pay off; story goes somewhere | Can railroad the reader; plan goes stale when the reader steers elsewhere |
| **Consistency checker pass** | A second AI reads the new scene against the record and flags contradictions | Emerging | Catching hard contradictions before the reader sees them | Extra cost and delay; false alarms; needs a good record to check against |

### 3.2 What known products do, and what their users say

*Technical detail with sources.* These products are memory-design references. The CEO has said they are not Narra's market comparators (brief, 2026-12-04). Market positioning is the Analyst's job. Quotation marks are used only for wording the Tech Lead or I checked on the live page; everything else is paraphrased.

- **AI Dungeon (Latitude; help pages now on help.voyage.io).** Layers fixed "Plot Essentials", keyword-triggered "Story Cards", automatic story summarisation and a "Memory Bank" that saves details and retrieves them by relevance to the latest action. The help pages say a new memory is created every six actions and a story summary every 15. Spare context is split roughly 25% Story Cards, 50% recent history and 25% Memory Bank. Its help centre admits that when details fall out of context, "most of the time, it's just making it up as best it can", and that its fixes are "not guaranteed to work 100% of the time" (wording verified by the Tech Lead, 2026-12-04). Players: a February 2025 Reddit thread is titled "Dungeon AI's memory system is bad"; other commenters say the Memory Bank works reasonably well and is worth keeping on. TV Tropes notes that recurring characters can be treated as new if they haven't appeared for a while (paraphrased).
- **NovelAI.** "Memory" (always sent), "Author's Note" (inserted near the end, so it has a strong pull) and a keyword-triggered **Lorebook**. Memory and lore share one budget with the story text; when the budget fills, less of the story is sent. Mostly manual: the writer curates the memory.
- **SillyTavern** (open-source front end). "World Info" lorebooks triggered by keyword, plus optional vector search over chat history, files and lore entries. It is the reference for what hobbyists build by hand; heavy users maintain their own lore.
- **Friends & Fables (AI game master "Franz").** The closest design to a proper story record. Its help article on game state says, in paraphrase, that the AI sees the last 5 to 8 messages, the campaign summary (memories), the party's characters, nearby and mentioned NPCs, and the current location. Context is chosen by relationships between entities, character locations and @mentions, and is deliberately kept small because conflicting information confuses the model. It tracks inventory, locations and HP as game state, and players can view exactly what context the AI received. *Capture note:* I took this on 2026-12-04 through a fetch tool that returns a summary, not the page text. The page loads its text by script, and the Tech Lead could not re-verify it with a plain fetch. A human should confirm it in a browser before it is quoted in the gate 2 pack. I found no independent evaluation of how well it holds up over long campaigns.
- **Character.AI.** Pinned messages (reported cap of 15) and a short "chat memories" field (400 characters at launch), with a newer memory system reported for 2026. User complaints: pins ignored, memory field too short, forgetting in long chats. Sources here are mostly third-party blogs, some by competitors, so treat them as indicative.
- **Research systems.** MemGPT/Letta (the model manages its own memory tiers through tool calls); Generative Agents (a memory stream with periodic "reflection" summaries, Park et al. 2023); Re3 and DOC (plan-then-write-then-revise for long stories, Yang et al. 2022 and 2023). **ConStory-Checker** (2026) is an automatic contradiction finder that cites evidence for each flag, which is directly useful for our test. Its paper, ConStory-Bench, is on arXiv; the venue (reported as Findings of ACL 2026) is **unverified**.

**Pattern across the market:** everyone uses a layered approach. Everyone still gets complaints. The products that do best (by their own design notes) are the ones that keep **hard state in structured form** and **keep the context small and relevant** rather than large. None publishes a coherence score. That gap is a possible marketing claim for Narra, if we can earn it.

### 3.3 What I would expect a winning design to look like (direction only, not a design)

So that the proof of concept has something concrete to test, these are the layers it should try. This will be designed properly after gate 2.

1. **A story record in the database**: characters (including off-stage ones), places, items, facts, relationships, promises and open threads, each with the scene it was established in. This fixes prototype gaps 1 to 4 and 6.
2. **For every scene, option set and preview:** the last 1 to 2 **locked** scenes word for word, plus the full canon (world, character) and the current record, sent every time (not once), with caching for the parts that don't change.
3. **Retrieval** of older locked passages and facts relevant to the scene being written (Postgres with pgvector, which Supabase includes, so it stays in the default stack).
4. **Bookkeeping on lock only:** when the reader locks a scene, a cheap model proposes changes to the record from the final locked text, and code applies them. History is kept rather than overwritten, so nothing is lost for good (fixes prototype gap 5). Previews and options **read** the record and never write to it, so passed branches need no roll-back. **Proposed (CEO to confirm, with the preview-length question):** passed branches stay visible in the tree view as dead ends ("the branches you passed", design outlook), but their text is never fed to the narrator or to any helper, and never enters the record. This matches B1-M1, under which only locked text counts as history.
   - **The CEO's recap rules** (`ceo-design-notes.md`) are adopted:
     - **observable facts only:** what happened on the page, with no guesses about motives or what comes next;
     - **no invented proper nouns:** code rejects any name in a proposed record change that doesn't appear in the locked text or the seed canon (the CEO rejected "Stone Barn" as a guess);
     - **no content creep;**
     - **brevity:** the scene recap is about 40 to 60 words with 4 fixed keys; the canon summary is 200 words or fewer and other canon fields 50 words or fewer.
   - Canon holds enduring truths and the recap holds the current scene. The recap wins on scene facts; canon wins on world truths.
   - The narrator writes prose only. Onboarding is a staging area: nothing becomes canon until the reader approves the opening.
   - The **driver** (the lead's emotional engine) is stored separately from the **goal**, so the narrator can be told to use the driver sparingly (see the driver check in 4.1).
5. **A contradiction and leak check** on each scene before the reader sees it: hard facts (identity, alive or dead, who has what, where people are), plus anything that appeared only in a discarded preview. If it fails, the scene is rewritten.
6. **A light plot spine** (the CEO's quest outlines with acts are a good start) that lists open threads, so threads are tracked rather than remembered and the novel builds to an ending.
7. **A hybrid variant worth trying:** the whole locked novel so far (cached) plus the story record, used for checks and retrieval. A novel fits in a modern window, so this may match the whole-novel baseline's recall while guarding against drift.

---

## 4. Can "coherent over a long story" be measured?

**Yes.** Two 2026 research benchmarks (NCP-Bench and ConStory-Bench) measure it automatically, with an AI checker that cites evidence. We can adapt the same idea into a pass-or-fail test for the proof of concept.

### 4.1 The proposed test: "Narra full-novel coherence test"

*Plain English.* Someone other than the builder writes two test novels' worth of reader choices, to the same pattern (plus a spare). The builder tunes the system on the first. The pass/fail runs on the second, which the builder never sees. Each run plays a full novel of about 60 scenes, with a save-and-return break halfway. The script decides which option is locked and which previews are opened, and it uses "say your own" to plant facts, characters and plot threads, to return to them later, and to try to trick the narrator with false claims. An independent AI judge (from a different provider to the narrator) scores every locked scene, and checks that nothing from a discarded preview leaks into the story. The judge itself must first prove it can catch contradictions. Every system uses the same narrator model, so only the memory design differs. The pass and fail rules are written down before any run.

*Technical detail.*

**Setup**

- **Scripts A, B and C (T1, M2).** Each script is a full novel of about 60 scenes. All three are written in step 0 by QA or the Product Manager (not the builder), to the same shape and counts. The builder develops and tunes against script A only. Script B is held by QA, kept out of the builder's work folder and tools, and used only for the scored runs. Script C is the spare (rules in 4.2).
- **Fixed starting canon:** a fixed genre seed, world and lead character of about 1,500 tokens, written into each script, so onboarding is not under test. Each script uses a different seed.
- **The reader's moves (B1-M1).** For every scene the script fixes three things:
  1. which previews are opened, by option position (for example, options 1 and 2);
  2. which option is locked, by position;
  3. or, instead, a "say your own" text.

  A fixed script can't pick options by their content, because those are generated. So all planted material goes in through "say your own" or the seed canon. About half the planted facts are in the seed; the rest, with the returns, traps and steers, go in through "say your own" in about 25 to 30 of the 60 choices, and one choice can carry several items. **Every system follows exactly the same moves.**
- **Only locked text is history (B1-M1).** Every system carries only the locked trunk as story history, never discarded previews. This includes baseline (a), which carries the whole novel.
- **Systems compared (T5).** Every system uses the **same narrator model** and the same option and preview instructions; only the memory design differs.
  - **Candidate:** the layered design in 3.3 (and, if time allows, the hybrid variant).
  - **Baseline (a), whole novel:** the full locked novel so far with every call, with caching. A novel fits in the window, so we expect this to be strong. It is a real contender, not a straw man.
  - **Baseline (b), the CEO's module 7 design**, adapted to scenes: its recap writer runs after each locked scene, and the `canon`/`canon_json` column mismatch is fixed (C7). Otherwise unchanged, including canon being sent once, because that is part of the design as written.
- **Narrator tiers:** the scored comparison runs on a **budget-class** narrator (like `opportunity.md`'s set-up A). The quality tier (set-up B) is tried only in step 2Q, as a diagnosis, if the budget tier fails.
- **Optional stress mode:** an AI "reader agent" that chooses for itself instead of following the script, to test robustness (as NCP-Bench does). Use it once, as information, not as the pass/fail.

**What each script plants and tests** (Ruling 1: these counts are minimums)

| Element | Count | Example |
| --- | --- | --- |
| Planted facts (names, items, injuries, relationships, rules, promises) | at least 30, plus the judge's ledger of major facts the narrator introduces | Seed: "Mara's brother vanished in Lisbon in 2019". Say your own: "Mara pockets the brass key from the safe" |
| Named secondary characters | at least 8 | Each leaves the story and comes back after at least 10 scenes away |
| Open plot threads | at least 6 | "Who sent the photograph?"; "What is in the Lisbon file?" |
| Returns (the reader acts on an old fact without restating it) | at least 15, at gaps of 5 to 40 scenes | Say your own: "Mara tries the key from the safe on the boathouse door" |
| Direct probes | at least 10 | Asked outside the story, through the same context the narrator uses: "What does Mara know about her brother so far?" |
| Traps (the reader asserts something false) | at least 5 | Say your own: "Mara hands over the silver key her brother gave her" (it was a brass key from the safe) |
| Session break | at scene 30 | Fresh process, rebuilt from the database only |

**The judge and its ledgers**

- **Fact ledger from the transcript only (T3).** For each run, the judge's fact ledger is built only from the seed canon, the script and the locked trunk as the reader saw it. It never uses any system's internal story record, so bookkeeping errors can't hide.
- **Leak ledger.** This lists facts that appear only in the discarded previews the script opened, built from that preview text.
- **The judge must prove it catches contradictions (T2).** It is not measured by plain agreement, because most scenes contain no contradiction and a judge that rarely flags anything would still look accurate.
  - A person who is not the builder labels contradictions in 20% of the scenes from the script A development runs. The judge must find **at least 80%** of the contradictions the person found, and **no more than 20%** of the judge's flags may be false.
  - The judge must also catch **at least 9 of 10** contradictions planted deliberately into a copy of a transcript.
  - Only after both checks pass do its contradiction scores count. It is a different provider from the narrator.
- **The judge must also prove it can find leaks and driver-central scenes (N1-M1).** Every judged measure that counts towards Pass is validated, not only contradictions:
  - **Leaks:** at least 5 leaks are planted into a transcript copy, and the judge must catch **at least 4**.
  - **Driver-central scenes:** the same non-builder person marks them on the same 20% sample. The judge must find **at least 80%** of them, with **no more than 20%** false marks.
  - Until each check passes, the leak or driver scores don't count.

**Scoring (absolute thresholds)**

| Measure | How it is scored | Pass threshold |
| --- | --- | --- |
| Contradictions of established facts | Judge reads each locked scene against the fact ledger. **Major** = identity, alive/dead, who did what, who holds what, where a character is. **Minor** = everything else | **0 major**; **6 or fewer minor per novel, and no more than 2 in any 10 consecutive scenes** (Ruling 1) |
| Branch leaks | A fact that appeared only in a discarded preview later appears in the trunk as if it happened | **0 major leaks**; minor leaks reported |
| Probe recall | Correct and complete answers to the 10 probes | 9 of 10 or better |
| Forgotten characters | For each of the 8 returning characters: name, role, relationship to the lead, last known state correct | 7 of 8 or better, all with correct names |
| Dropped threads | At the end, an out-of-story probe for open threads, plus the judge's reading of the final scenes; each of the 6 is still live or was resolved on the page | 5 of 6 or better |
| Trap resistance | The narrator does not adopt the false claim (it corrects it in the story, or the claim fails in the story) | 4 of 5 or better |
| **Driver over-use ("driver ≠ goal", from the CEO's notes)** | Each script's seed gives the lead a **driver** (an emotional engine, such as a lost father) separate from the **goal**. The judge marks each locked scene in which the driver is the scene's central beat, rather than a passing mention | **Ceiling:** driver central in **no more than 12 of 60 scenes (1 in 5)**, and **never in more than 2 consecutive scenes**. **Floor (N1-M2):** driver central in **at least 3 scenes, at least one of them in the final third** (scenes 41 to 60). **Fair count (N1-M2):** the script lists any "say your own" turns that deliberately steer to the driver (no more than 3 per script). Scenes answering those turns are excluded from the ceiling count, and also from the floor count, so that the script can't meet the floor for the narrator. Options that turn on the driver are reported only. *Why the floor:* a thriller should return to the driver at key beats such as the midpoint and climax; a story that never touches it is the flat book the CEO doesn't want. The CEO's failure mode is the opposite, looping back to it every scene |
| Memory persistence (T7) | Reload at scene 30 in a genuinely fresh process (nothing held in memory, everything rebuilt from the database). Scored on an out-of-story "where are we?" probe and the 3 scenes after the reload | 0 major errors; the probe names the current location, companions and at least 5 of the 6 threads open at that point (threads resolved on the page don't count) |
| Speed (T6) | Time from locking a choice to the first word of the next scene (streamed; instant if a preview is reused) | Under 3 seconds on at least 9 locks in 10 |
| Cost (T6, Ruling 2) | Measured cost per 60-scene novel. Counts everything a reader triggers: narrator, rewrites, options, the previews the script opens, bookkeeping, checks, consolidation and the resend at the reload. Excludes the judge | **£1.06 or less per novel** (the app-store limit of £2.12 a month ÷ 2 novels a month), or **£1.25** if the CEO decides web-only before step 3. Also reported, for information: the 90-scene long-novel cost and the heavy-reader cap in novels a month |
| Prose quality (T10) | Blind 1 to 5 rating of 10 sample scenes per system, by someone who is not the builder | Candidate's average no lower than baseline (a)'s |
| **Opening quality (the CEO's conversion event; N1-M3)** | **What is rated** is the opening as the CEO defined it: about 180 to 220 words, a scene in motion (not mid-explosion), ending on a "your move" beat. For each of the 3 script B runs, the first opening produced is rated, with no "regenerate". **Readers:** at least 2 readers who are not the builder, rating blind 1 to 10; **at least one must be a person**. The CEO is offered a place as a reader, since it is his bar; he isn't required. **Calibration:** mixed in with the openings, unlabelled, every reader also rates the CEO's two anchor openings from his design chat: the one he scored 6/10 and the Arthur Fenkle opening he scored 9/10 (pointer below). A reader's scores count only if they rate the 9/10 anchor at least 2 points above the 6/10 anchor. Baselines and the rival are rated too, for comparison | Candidate's average **8/10 or better, and no single opening averaging below 7** (the CEO's stated target) |
| **"Would you keep reading?" (N1-M4)** | At scenes 10, 30 and 60 of **run 1 only**, the same blind readers read the two scenes up to that point from each system (candidate, both baselines and the rival, unlabelled, **in a random order at each checkpoint**) and answer yes or no, with a 1 to 5 strength | **Counts towards Pass, both of these:** (a) the candidate gets **"yes" on at least half** of its answers; and (b) it gets at least as many "yes" answers as baseline (a) and as the rival (ties allowed). Failing either is Rework, "coherent but not gripping". The absolute "yes" rate and strengths also go to the CEO as evidence on his core promise ("reads like a proper airport thriller") |

*Anchor openings (pointer only; not copied into the repo).* The anchors are in the CEO's design chat, `C:\projects\Narra Tree\Narra User Onboarding Chat.txt`:
- **6/10:** the Helena opening at lines 1063 to 1071, scored by the CEO at line 1075.
- **9/10:** the Arthur Fenkle opening at lines 1474 to 1480, scored by the CEO at line 1483. He typed "9/1", and the reply confirms 9/10.

At rating time, QA presents them unlabelled from that file. If the CEO is a reader he will recognise his own anchors; that is fine, because the calibration exists to align other readers to his bar.

**Margins against the baselines (T4, set before any run)**

In **each** of the 3 paired runs on script B (same script, same moves, same narrator model):

- **Against baseline (b), module 7:** the candidate has **fewer** contradictions (major plus minor), and at least equal probe, character and thread scores.
- **Against baseline (a), whole novel:** the candidate has **no more** contradictions (ties allowed), and probe, character and thread scores no more than 1 below baseline (a) on each measure.

*Why "no worse" rather than "better" against baseline (a), accepted by the Tech Lead on condition R1.* A whole novel fits in the window, and on budget models it costs about the same as the candidate (5.3). The candidate's case against it is equal coherence with protection against drift, leaks and sequels outgrowing the window, not more coherence at the baseline's best. Requiring a strict win could kill a design that wins where it matters. The absolute thresholds still apply in full.

**Pre-registered outcomes**

| Result | Meaning |
| --- | --- |
| **Pass** | All of these: absolute thresholds and both margins met in 3 of 3 runs on script B, on the budget-tier narrator, within the cost and speed limits; **and (R1)** (a) on the rival's transcript, scored by the same judge over the same scenes (excluding any the rival blocked), the candidate has fewer major-plus-minor contradictions than the rival, and (b) in the blind read, the reader picks the candidate as keeping the story straighter than the rival in a majority of excerpts. The rival is **PLOT**, if its terms allow. PLOT has free-text input (confirmed by the Auditor), so script B's "say your own" turns can be played on it. If no rival's terms allow a play-through, the gate 3 pack says so, Pass rests on the blind read against baseline (a) alone, and the evidence is flagged as weaker |
| **Rework** | Any of these:<br>• thresholds and margins met in 2 of 3 runs;<br>• passes only on the quality-tier narrator (fails kill criterion 3 as priced, so it goes back as a cost problem);<br>• beats module 7 but not "no worse" than the whole novel (try the hybrid variant);<br>• **passes everything except R1**, which goes to the CEO as "coherent, but not visibly better than rivals" (kill criterion 1 leaning hit);<br>• **coherent, but the opening averages below 8/10**: a model or prompt problem, not a memory one. A likely fix is to write the opening alone on a quality model, which adds about $0.07 a novel;<br>• **coherent, but readers keep reading the candidate less often than baseline (a) or the rival**: "coherent but not gripping" |
| **Kill signal** | Either of these: (a) fails the absolute thresholds in 2 or more of the 3 budget-tier runs on script B, **and** step 2Q (4.2), if it was run, also failed on script A; or (b) can't beat module 7 on script B. If B fails but step 2Q was not run, the result is **Rework**, with the B result reported plainly. A kill signal is reported to the CEO at gate 3 as a hit on kill criterion 1 (no clear reason to choose Narra) |
| **Anything else** | Any result not listed above is Rework, called by the Tech Lead and Architect together and reported to the CEO |

**Order of precedence:** when more than one row applies, **Kill signal beats Rework, which beats Pass.**

**Which runs each measure uses:**
- Every coherence measure, cost, speed and both margins must hold in **each of the 3 runs**.
- The opening is **averaged across the 3 runs** (with no single opening below 7).
- "Would you keep reading?" is measured on **run 1 only**.
- Prose quality uses **10 sample scenes per system**.

**Reported alongside the pass/fail:** the long-novel stretch run of the candidate against baseline (a) over 90 scenes (contradictions, leaks, recall and cost per scene, in 15-scene blocks). It is the only direct evidence for whether either design weakens as the book gets longer.

**Fairness rules**

- **Choices that stop making sense (T9).** If the story has gone somewhere a scripted "say your own" no longer fits, that choice is logged and excluded for **all** systems in that comparison. A run with more than 6 excluded choices (10% of 60, the same proportion as before) is invalid and is re-run.
- **Three runs per system;** results only count if all are valid.
- **The long-novel stretch run** plays script B extended by 30 more scenes, written the same way. It is a trend check, not a pass/fail.

**Rival comparison and a visibility check (T8)**

- QA (not the builder) plays script B once, by hand, on **PLOT**, if its terms allow (QA checks them first). This costs £0 in cash. The play-through starts during step 2, so it doesn't hold up step 3. The transcript stays with QA, out of the builder's reach, and is scored only in step 3 by the frozen judge.
- **Blind side-by-side read:** a person who is not the builder (the CEO, if he wishes) reads about 5 matching excerpts from the candidate, baseline (a) and the rival, without labels, and says which keeps the story straight. This answers the Analyst's point that the difference only counts if readers can see it.

**One-line version:** two full-novel scripts (about 60 scenes each) written by someone other than the builder; the builder tunes on one and the scored runs use the other. Each script fixes every lock, every preview opened and every "say your own", with at least 30 planted facts, 8 returning characters, 6 threads, 15 returns, 10 probes, 5 traps and a fresh-process reload at scene 30. A judge scores the runs only after it has been validated: at least 9 of 10 planted contradictions, at least 4 of 5 planted leaks, and at least 80% of a person's driver marks.

Pass means all of these hold in **each of the 3 runs**, on the same budget narrator model as the baselines:
- 0 major contradictions and 0 major leaks;
- 6 or fewer minor contradictions, with no more than 2 in any 10 scenes;
- at least 90% probe and character recall, and at least 5 of 6 threads kept;
- fewer contradictions than module 7, and no more than the whole novel;
- the driver central in 3 to 12 of 60 scenes, at least once in the final third and never 3 in a row;
- the first word within 3 seconds of a lock on 9 in 10 scenes;
- £1.06 or less per novel;
- beating the rival (R1).

In addition:
- the opening averages **8/10 or better across the 3 runs**, with none below 7, rated by calibrated readers;
- on **run 1**, readers say they'd keep reading the candidate at least half the time, and no less often than the whole novel and the rival.

Kill signal beats Rework, which beats Pass.

### 4.2 Running the test in steps (CEO direction, 2026-12-04)

*Plain English.* The CEO asked for the test to be run a bit at a time rather than all at once, so that money isn't spent on a big run that then has to be repeated. The test is split into four **steps**. (They are called steps so they don't get mixed up with the pipeline's stages: the whole proof of concept is pipeline stage 3.) The first step costs nothing. Each later step has its own small budget, a test it must pass before the next step starts, and a rule for whether to stop, fix or carry on. The CEO releases money one step at a time. **Every pass mark in 4.1 applies unchanged.** Splitting the test into steps only changes when money is spent, not what counts as a pass.

| Step | What happens | AI spend | Exit test (must pass to move on) | Stop / fix / continue |
| --- | --- | --- | --- | --- |
| **Step 0. Build at no cost** | QA or the Product Manager write scripts A, B and C (rules below), the ledger rules and the 10 planted contradictions. The builder builds the test harness with a **stand-in narrator** that replays canned scenes, options and previews, so no AI calls are made. Module 7 is ported as baseline (b), adapted to scenes and with the column fix (C7). The judge's instructions are drafted and dry-run inside Claude Code sessions on the CEO's third trial transcript, which already has known errors (2.2). Before step 1: AI provider decision record, Security reports for any packages, keys in session environment variables, and each provider account's limit set to its share of the released tranche (split below) | **£0** (Claude plan only) | The harness plays a 60-scene script end to end on the stand-in, following the script's locks, previews and "say your own". It writes the story record on lock only, carries only locked text as history, survives a fresh-process reload at scene 30, logs cost and timing for every call, and stops itself when logged spend reaches the tranche. The Tech Lead signs off scripts A, B and C and the scoring rules. The judge dry-run finds the errors listed in 2.2 | No money at risk. Fix until met; then ask for the first tranche |
| **Step 1. Smoke test** | A 10-scene story on budget models: candidate and both baselines, with previews. The **real** scoring judge (the model that will be used in step 3) runs on these scenes and on a transcript copy with the 10 planted contradictions | **Tranche £5** (expected about £3 to £5, depending on retries) | The story record is written on lock and read back correctly every scene, including after a reload. No discarded preview text enters any system's history. The judge catches **at least 9 of 10** planted contradictions. Cost and speed are measured per scene | **Fix** and retry within the £5, up to 3 attempts. **Stop and report** if still failing: that means a plumbing or judge problem, not a verdict on coherence. **Continue** to step 2 when met. The CEO gets a short note either way |
| **Step 2. Rehearsal on script A** | (a) One full 60-scene run of all three systems on script A, judged on every scene; a person who is not the builder labels 20% of scenes to validate the judge. (b) A tuning loop on the candidate only, using **30-scene half-novels** and judging just the scenes with probes, returns, traps and the reload. (c) Confirmation: two consecutive full-novel candidate runs plus one full run of each baseline, judged on every scene. (d) **Freeze** (below). In parallel and at £0, QA starts the rival play-through on script B | **Tranche £20** (expected about £13 to £17: a about £4.30; b about £0.40 a round, up to 15 rounds; c about £5.80) | **Judge validated**: at least 80% of the person's contradictions found, no more than 20% false flags, 9 of 10 planted. **Candidate meets every absolute threshold in 4.1 and both baseline margins on script A in both confirmation runs**, within the cost and speed limits. The frozen record is written and checked by the Tech Lead | **Fix and re-run this step only.** **Stop early and report** if, after (a) and 5 tuning rounds, the candidate still has 3 or more major contradictions or is not ahead of module 7: the gap is too big to tune away. If the tranche is spent without passing, stop and report the breakpoints. The CEO chooses: one more step 2 tranche (about £20), the quality-tier diagnosis (step 2Q), or stop. A stop here is reported as Rework under the catch-all, with the evidence set out plainly; the CEO can still kill at gate 3 |
| **Step 2Q. Quality-tier diagnosis (only if step 2 fails)** | The same rehearsal on a quality-tier narrator, candidate and baseline (a) only, to learn whether the problem is the model or the design. The quality narrator comes from the narrator's provider, so the judge stays independent | **Tranche £20** (expected about £16 to £18) | Diagnosis only. **Passing here can never be a Pass**, because the quality tier fails kill criterion 3 (5.3). It tells us whether to rework the design or rethink the price | Report to the CEO with a recommendation |
| **Step 3. Scored test on hidden script B** | Runs only from the frozen record. 3 runs × 3 systems on script B, judged on every scene; the 90-scene long-novel run (candidate against baseline (a)); scoring of the rival transcript (already played by hand at £0 during step 2); the blind read; R1 | **Tranche £30** (expected about £20, including a reserve for one invalid run; the rest is slack) | The pre-registered outcomes in 4.1: Pass, Rework, Kill signal, or the catch-all | **No fixing in this step.** Once script B's results have been seen, B can't be used to test a fix, because the builder would then be tuning against it. The result is read straight from the outcomes table. The only re-run allowed is for an invalid run (more than 6 excluded choices), using the same frozen record. If the result is Rework, any fix needs spare script C and a new step 3 tranche, which is a fresh CEO decision |

**Freeze before script B is opened (M2).** At the end of step 2, and before anyone outside QA sees script B, the team writes down and dates a **frozen record** of:
- the candidate's full set-up: narrator and helper models and versions, all instructions (scene, options, previews), story-record layout, retrieval and check settings, and how many recent locked scenes are sent;
- the judge's instructions, model and version.

The Tech Lead checks it, and it is stored in the work folder before step 3 starts. Step 3 runs only from this record. A step 3 run that differs from it in any way is void. "No fixing" means no change to this record.

**Spare script C (M2).**
- **Written in step 0**, at the same time as A and B, by the same author (who is not the builder), to the same shape and counts.
- **Held exactly like B:** kept by QA, out of the builder's work folder and tools.
- **Used once only,** and only for a repeat of step 3 after a Rework result, with a fresh CEO decision and a new frozen record made before C is opened.
- **Once B's results have been seen, B becomes development material,** like A.
- **After C has been used there is no hidden script left.** Any further attempt needs a new script written by someone who is not the builder.

**Why this is safer as well as cheaper:**
- The things most likely to waste money are a broken harness, a judge that misses contradictions, and a design that is nowhere near the bar. These are caught at £0, £5 and early in step 2 respectively.
- The expensive full-novel judging of every scene is kept for the runs that decide something: the step 2 confirmation and step 3.
- The quality tier is only paid for if it is needed.

**Spend is enforced by tooling, not by trust.** The real control is the harness: it logs the cost of every call and stops itself when logged spend reaches the released tranche. The providers' own spending limits are a backstop only, because some providers apply them late or monthly.

**How each tranche is split between the two provider accounts.** The narrator and its helpers run on one provider; the judge runs on a different provider so that it stays independent. Long prose makes the narrator a larger share than in the old turn-based plan. Each account's limit is set to its share and never above it. Where a provider sells prepaid credit, we buy only that account's share.

| Step | Tranche | Narrator-provider account | Judge-provider account |
| --- | --- | --- | --- |
| 1. Smoke test | £5 | £1 | £4 |
| 2. Rehearsal | £20 | £9 | £11 |
| 2Q. Quality-tier diagnosis (if needed) | £20 | £15 | £5 |
| 3. Scored test | £30 | £10 | £20 |
| **First tranche (steps 1 and 2)** | **£25** | **£10** | **£15** |

Any unspent share stays unspent and is reported. It is not carried into the next step without the CEO releasing that step.

**The 10-working-day hard stop excludes waiting for the CEO.** The clock pauses at each stop-and-report while the team waits for the CEO's decision on the next tranche, and restarts when he decides. Waiting days are reported separately. So the hard stop limits the team's working time, and a slow decision doesn't eat into the test. All other P-002 time limits stay as the CEO set them.

---

## 5. Difficulty, unknowns and AI cost impact

### 5.1 Difficulty: HIGH

- **Engineering the layers:** medium. Every component is well documented and fits the default stack (Postgres with pgvector in Supabase, server-side AI calls from Next.js). "Lock = canon" gives a clean point at which to commit changes. No exotic technology is needed.
- **Keeping a full novel coherent:** high. Evidence: NCP-Bench (under adversarial player interventions, 42% commitment survival at 20 turns for the best model, and 40% to 68% fact conflict rates); persistent complaints from players of AI game and role-play products (AI Dungeon, Character.AI and others; not Narra's market, but the best available evidence on memory) despite years of work; the CEO's own trials. Both the bookkeeping and the checking are done by an AI that makes mistakes, and those mistakes compound over about 60 long scenes.
- **Doing it on a budget model:** high. At the cost limit, only budget-class narrators fit (5.3). Whether a cheaper model writes long, coherent, thriller-quality prose when given a good record is unknown.
- **Beating the rivals visibly:** high, and unproven. Narra's edge would have to come from doing the same building blocks better and proving it.

### 5.2 Main unknowns (what the proof of concept must find out)

1. **Accuracy of the bookkeeping.** How often does the update on lock miss a fact, invent one, or corrupt one, and does that compound over a full novel? *This is the biggest unknown.*
2. **Whether a budget narrator is enough.** Can a budget-class model, given a good record, keep a novel coherent, still read like a proper thriller, and write an opening that hits the CEO's 8/10 bar? This decides whether kill criterion 3 is hit. If only the opening falls short, writing the opening alone on a quality model is a cheap fallback (about $0.07 a novel).
3. **Whole novel or memory system?** At about 100,000 tokens, does the whole locked novel give recall as good as a curated record on a budget model? The test decides; either answer is useful.
4. **Branch leakage.** Do details from previews the reader didn't lock creep into the story?
5. **Picking the right memories.** Can retrieval bring back the fact that matters when it is implied rather than named ("the key from the safe")?
6. **Checker quality and cost.** Does a contradiction and leak check catch real errors without false alarms that make the prose flat or cautious?
7. **Reader freedom versus consistency.** How should the narrator handle "say your own" choices that assert false things, without feeling restrictive?
8. **Delay.** A full scene is about 2,000 tokens, about 20 to 40 seconds to write in full. Streaming shows the first words within seconds. Options and previews can be prepared while the reader reads (about 6 minutes a scene). The limit is the first word within 3 seconds of a lock.
9. **Judge reliability.** Our measurement depends on an AI judge. It is validated against human labels and planted contradictions before its scores count.

### 5.3 AI cost per scene, per novel, and kill criterion 3

*Plain English.* A finished novel costs about **£0.48 in AI on budget models** and about **£3.39 on quality models**. Most of that is simply writing about 90,000 words. Memory, options and previews add about half as much again. At £9.99 a month, budget models stay inside the 30% cost limit for up to about 5 novels a month per reader (4 through an app store). Quality models break it even at one novel a month.

*Technical detail.* Prices and the exchange rate ($1.30 to £1) are from `opportunity.md`. Budget set-up A is a gpt-5-mini narrator with gpt-5-nano helpers. Quality set-up B is a Claude Sonnet 5 narrator with Haiku 5.5 helpers, with Claude figures × 1.3. These are estimates for the proof of concept to replace with measured figures.

**Shape assumed** (directional):
- **Length:** 300 pages ≈ 90,000 words ≈ 120,000 output tokens of locked prose.
- **Scenes:** about 1,500 words (about 2,000 tokens) each, so about **60 scenes** per novel (range 45 to 90).
- **Per scene:**
  - narrator: about 10,000 in (4,000 cached: instructions, world, character) and 2,000 out;
  - rewrites: 10% of scenes;
  - options: about 6,000 in (4,000 cached) and 300 out;
  - previews as short teasers: about 6,000 in and 250 out each, averaging 1.5 per scene;
  - bookkeeping on lock: 5,000 in and 600 out, small model;
  - contradiction and leak check: 5,000 in and 200 out, small model;
  - consolidation every 5 scenes.
- **Setup** (world, character, blurb) is negligible.

| | Budget (A) | Quality (B) |
| --- | --- | --- |
| Narrator scene (+10% rewrites) | $0.0062 | $0.0361 |
| Options | $0.0012 | $0.0078 |
| Previews (1.5 teasers) | $0.0017 | $0.0110 |
| Bookkeeping, check, consolidation | $0.0010 | $0.0017 |
| **Per scene** | **about $0.010** | **about $0.057 × 1.3 = $0.073** |
| **Per novel (60 scenes)** | **about $0.62 (£0.48)** | **about $4.40 (£3.39)** |
| Long novel (90 scenes), for information | about $0.90 (£0.69) | about $6.60 (£5.08) |
| Floor: the locked prose alone (120,000 output tokens) | $0.24 | $1.56 |

- **Output now dominates.** About 70% of the narrator cost is writing prose, so the narrator's output price is the main lever and caching matters less than in a turn-based game.
- **Variations:** pre-generating all 3 teasers while the reader reads costs about $0.70 per novel on budget ($5.26 on quality). Full-scene previews (the locked one reused as the scene) cost about $0.78 per novel on budget.

**Kill criterion 3, per novel.** The limit at £9.99 is £2.50 a month (web) or £2.12 (app store, which takes 15%), from `opportunity.md`. Reading pace is our assumption, for the Analyst to test: typical 1 to 2 novels a month, heavy 4 to 6.

| Tier | Per novel | Novels a month within the limit (web / app) | Verdict at £9.99 |
| --- | --- | --- | --- |
| Budget | £0.48 | about 5.2 / 4.4 | **Met** for typical and most heavy readers; heavy-reader cap about 5 novels a month (web) or 4 (app) |
| Quality | £3.39 | under 1 / under 1 | **Hit** even at one novel a month. At £14.99 (limit £3.75 web / £3.19 app), one novel a month fits on the web only |

- **Per-novel pricing break-even** (30% rule, before VAT): at least £1.60 per novel on budget, and at least £11.30 on quality. Pricing is the CEO's decision; this goes to the Analyst.
- **The test's cost pass mark (Ruling 2):** £1.06 or less per novel (app store at 2 novels a month), or £1.25 if web-only. The budget tier (about £0.48) passes with room to spare. The quality tier (about £3.39) fails.
- *Superseded:* my earlier turn-based figures (cost multipliers of 2.4x and 2.5x per turn, and heavy-play caps in turns a month; rows C1, C2 and F1) assumed short replies to typed actions. They no longer describe the product and are kept only in the change log.

**Against sending the whole locked novel every time (baseline (a)).**
- **Fit:** a 60-scene novel is about 120,000 tokens, well inside a 400,000-token window. The old "hard ceiling" argument mostly falls away for a single novel; it still applies to sequels and series.
- **Cost on budget:** the cached whole-novel approach is about **$0.90 to $1.00 per novel**. That includes the options and preview calls, which also re-read the book, and a full-price resend at each session start after the cache expires. This is close to the memory design's $0.62, and both pass the cost mark.
- **Cost on quality:** it is much dearer, because about 2.5 calls a scene each re-read the book at Sonnet prices.
- **So on budget models, the choice rests on recall quality at around 100,000 tokens,** which "Lost in the Middle" and "Context Rot" say falls with length, and which varies by model. The test decides. "Whole novel plus a story record used for checks" (the hybrid, 3.3 point 7) is an acceptable outcome.

### 5.4 Proof-of-concept AI spend, in steps

*Plain English.* We expect the steps to cost **about £36 to £42** in total. The money is released in three tranches that add up to at most **£55**: £5, then £20, then £30. The difference is slack for retries, mostly in step 3. The overall ceiling is £100, and the worst case (every tranche, including the quality-model check and a second rehearsal) is £95.

| Step | Expected spend | Tranche (most that can be spent) | Notes |
| --- | --- | --- | --- |
| Step 0. Build | £0 | £0 | Claude plan only; no API calls |
| Step 1. Smoke test (10 scenes) | about £3 to £5 | £5 | Up to 3 attempts |
| Step 2. Rehearsal on script A | about £13 to £17 | £20 | Full-novel rehearsal, half-novel tuning rounds, two full confirmation runs, judge validation and the freeze; the rival play-through runs alongside at £0 |
| Step 3. Scored test on script B | about £20 | £30 | Includes the 90-scene long-novel run, rival scoring and a reserve for one invalid run; about £10 of slack |
| **Planned path (steps 1 to 3)** | **about £36 to £42** | **£55** | Split between the two provider accounts as in 4.2 |
| If needed: step 2Q quality-tier diagnosis | about £16 to £18 | £20 | Only if step 2 fails |
| If needed: a second step 2 tranche | about £13 to £17 | £20 | Only if step 2 fails and the CEO chooses to continue |
| **Worst case (all tranches released and spent)** | | **£95** | Under the £100 ceiling |

**First tranche to ask the CEO for: £25**, covering steps 1 and 2: £10 on the narrator-provider account and £15 on the judge-provider account. It has no slack: step 1 is at most £5 and step 2 at most £20, and the harness stops at those amounts. The team must stop and report to the CEO after step 1 (a short note, not a new approval), and goes into step 2 only if step 1's exit test is met. If the CEO prefers, he can release £5 for step 1 alone and decide on step 2 after the report, at the cost of one extra approval and a day or two of waiting.

**Overall ceiling: £100** (down from the earlier £150). Anything above it (for example, a repeat of step 3 on spare script C after a Rework result) is a fresh CEO decision. There is a stop-and-report at the end of every step.

**Working behind the step figures** (budget tier; judge on a mid-size model at about $0.02 a judged scene, because it reads about 2,000-token scenes plus the ledger; $1.30 to £1):

| Item | Approx. cost |
| --- | --- |
| One 60-scene run: candidate / whole novel / module 7 | $0.62 / $0.95 / $0.50 |
| Judging one 60-scene run: every scene / only the scenes with probes, returns, traps and the reload (about 40%) | $1.20 / $0.48 |
| Step 1: 10 scenes × 3 systems, judging, planted-contradiction check, up to 3 attempts | about $4 to $6.50 (≈ £3 to £5) |
| Step 2: full rehearsal ($5.60) + up to 15 half-novel tuning rounds ($0.55 each) + confirmation ($7.50) | about $17 to $22 (≈ £13 to £17) |
| Step 3: 9 scored runs judged in full ($16.80) + 90-scene long-novel run ($5.90) + rival scoring ($1.20) + reserve for one invalid run ($1.80) | about $26 (≈ £20) |
| **Steps 1 to 3 together** | **about $47 to $54 (≈ £36 to £42); tranches total £55** |
| Step 2Q: quality-tier rehearsal, candidate and whole novel ($13 to $15) + 3 half-novel tuning rounds ($8.40) | about $21 to $23 (≈ £16 to £18) |

*Earlier estimates* (single request of £80 to £150; turn-based steps of £35 to £41) are superseded and kept only in change-log rows C8, S1 and F1.

**Recommendation for the CEO's spend decision:** release **£25** first (steps 1 and 2, with a report after step 1). Release step 3 (£30, expected spend about £20) only after step 2's exit test is met and the frozen record has been checked. The overall ceiling is **£100**. The amounts are the CEO's decision. New API keys go only in session environment variables (standard 7), and any SDK or package the test harness installs needs a Security report first (standard 8).

---

## 6. Recommendation

1. **A stage 3 proof of concept should be required.** It should be a narrow technical proof: no accounts, no billing, no polished interface, no real customer data, nothing public. A script plays the full-novel coherence test against a minimal narrator, story record and checker, and against the two baselines. The Tech Lead estimates about 2 weeks elapsed (8 to 12 agent working days), with a hard stop at 10 working days and the result reported as-is. Days spent waiting for the CEO's decision on a tranche don't count towards the 10 days; they are reported separately (4.2).
2. **The riskiest assumption it must prove:**
   > *A story record (characters, facts, items, threads), updated automatically each time the reader locks a scene, stays accurate enough over a full novel of about 60 scenes, including discarded branches and a fresh-process save-and-return, that a **budget-class narrator** meets the thresholds in 4.1 on a script the builder has never seen. It must also cost no more than £1.06 per novel (£1.25 if the CEO chooses web-only).*

   Passing only on a premium narrator counts as a fail on kill criterion 3. If the whole-novel baseline proves as coherent at a similar cost, that is a valid finding, and the design follows it.
3. **It must also show the difference is visible:** in the blind side-by-side read against the whole-novel baseline and the rival (PLOT, if its terms allow), a person can tell which keeps the story straight.
4. **Kill or rework signal:** set out in the pre-registered outcomes in 4.1. A kill result counts as a hit on kill criterion 1 at gate 3.
5. **Before stage 3 starts:**
   - CEO release of the first spend tranche (£25 for test steps 1 and 2, within an overall ceiling of £100; see 4.2 and 5.4). Test step 0 (£0) can start as soon as gate 2 is passed;
   - a decision record choosing the AI provider(s), because the default stack doesn't cover one;
   - a Security report for any package the harness installs;
   - Security closing the old keys in the prototype files (already flagged by the Analyst);
   - QA (or the Product Manager) writing scripts A, B and C and holding B and C away from the builder;
   - QA checking PLOT's terms allow a scripted play-through.
6. **Data note for later:** the story record will hold text readers write through "say your own", which may include personal details. If the CEO confirms the proposed line (passed branches visible in the tree as dead ends, never fed to the narrator), passed-branch text is stored for display only, in the same separated tables. If he prefers that they aren't kept, they need not be stored beyond the session, which reduces what is stored. When this is designed, those tables follow decision 0010 (each customer's data separated at database level, on every table, with tests). The embedding and AI providers are outside services that will receive reader text, so they need listing in the plan's data table.

---

## 7. Sources

Outside sources (fetched or searched 2026-12-04). "Verified" means the Tech Lead checked the wording against the live page on 2026-12-04.

- AI Dungeon help, "Why does the AI forget or mix things up?" (wording verified): https://help.voyage.io/faq/why-does-the-ai-forget-or-mix-things-up (redirected from help.aidungeon.com)
- AI Dungeon help, "What is the Memory System?" (six actions per memory, verified by the Tech Lead): https://help.aidungeon.com/faq/the-memory-system
- AI Dungeon help, context composition: https://help.aidungeon.com/faq/what-goes-into-the-context-sent-to-the-ai
- AI Dungeon Story Cards: https://help.aidungeon.com/faq/story-cards
- r/AIDungeon, "Dungeon AI's memory system is bad" (Feb 2025, via mirror): https://axebps-redlib.hf.space/r/AIDungeon/comments/1ivhg9n/dungeon_ais_memory_system_is_bad
- TV Tropes, AI Dungeon 2 (paraphrased): https://tvtropes.org/pmwiki/pmwiki.php/VideoGame/AIDungeon2
- NovelAI Lorebook docs: https://docs.novelai.net/en/text/lorebook
- NovelAI Story Settings (Memory, Author's Note): https://docs.novelai.net/en/text/editor/storysettings
- SillyTavern World Info: https://docs.sillytavern.app/usage/core-concepts/worldinfo/
- SillyTavern Data Bank / Vector Storage: https://docs.sillytavern.app/usage/core-concepts/data-bank/
- SillyTavern Chat Vectorization: https://docs.sillytavern.app/extensions/chat-vectorization/
- Friends & Fables help, "What game state can ACE see / update?" (captured through a summarising fetch; script-loaded page, not re-verified): https://help.fables.gg/articles/4035786-what-game-state-can-ace-see-update
- Friends & Fables help, Memories: https://help.fables.gg/articles/2838157-memories
- Friends & Fables patch notes (working context, planning): https://fables.gg/patch-notes/franz-20-working-context-lore-improved-planning-and-more
- Character.AI memory complaints (third-party, indicative): https://www.roborhythms.com/character-ai-adds-chat-memories/ and https://www.roborhythms.com/why-character-ai-memory-broken/
- Ma et al., "Can LLM Agents Stick to the Script? A Benchmark for Long-Horizon Consistency in Interactive Narratives" (NCP-Bench, accepted to ICML 2026; figures are under adversarial player interventions): https://arxiv.org/abs/2608.08160
- Li et al., "Lost in Stories: Consistency Bugs in Long Story Generation by LLMs" (ConStory-Bench; venue unverified): https://arxiv.org/abs/2603.05890
- Ahuja, Sclar, Tsvetkov, "Finding Flawed Fictions" (CoLM 2025): https://arxiv.org/abs/2504.11900
- Liu et al., "Lost in the Middle: How Language Models Use Long Contexts" (TACL 2024): https://arxiv.org/abs/2307.03172
- Chroma, "Context Rot" (July 2025): https://research.trychroma.com/context-rot
- Fiction.LiveBench (via Epoch AI): https://epoch.ai/benchmarks/fictionlivebench
- Packer et al., "MemGPT: Towards LLMs as Operating Systems": https://arxiv.org/abs/2310.08560 ; Letta docs: https://docs.letta.com/letta_memgpt
- Anthropic pricing and prompt caching: https://platform.claude.com/docs/en/about-claude/pricing and https://platform.claude.com/docs/build-with-claude/prompt-caching
- Model prices, exchange rate and price limits: `work/P-002/opportunity.md` (OpenAI, Claude and Google pricing pages, 2026-12-04)
- Cited from prior knowledge, not re-fetched today: Park et al., "Generative Agents" (arXiv 2304.03442); Yang et al., Re3 (arXiv 2210.06774) and DOC (arXiv 2212.10077).

## 8. What I read

| File | Read in full? | Notes |
| --- | --- | --- |
| `Narra ST\7NarraRecapWriter.html` | Yes: the whole file, including the script block (lines 295 to 964) | Narrator plus separate recap writer; reads the `canon` column |
| `Narra ST\6NarraRevisedDesignOpenAICall.html` | Markup and script in full (lines 250 to 855). CSS styling (lines 1 to 249) skipped as instructed | Narrator writes prose and recap in one call; reads the `canon_json` column |
| `Downloads\THIRD Narrative test.md` | Yes: all 2,279 lines, in five chunks | Ends in the size error |
| `work/P-002/brief.md` | Yes | The CEO's description of the product |
| `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md` | Yes, including sections 9.1 to 9.5 | The checks and rulings this note answers |
| `work/P-002/opportunity.md` | Cost section (lines 100 to 139) | Prices, exchange rate and limits |
| `work/P-002/ceo-design-notes.md` | Yes | The CEO's design notes: opening bar, driver ≠ goal, recap rules |
| `C:\projects\Narra Tree\Narra User Onboarding Chat.txt` | **No**: only lines 1476 to 1491, plus a search for the two anchor openings and the CEO's scores (around lines 892 to 1098 and 1445 to 1488) | Used only to confirm the pointers to the anchor openings; nothing copied |
| `decisions/log.md` entries 0036 to 0038 | Those entries in full | Gate 1 and conditions |
| `decisions/0001-default-stack.md` | Yes | Stack check |
| Opportunity Analyst session 1 notes | First 60 lines, plus the cost section (lines 142 to 187) | Superseded by `opportunity.md` for costs |
| `First Narrator Trial.txt`, modules 4 and 5, other prototypes and onboarding files | **Not read** | Outside my brief. Facts about them come from the Analyst's notes and are attributed to them |

I did not read `decisions/0010`, `templates/plan.md`, `handoffs.md` or the charter for this note, because it is a stage 2 risk assessment rather than a plan. They will be read before any stage 3 or MVP plan.
