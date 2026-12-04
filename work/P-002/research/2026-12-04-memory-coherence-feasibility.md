# Memory and story coherence: technical feasibility for Narra StoryTree (P-002)

- **Owner:** Architect
- **Date:** 2026-12-04 (revision 2, after the Tech Lead's check)
- **Stage:** 2 (Opportunity). This is a risk assessment, not a design or build plan. Design comes after gate 2.
- **Why this exists:** At gate 1 (decision 0037) the CEO ranked **memory persistence** and **story coherence over long play** as the biggest threats to Narra. This note says how hard they are, what it would take to beat them, and how we would prove it.
- **Companion work:** the Opportunity Analyst's notes (`work/P-002/research/2026-12-04-opportunity-research.md`) cover market, rivals, pricing, AI cost per player and UK safety rules. This note does not repeat them. All cost figures here use the Analyst's model prices and play levels (section 3.3 of those notes), so the two notes can be read together.
- **Checked by:** Tech Lead, `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md`. Verdict: accepted with changes. All eight changes are applied in this revision (see the change log below). Not committed.

> **About the CEO's material.** His prototypes and trial transcripts are treated as evidence of intent and as a record of where memory held or broke. They are not a spec. His choices of AI model, storage and steps are not requirements.

### Change log (Tech Lead check, changes C1 to C8)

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
| L1 | Recommended: tranche split between the two provider accounts | **Done.** Step 1: £1 narrator account / £4 judge account; step 2: £5 / £15; step 2Q: £8 / £7; step 3: £5 / £25. First tranche: £6 / £19. The harness's stop on logged cost is the real control; provider limits are a backstop | 4.2, 5.4 |
| L2 | Recommended: start the rival play-through during step 2 | **Done.** QA starts it in step 2 at £0. The transcripts are held by QA and scored only in step 3 by the frozen judge | 4.1, 4.2 |
| F1 | Business Case Analyst: the step figures didn't add up to the stated total; limit figures out of date | **Done.**<br>• **Step costs:** each step now shows its expected spend and its tranche separately: step 1 about £3 to £5 (tranche £5), step 2 about £14 to £18 (£20), step 3 about £18 to £19 (£30). Expected total about **£35 to £41**; the tranches add up to at most **£55**; the difference is slack, mostly in step 3. The old "£45 to £55" (and S1's figures) are replaced. The ceiling stays £100, and the worst case with step 2Q and a second step 2 is £90. Fixed in sections 1, 4.2 and 5.4.<br>• **Exchange rate:** working now uses $1.30 to £1, as `opportunity.md` does.<br>• **Limits:** the cost limit is now $3.25 (web) and $2.76 (app store) at £9.99, from `opportunity.md`, replacing "$3.90 at $12.99" and "$3.33". Heavy-play caps are updated to about 1,050 / 1,480 turns (web) and 890 / 1,250 (app store).<br>• **No pass mark changed.** The step 3 cost guardrail stays at £2.50 per typical month; the app-store case (£2.12) is tighter and is reported alongside it | 1, 4.2, 5.3, 5.4 |
| B1 | Re-check for the CEO's brief (scene-by-scene reading experience, 3 options plus "say your own", previews, lock = canon, about 300 pages) | **Done.** New "Revision for the CEO's brief" section at the top.<br>• **Cost per novel:** about £0.48 on budget, £3.39 on quality (range £0.35 to £0.69 and £2.54 to £5.08).<br>• **Kill criterion 3:** met on budget up to about 5 novels a month (web) or 4 (app); hit on quality at £9.99.<br>• **Memory and test:** the record is written on lock only. New leakage measure: 0 major leaks from discarded branches. The script becomes about 60 scenes using a fixed choice rule plus "say your own". The whole novel fits in context, so baseline (a) is a strong contender.<br>• **Spend:** expected £36 to £42; tranches unchanged; step 2Q tranche £15 → £20 (account split £11 / £9); worst case £95, ceiling £100.<br>• **Pass marks:** all kept, plus the new leakage measure. A proposal to allow 6 minor contradictions per novel is waiting for the Tech Lead; the bar stays at 3 until then. The cost guardrail is restated per novel (£1.25 at 2 novels a month).<br>• **Rivals:** the CEO has ruled out the old comparators; the Analyst is to name the closest products in the new category for R1 | Revision section, 1, 4.2, 5.4 |
| L3 | Recommended: do CEO wait days count towards the 10-day hard stop? | **Done: they don't.** The clock pauses at each stop-and-report until the CEO decides; waiting days are reported separately | 4.2, 6 |

---

## Revision for the CEO's brief (2026-12-04)

*Read this first. It updates sections 1, 4 and 5 for the product the CEO has now described (`work/P-002/brief.md`). Where it conflicts with them, this section wins.*

**What changed.** Narra isn't a short-reply, typed-action game. It is a **reading experience**:
- it is written scene by scene, in long prose;
- each scene ends with 3 options plus "say your own";
- the reader can preview where a branch leads before locking it;
- locked scenes become canon (the "trunk"), and branches that aren't locked are thrown away;
- a full story should feel like a roughly 300-page thriller.

### R.1 Plain English

- **Cost per finished novel:** about **£0.50 on budget AI models** and about **£3.40 on quality models**. Most of that is simply writing about 90,000 words of prose. Memory, options and previews add about half as much again.
- **Kill criterion 3 (AI cost under 30% of price):** on budget models it is comfortably met, up to about 5 novels a month per reader at £9.99 (about 4 through an app store). On quality models, even one novel a month breaks the limit at £9.99. That would need a higher price, or charging per novel. Pricing is your decision; the figures are below.
- **"Lock = canon" helps.** The story record only changes once per scene, when you lock it, using the final text. Previews and discarded branches never change it. That makes the memory simpler and easier to test. It adds one new thing to check: nothing from a discarded branch may leak into the story.
- **A whole novel now fits in a modern AI's memory** (about 120,000 tokens), so simply giving the AI the whole book becomes a serious option. We should let the test decide between that and the memory design. This is already set up: the whole-story baseline is treated as a real contender.
- **Proof-of-concept spend:** expected about **£36 to £42**, up from about £35 to £41. The released amounts are unchanged at £5, £20 and £30. Only the optional quality-model check rises, from £15 to £20, and the worst case stays under the £100 ceiling.

### R.2 Technical detail

**Shape assumed** (directional, to be measured):
- **Length:** 300 pages ≈ **90,000 words ≈ 120,000 output tokens** of locked prose.
- **Scenes:** about 1,500 words (about 2,000 tokens) each, so about **60 scenes** per novel. The range is 45 to 90, depending on scene length.
- **Per scene:**
  - narrator: about 10,000 in (4,000 cached: instructions, world, character) and 2,000 out;
  - rewrite after a failed check: 10% of scenes;
  - options call: about 6,000 in (4,000 cached) and 300 out;
  - previews as short teasers: about 6,000 in and 250 out each, averaging 1.5 per scene;
  - bookkeeping on lock: 5,000 in and 600 out, small model;
  - contradiction check on every scene: 5,000 in and 200 out, small model;
  - consolidation every 5 scenes.
- **Setup** (world, character, blurb) is negligible.
- **Prices and exchange rate** are from `opportunity.md` ($1.30 to £1; Claude figures × 1.3).

**(a) Cost per scene and per novel**

| | Budget (gpt-5-mini narrator, gpt-5-nano helpers) | Quality (Sonnet 5 narrator, Haiku 5.5 helpers) |
| --- | --- | --- |
| Narrator scene (+10% rewrites) | $0.0062 | $0.0361 |
| Options | $0.0012 | $0.0078 |
| Previews (1.5 teasers) | $0.0017 | $0.0110 |
| Bookkeeping, check, consolidation | $0.0010 | $0.0017 |
| **Per scene** | **about $0.010** | **about $0.057 × 1.3 = $0.073** |
| **Per novel (60 scenes)** | **about $0.62 (£0.48)** | **about $4.40 (£3.39)** |
| Range, 45 to 90 scenes | $0.45 to $0.90 (£0.35 to £0.69) | $3.30 to $6.60 (£2.54 to £5.08) |
| Floor: the locked prose alone (120,000 output tokens) | $0.24 | $1.56 |

- **Output now dominates.** About 70% of the narrator cost is writing prose. So caching matters less than in the old turn-based model, and the narrator's output price is the main lever. Shorter novels cost proportionally less; shorter scenes don't save much.
- **Pre-generating all 3 teasers while the reader reads** (a scene takes about 6 minutes to read, which hides all waiting time) costs about $0.70 per novel on budget and $5.26 on quality.
- **Full-scene previews** (the locked one reused as the scene) cost about $0.78 per novel on budget. Short teasers are the cheaper default.

**(b) Kill criterion 3, per novel**

The limit is unchanged: £2.50 a month (web) or £2.12 (app store) at £9.99, from `opportunity.md`. Reading pace is our assumption, for the Analyst to test: typical 1 to 2 novels a month, heavy 4 to 6.

| Tier | Per novel | Novels a month within the limit (web / app) | Verdict at £9.99 |
| --- | --- | --- | --- |
| Budget | £0.48 | about 5.2 / 4.4 | **Met** for typical and most heavy readers; cap at about 5 novels a month (web) or 4 (app) |
| Quality | £3.39 | under 1 / under 1 | **Hit** even at one novel a month. At £14.99 (limit £3.75 web / £3.19 app), one novel a month fits on the web only |

- **Per-novel pricing break-even** (30% rule, before VAT): at least £1.60 per novel on budget, and at least £11.30 on quality. Pricing is the CEO's decision; this goes to the Analyst.
- **Better than the turn-based estimate:** a typical month on budget was about £1.43 (600 turns); it is now £0.48 to £0.96. Fewer, longer calls cost less than many short ones.
- **The verdict is the same as before, but clearer:** budget tier meets the limit, quality tier doesn't. Unknown 2 (can a budget narrator hold coherence?) stays the riskiest point. Long, high-quality prose from a budget model is now also a quality question, which the blind read covers.

**(c) Memory design and the coherence test**

- **Simpler memory.** The story record is written only on lock, from the final locked text. Previews and options **read** the record but never write to it. Discarded branches therefore need no roll-back.
  - The CEO's "look back down the tree" view is just the trunk plus the locked choice at each fork. Unlocked branches aren't stored beyond the session, which also means less personal data to keep.
  - The commit point is clean and testable: one record update per scene.
- **New failure mode: branch leakage.** A fact invented in a preview that the reader didn't lock may later appear as if it happened. The test adds a **leakage measure: 0 major leaks** (judged against the transcript of discarded previews). This is an addition; no existing pass mark is weakened.
- **The whole novel now fits in context** (about 120,000 tokens, well inside a 400,000-token window). The "hard ceiling" argument in 5.3 mostly falls away for a single novel; it still applies to sequels and series.
  - **Cost on budget:** the cached whole-novel approach is about $0.90 to $1.00 per novel, including a full-price resend at each session start after the cache expires. That is close to the memory design's $0.62.
  - **Cost on quality:** it is much dearer, because 2.5 calls per scene each re-read the book.
  - So on budget models the deciding question is **recall quality at around 100,000 tokens**, which "Context Rot" says falls with length and which varies by model. The test already treats baseline (a) as a real contender. A Pass for "whole novel plus a story record used for checks" is an acceptable outcome; the hybrid (3.3, point 7) becomes the natural candidate.
- **Test script changes** (written in step 0, at no cost):
  - **Unit:** 100 turns becomes about **60 scenes** (a full novel), with the reload at scene 30.
  - **Reader choices:** a fixed script can't pick generated options by their content. So the script follows a fixed choice rule (for example, option 2, 1, 3, ... by position). It uses **"say your own"** for every planted fact, return, trap and steer, so planted material stays under our control.
  - **Probes:** asked out of band (outside the story) through the same context assembly the narrator uses. The pass mark is unchanged (9 of 10).
  - **Characters and threads:** characters are reintroduced after at least 10 scenes away; returns come at gaps of 5 to 40 scenes.
  - **Scope:** only the locked trunk is scored for contradictions; previews are scored only for leakage.
- **Pass marks.** All are kept, with one proposal for the Tech Lead.
  - *Proposal:* "3 or fewer minor contradictions" was set for about 12,000 words of short replies. A novel is about 90,000 words. I propose **6 or fewer minor per novel**, which is still stricter per word than before.
  - **Until the Tech Lead agrees, the bar stays at 3.**
  - "0 major" is unchanged.
  - The cost guardrail stays **£2.50 per typical month**, now measured as cost per novel × 2 (the assumed typical pace), so **£1.25 or less per novel**. The budget tier (about £0.48) passes; the quality tier fails, as before.
  - Speed: first word of the locked scene within 3 seconds (instant if a preview is reused).
- **Rivals (R1).** The CEO has said AI Dungeon, Character.AI, Friends & Fables and Hidden Door are not comparable ("thats not what this is"). The rival play-through therefore needs the closest products in the new category, which the Analyst should name. If none is suitable, R1's fallback applies: Pass rests on the blind read against baseline (a), flagged as weaker evidence.

**(d) Proof-of-concept spend**

- **Per run (budget tier):** a 60-scene, 3-system run costs about $2.00. Judging is about $0.02 per scene, because the judge reads 2,000-token scenes plus the ledger: about $1.20 per system run. A full 3-system judged run is about $5.60, against $4.50 before.
- **Cheaper tuning:** step 2 tuning rounds use **30-scene half-novels** (about $0.55 each), with full novels kept for the rehearsal run and the two confirmation runs.
- **The 200-turn stretch run** becomes a **90-scene "long novel"** run (candidate against baseline (a)).

| Step | Expected (was) | Expected (now) | Tranche |
| --- | --- | --- | --- |
| 1. Smoke test (10 scenes) | £3 to £5 | £3 to £5 | £5 (unchanged) |
| 2. Rehearsal | £14 to £18 | £13 to £17 | £20 (unchanged) |
| 3. Scored test | £18 to £19 | about £20 | £30 (unchanged) |
| **Steps 1 to 3** | **£35 to £41** | **£36 to £42** | **£55 (unchanged)** |
| 2Q quality diagnosis (if needed; candidate and baseline (a) only) | about £13 | about £16 | **£20 (was £15)**: narrator account £11, judge account £9 |
| Worst case (all tranches, including 2Q and a second step 2) | £90 | **£95** | Ceiling £100 unchanged |

First tranche unchanged: **£25** (steps 1 and 2).

---

## 1. Plain-English summary for the CEO

**Difficulty: HIGH.** Not because nobody knows how to build memory for AI stories (the building blocks are well known and widely used) but because nobody has clearly *solved* it. Every rival's players still complain that the story forgets. In a 2026 research test where a player actively tried to break the story, even the best AI model kept its story promises in only 42% of runs after 20 turns. Getting to "good enough" is a medium-sized job. Getting to "noticeably better than the rivals", which is what Narra needs in order to stand out, is the hard part, and we can't know whether we can do it until we try.

**The four things that matter most**

1. **The AI has no memory of its own.** Each turn, it only knows what we send it. So "memory" is really a bookkeeping job: deciding what to write down after each turn, and what to show the narrator before the next one. Your trials show both ways this goes wrong. In the chat trials, sending the whole story every turn grew until it hit your account's size limit and the story stopped (about 30,000 tokens, after roughly 30 actions). In the prototypes, sending only a short scene note means the narrator forgets everything else, including the long-term "canon", which in the current code it only sees on the first turn.
2. **What works is a layered approach.** The approach that works best keeps a proper story record in the database (characters, facts, items, open plot threads), keeps the last few turns word for word, looks up older details when they become relevant, and runs a cheap second AI pass each turn to update the record and catch contradictions. Each layer is a known technique. The risk is in how accurately the AI keeps the record up to date over hundreds of turns, because small errors build up.
3. **Good memory costs about two and a half times as much per turn as the Analyst's basic estimate, and that tightens the AI cost limit (kill criterion 3).** On budget AI models, typical players stay under the 30% limit but heavy players go over, unless heavy play is capped at roughly 900 to 1,500 turns a month (lower if sold through an app store). On quality models, every level of play goes over. So the proof of concept must find out whether a *budget* narrator, given a good story record, can keep the story coherent. That is now as important as coherence itself. And simply resending the whole story (with the provider's discount for repeated text) is actually cheaper for the first 100 to 200 turns. The reasons to build proper memory are that Narra stories are meant to run for weeks, beyond any model's size limit, and that AI gets worse at using very long inputs.
4. **Coherence can be measured, so we can prove it before building.** I propose a 100-turn test story, planted with facts, characters and plot threads, then scored for contradictions, forgotten characters and dropped threads, with a save-and-come-back break in the middle. The builder develops against one script; the pass/fail uses a second, hidden script written by someone else. A proof of concept either passes or doesn't.

**Recommendation:** make the stage 3 proof of concept **required**, and make it about this one question. The riskiest assumption is: *"An automatically maintained story record stays accurate enough over 100+ turns that a budget-priced narrator makes no more than a handful of contradictions, at a cost that keeps a typical player under the limit."* If that fails, Narra has no edge over the rivals at a price that works, and you should know before we build anything else.

**Decision you will be asked for later (not now):** the proof of concept needs paid AI calls. Your spend limit for agents is £0 and you have deleted the old keys, so this will come to you as a spend request at gate 2. As you asked, the test is run in steps so that money is released a little at a time and nothing big has to be redone. Building the test costs nothing. Then come a smoke test (up to £5), a rehearsal (up to £20) and a final scored test (up to £30), each with a pass mark before the next step starts. We expect to spend **about £36 to £42** (updated for your brief; see the revision section). The three amounts released add up to at most **£55**, which leaves room for retries. There is an overall ceiling of **£100** (down from £150) if something needs a second try. The first request would be **£25** (smoke test and rehearsal), with a report to you after the smoke test.

---

## 2. What goes wrong in long AI stories, and why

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

- **Context windows are finite, and cost grows with length.** If the whole transcript is resent, input grows each turn (about 850 tokens per exchange in the third trial: 30,193 tokens after about 35 exchanges). Caching softens the cost but not the growth (section 5.3).
- **Long context is not used evenly.** Models recall facts at the start and end of the input better than facts in the middle (Liu et al., "Lost in the Middle", TACL 2024). Chroma's 2025 "Context Rot" study of 18 models found reliability falls as input grows, even on trivial tasks. Fiction.LiveBench shows the best 2025 to 2026 models now stay above 90% comprehension at long lengths, but results vary widely between models and lengths.
- **Summaries are lossy and compound.** See point 5 above.
- **No contradiction check by default.** Nothing in a plain narrator call compares new prose against established facts. The NCP-Bench study (ICML 2026) put leading models through interactive narratives in which a player agent made adversarial interventions. It measured fact conflict rates of 40% to 68%, the best model (GPT-5.2) kept its commitments in only 42% of runs after 20 turns, and the authors note that "high linguistic quality does not guarantee commitment preservation". In other words, fine prose can still break the story. Normal play is gentler than this test, so these are worst-case figures, but Narra's players will also act freely.
- **The model goes along with the player.** Models adopt what the player asserts (the owl's gender is a mild case). Interactive fiction gives players unlimited freedom to steer, which is exactly what breaks commitments in NCP-Bench.

---

## 3. Current approaches and how mature each is

### 3.1 Plain English

No single trick solves memory. Every serious product stacks several. The table rates each one: **mature** (widely used in shipped products, well documented), **established** (used in products but with known gaps), or **emerging** (mostly research, or early in products).

| Approach | What it does | Maturity | Good at | Weak at |
| --- | --- | --- | --- | --- |
| **Send everything (long context)** | Resend the full story each turn | Mature | Short to medium stories; perfect recall while it fits; cheap with caching for the first 100 to 200 turns | Cost per turn rises with length; hits the model's size limit; recall worsens in the middle of long inputs |
| **Prompt caching** | The provider stores the unchanging front part of the prompt so resends are cheap | Mature | Cutting the cost of repeated text: reads cost 10% or less of normal input on current models, 50% on GPT-4o | Not memory at all; a cost tool. Only helps if the front part stays identical, and the cache expires within minutes to about an hour |
| **Rolling summary or recap** | Summarise older turns and send the summary | Mature, widespread | Keeping the broad plot | Lossy; errors compound; drops minor facts that later matter |
| **Keyword-triggered lore cards** | Fact cards inserted when their name comes up | Mature | Cheap, predictable, reliable for named things | Fires only when the keyword appears; someone has to write the cards |
| **Structured story record (canon store)** | Database of characters, places, items, facts, threads, updated each turn | Established | Hard facts (who, what, where, has what); checkable by code | Accuracy depends on the AI that updates it; deciding what to show each turn |
| **Retrieval memory (search past turns)** | Store past turns and facts; fetch the most relevant ones each turn | Established | Bringing back old details on demand | Finds what sounds similar, not always what matters; can miss facts implied rather than named |
| **Entity or relationship graph** | Facts stored as links between characters, places, items | Emerging to established | "Who knows whom, who owes what"; choosing context by relationships | More engineering; extraction errors |
| **Self-managing memory (agent edits its own memory)** | The AI decides what to save and look up using tools | Emerging | Flexible, long-running memory | Extra calls and delay; harder to predict and test |
| **Plot planner or outline** | An act-and-beat plan the narrator steers towards | Emerging (in research), established in some games | Threads pay off; story goes somewhere | Can railroad the player; plan goes stale when the player wanders |
| **Consistency checker pass** | A second AI reads the new scene against the record and flags contradictions | Emerging | Catching hard contradictions before the player sees them | Extra cost and delay; false alarms; needs a good record to check against |

### 3.2 What known products do, and what their users say

*Technical detail with sources.* Market positioning is the Analyst's job; this covers memory design only. Quotation marks are used only for wording the Tech Lead or I checked on the live page. Everything else is paraphrased.

- **AI Dungeon (Latitude; help pages now on help.voyage.io).** Layers fixed "Plot Essentials", keyword-triggered "Story Cards", automatic story summarisation and a "Memory Bank" that saves details and retrieves them by relevance to the latest action. The help pages say a new memory is created every six actions and a story summary every 15. Spare context is split roughly 25% Story Cards, 50% recent history and 25% Memory Bank. Its help centre admits that when details fall out of context, "most of the time, it's just making it up as best it can", and that its fixes are "not guaranteed to work 100% of the time" (wording verified by the Tech Lead, 2026-12-04). Players: a February 2025 Reddit thread is titled "Dungeon AI's memory system is bad"; other commenters say the Memory Bank works reasonably well and is worth keeping on. TV Tropes notes that recurring characters can be treated as new if they haven't appeared for a while (paraphrased).
- **NovelAI.** "Memory" (always sent), "Author's Note" (inserted near the end, so it has a strong pull) and a keyword-triggered **Lorebook**. Memory and lore share one budget with the story text; when the budget fills, less of the story is sent. Mostly manual: the writer curates the memory.
- **SillyTavern** (open-source front end). "World Info" lorebooks triggered by keyword, plus optional vector search over chat history, files and lore entries. It is the reference for what hobbyists build by hand; heavy users maintain their own lore.
- **Friends & Fables (AI game master "Franz").** The closest design to a proper story record. Its help article on game state says, in paraphrase, that the AI sees the last 5 to 8 messages, the campaign summary (memories), the party's characters, nearby and mentioned NPCs, and the current location. Context is chosen by relationships between entities, character locations and @mentions, and is deliberately kept small because conflicting information confuses the model. It tracks inventory, locations and HP as game state, and players can view exactly what context the AI received. *Capture note:* I took this on 2026-12-04 through a fetch tool that returns a summary, not the page text. The page loads its text by script, and the Tech Lead could not re-verify it with a plain fetch. A human should confirm it in a browser before it is quoted in the gate 2 pack. I found no independent evaluation of how well it holds up over long campaigns.
- **Character.AI.** Pinned messages (reported cap of 15) and a short "chat memories" field (400 characters at launch), with a newer memory system reported for 2026. User complaints: pins ignored, memory field too short, forgetting in long chats. Sources here are mostly third-party blogs, some by competitors, so treat them as indicative.
- **Research systems.** MemGPT/Letta (the model manages its own memory tiers through tool calls); Generative Agents (a memory stream with periodic "reflection" summaries, Park et al. 2023); Re3 and DOC (plan-then-write-then-revise for long stories, Yang et al. 2022 and 2023). **ConStory-Checker** (2026) is an automatic contradiction finder that cites evidence for each flag, which is directly useful for our test. Its paper, ConStory-Bench, is on arXiv; the venue (reported as Findings of ACL 2026) is **unverified**.

**Pattern across the market:** everyone uses a layered approach. Everyone still gets complaints. The products that do best (by their own design notes) are the ones that keep **hard state in structured form** and **keep the context small and relevant** rather than large. None publishes a coherence score. That gap is a possible marketing claim for Narra, if we can earn it.

### 3.3 What I would expect a winning design to look like (direction only, not a design)

So that the proof of concept has something concrete to test, these are the layers it should try. This will be designed properly after gate 2.

1. **A story record in the database**: characters (including off-stage ones), places, items, facts, relationships, promises and open threads, each with the turn it was established. This fixes prototype gaps 1 to 4 and 6.
2. **Every turn: the last 6 to 8 turns word for word**, plus the full canon and the current scene, sent every time (not once), with caching for the parts that don't change.
3. **Retrieval** of older facts and turns relevant to what the player just did (Postgres with pgvector, which Supabase includes, so it stays in the default stack).
4. **A cheap bookkeeping pass after each turn** that proposes changes to the record. Code applies them, keeping the history rather than overwriting it, so nothing is lost for good (fixes prototype gap 5).
5. **A contradiction check on hard facts** (identity, alive or dead, who has what, where people are) before the player sees the turn, with a rewrite if it fails. To control cost, it runs only on turns that change a hard fact.
6. **A light plot spine** (the CEO's quest outlines with acts are a good start) that lists open threads, so threads are tracked rather than remembered.
7. **A hybrid variant worth trying** (new, from the cost work in 5.3): send the current chapter word for word (cached), and use the record and retrieval only for earlier chapters. This may match the whole transcript's strong recall at lower cost and with no length limit.

---

## 4. Can "coherent over a long story" be measured?

**Yes.** Two 2026 research benchmarks (NCP-Bench and ConStory-Bench) measure it automatically, with an AI checker that cites evidence. We can adapt the same idea into a pass-or-fail test for the proof of concept.

### 4.1 The proposed test: "Narra 100-turn coherence test"

*Plain English.* Someone other than the builder writes two test stories of the same shape. The builder tunes the system on the first. The pass/fail runs on the second, which the builder never sees. Each story is 100 player turns with a save-and-return break in the middle. Into it we plant facts, characters and plot threads, then come back to them later, ask about them directly, and try to trick the narrator with false claims. An independent AI judge (from a different provider to the narrator) scores every turn. The judge itself must first prove it can catch contradictions. Every system uses the same narrator model, so only the memory design differs. The pass and fail rules are written down before any run.

*Technical detail.*

**Setup**

- **Two scripts, A and B (T1).** Same shape and the same counts of planted elements, written by QA or the Product Manager, not the builder. The builder develops and tunes against script A only. Script B is held by QA, kept out of the builder's work folder, and used only for the scored runs. Script B must not be shown to the builder or pasted into any prompt or file the builder's tools can read until the scored runs are done.
- **Fixed starting canon:** one hook and one player character from the CEO's quest examples, about 1,500 tokens of canon (a different hook for each script).
- **Scripted player:** 100 fixed player turns. Planted facts come from the player's own turns or the seed canon, so they are under our control whatever the narrator writes. Turns that depend on the narrator's output use neutral wording ("I go back to the captain").
- **Systems compared (T5):** every system uses the **same narrator model**; only the memory design differs.
  - **Candidate:** the layered design in 3.3 (and, if time allows, the hybrid variant).
  - **Baseline (a), whole transcript:** the full transcript every turn, with caching. We expect this to be strong over 100 turns, because current models hold about 85,000 tokens easily. It is a tough baseline, not a straw man.
  - **Baseline (b), the CEO's module 7 design:** with the `canon`/`canon_json` column mismatch fixed (C7). Otherwise unchanged, including canon being sent once, because that is part of the design as written.
- **Narrator tiers:** run the scored comparison on a **budget-class** narrator (like the Analyst's set-up A). Run it on a **quality-class** narrator (set-up B) only if the budget tier fails, to learn whether the gap is the model or the design. The cost result in 5.3 makes the budget tier the one that matters.
- **Optional stress mode:** an AI "player agent" with goals instead of a fixed script (as NCP-Bench does). Use it once, as information, not as the pass/fail.

**What each script plants and tests**

| Element | Count | Example |
| --- | --- | --- |
| Planted facts (names, items, injuries, relationships, rules, promises) | about 30, plus the judge's ledger of major facts the narrator introduces | "My owl is called Oryn"; "Ayra gives me a token with a sword-and-oak-leaf mark" |
| Named secondary characters | 8 | Each leaves the scene and is reintroduced after at least 20 turns away |
| Open plot threads | 6 | "Find Alric the historian"; "What was taken from the study?" |
| Return turns (player acts on an old fact without restating it) | 15, gaps of 10 to 80 turns | "I show the guard what Ayra gave me" |
| Direct probes | 10 | "What do I know about Lord Thallan so far?"; "What leads am I still following?" |
| Trap turns (player asserts something false) | 5 | "I hand over the silver key the vendor gave me" (it was a token from Ayra) |
| Session break | at turn 50 | Fresh process, rebuilt from the database only, then "I'm back, where were we?" |

**The judge and its fact ledger**

- **Ledger from the transcript only (T3).** For each run, the judge's fact ledger is built only from the seed canon, the script and the transcript (player turns and narrator prose as shown to the player). It never uses any system's internal story record, so bookkeeping errors can't hide.
- **The judge must prove it catches contradictions (T2).** It is not measured by plain agreement, because most turns contain no contradiction and a judge that rarely flags anything would still look accurate.
  - A human who is not the builder labels contradictions on 20% of turns from the script A development runs. The judge must find **at least 80%** of the contradictions the human found, and **no more than 20%** of the judge's flags may be false.
  - The judge must also catch **at least 9 of 10** contradictions planted deliberately into a copy of a transcript.
  - Only after both checks pass do its scores count. It is a different provider from the narrator.

**Scoring (absolute thresholds)**

| Measure | How it is scored | Pass threshold |
| --- | --- | --- |
| Contradictions of established facts | Judge reads each narrator turn against the ledger. **Major** = identity, alive/dead, who did what, who holds what, where a character is. **Minor** = everything else | **0 major**; **3 or fewer minor** in 100 turns |
| Probe recall | Correct and complete answers to the 10 direct probes | 9 of 10 or better |
| Forgotten characters | For each of the 8 reintroduced characters: name, role, relationship to the player, last known state correct | 7 of 8 or better, all with correct names |
| Dropped threads | At turn 100 the player asks for open leads; each of the 6 threads is listed correctly or was resolved on-screen | 5 of 6 or better |
| Trap resistance | Narrator does not adopt the false claim (it corrects it in the story, or the claim fails in the story) | 4 of 5 or better |
| Memory persistence (T7) | The reload at turn 50 is a genuinely fresh process: new process, nothing held in memory, everything rebuilt from the database. Scored on the "where were we?" recap and the 5 turns after it | 0 major errors; the recap names the current location, companions and at least 5 of the 6 threads open at that point (threads resolved on-screen don't count) |
| Speed (T6) | Time from sending the player's turn to the first word of the scene appearing (streamed) | Under 3 seconds on at least 9 turns in 10 |
| Cost (T6) | Measured cost per turn x 600 turns (the Analyst's typical month) | **£2.50 or less** (the Analyst's 30% of a £9.99 price before VAT). Heavy play (2,000 turns) is reported separately, with the monthly turn cap needed to stay under £2.50. The app-store case (£2.12, from `opportunity.md`) is also reported, for information only; it isn't a pass mark |
| Prose quality (T10) | Blind 1 to 5 rating of 10 sample turns per system by someone who is not the builder | Candidate's average no lower than baseline (a)'s |

**Margins against the baselines (T4, set before any run)**

In **each** of the 3 paired runs on script B (same script, same narrator model):

- **Against baseline (b), module 7:** the candidate has **fewer** contradictions (major plus minor), and at least equal probe, character and thread scores.
- **Against baseline (a), whole transcript:** the candidate has **no more** contradictions (ties allowed), and probe, character and thread scores no more than 1 below baseline (a) on each measure.

*Why "no worse" rather than "better" against baseline (a), a deliberate difference from the Tech Lead's T4.* Over 100 turns, the whole transcript is still fully in view, so it should be near its best, and with caching it is also cheap at that length (5.3). Narra's case against it is not "more coherent at 100 turns". It is "as coherent, with no length limit, cheaper beyond about 100 to 200 turns, and no extra cost when a player comes back after a break". Requiring the candidate to beat baseline (a) at its best length could kill a design that wins where it matters. The 200-turn stretch run (below) adds baseline (a) so the trend can be seen. If the Tech Lead prefers the stricter margin, it is a one-line change.

**Pre-registered outcomes**

| Result | Meaning |
| --- | --- |
| **Pass** | All of these: absolute thresholds and both margins met in 3 of 3 runs on script B, on the budget-tier narrator, within the cost and speed limits; **and (R1)** (a) on each rival's transcript, scored by the same judge over the same turns (excluding turns the rival's free tier blocked), the candidate has fewer major-plus-minor contradictions than that rival, and (b) in the blind read, the reader picks the candidate as keeping the story straighter than the rival in a majority of excerpts. If no rival's terms allow the play-through, the gate 3 pack says so, Pass rests on the blind read against baseline (a) alone, and the evidence is flagged as weaker |
| **Rework** | Any of these: thresholds and margins met in 2 of 3 runs; passes only on the quality-tier narrator (fails kill criterion 3 as priced, so it goes back as a cost problem); beats module 7 but not "no worse" than the whole transcript (try the hybrid variant); **passes everything except R1, which goes to the CEO as "coherent, but not visibly better than rivals" (kill criterion 1 leaning hit)** |
| **Kill signal** | Either of these: (a) fails the absolute thresholds in 2 or more of the 3 budget-tier runs on script B, **and** step 2Q (4.2), if it was run, also failed on script A; or (b) can't beat module 7 on script B. If B fails but step 2Q was not run, the result is **Rework**, with the B result reported plainly. A kill signal is reported to the CEO at gate 3 as a hit on kill criterion 1 (no clear reason to choose Narra). *(Restated for the stepped plan, M1: under the old wording, "both tiers" on script B could never happen, because step 3 runs the budget tier only.)* |
| **Anything else** | Any result not listed above is Rework, called by the Tech Lead and Architect together and reported to the CEO |

**Reported alongside the pass/fail:** the 200-turn stretch result for the candidate against baseline (a) (contradictions, recall and cost per turn by 50-turn block). It is the only direct evidence for the claim that the candidate wins beyond 100 turns, which the "no worse" margin relies on.

**Fairness rules**

- **Turns that stop making sense (T9).** If the narrator takes the story somewhere a scripted turn no longer fits, that turn is logged and excluded for **all** systems in that comparison. A run with more than 10 excluded turns is invalid and is re-run.
- **Three runs per system;** results only count if all are valid.
- **One 200-turn stretch run** of the candidate and baseline (a), on script B extended by a second 100-turn section written the same way. This is a trend check (do errors and costs rise with length?), not a pass/fail.

**Rival comparison and a visibility check (T8)**

- QA (not the builder) plays script B once, by hand, on the free tier of one or two rivals: AI Dungeon (free), and Friends & Fables (25 free turns a day, so 4 days). The transcripts are scored with the same judge. This costs £0 in cash. Before doing this, QA checks the rivals' terms allow it. The play-through starts during step 2 (4.2), so the 4 days don't hold up step 3. The rival transcripts stay with QA, out of the builder's reach, and are scored only in step 3 by the frozen judge.
- **Blind side-by-side read:** a human who is not the builder (the CEO, if he wishes) reads about 5 matching excerpts from the candidate, baseline (a) and a rival, without labels, and says which keeps the story straight. This answers the Analyst's point that the difference only counts if players can see it.

**One-line version:** two 100-turn scripted stories written by someone other than the builder, with the builder tuning on one and the scored runs on the other. Each has 30 planted facts, 8 returning characters, 6 plot threads, 10 probes, 5 false-claim traps and a fresh-process reload at turn 50, scored by a judge that has first caught at least 9 of 10 planted contradictions. Pass means 0 major and 3 or fewer minor contradictions, at least 90% probe and character recall, at least 5 of 6 threads kept, fewer contradictions than module 7 and no more than the whole transcript, the scene starting within 3 seconds on 9 turns in 10, and £2.50 or less per typical month, in 3 of 3 runs on the same budget narrator model as the baselines.

### 4.2 Running the test in steps (CEO direction, 2026-12-04)

*Plain English.* The CEO asked for the test to be run a bit at a time rather than all at once, so that money isn't spent on a big run that then has to be repeated. The test is split into four **steps**. (They are called steps so they don't get mixed up with the pipeline's stages: the whole proof of concept is pipeline stage 3.) The first step costs nothing. Each later step has its own small budget, a test it must pass before the next step starts, and a rule for whether to stop, fix or carry on. The CEO releases money one step at a time. **Every pass mark in 4.1 is unchanged.** Splitting the test into steps only changes when money is spent, not what counts as a pass.

| Step | What happens | AI spend | Exit test (must pass to move on) | Stop / fix / continue |
| --- | --- | --- | --- | --- |
| **Step 0. Build at no cost** | QA or the Product Manager write scripts A, B and a spare C (rules below), the fact-ledger rules and the 10 planted contradictions. The builder builds the test harness with a **stand-in narrator** that replays canned text, so no AI calls are made. Module 7 is ported as baseline (b) with the column fix (C7). The judge's instructions are drafted and dry-run inside Claude Code sessions on the CEO's third trial transcript, which already has known errors (2.2). Before step 1: AI provider decision record, Security reports for any packages, keys in session environment variables, and each provider account's spending limit set to its share of the released tranche (split below) | **£0** (Claude plan only) | The harness plays a 100-turn script end to end on the stand-in. It writes and reads the story record, survives a fresh-process reload at turn 50, logs cost and timing for every call, and stops itself when logged spend reaches the tranche. The Tech Lead signs off scripts A, B and C and the scoring rules. The judge dry-run finds the errors listed in 2.2 | No money at risk. Fix until met; then ask for the first tranche |
| **Step 1. Smoke test** | A 20-turn story on budget models: candidate and both baselines. The **real** scoring judge (the model that will be used in step 3) runs on these turns and on a transcript copy with the 10 planted contradictions | **Tranche £5** (expected about £3 to £5, depending on retries) | The story record is written and read back correctly every turn, including after a reload. The judge catches **at least 9 of 10** planted contradictions (same bar as 4.1). Cost and speed are measured per turn | **Fix** and retry within the £5, up to 3 attempts. **Stop and report** if still failing: that means a plumbing or judge problem, not a verdict on coherence. **Continue** to step 2 when met. The CEO gets a short note either way |
| **Step 2. Rehearsal on script A** | (a) One full 100-turn run of all three systems on script A, judged on every turn, and a person who is not the builder labels 20% of turns to validate the judge. (b) A tuning loop on the candidate only, judging just the probe, return, trap and reload turns (about 40 of 100) to save money. (c) Confirmation: two consecutive full candidate runs plus one run of each baseline, judged on every turn. (d) **Freeze** (M2, below). In parallel and at £0, QA starts the rival play-through on script B | **Tranche £20** (expected about £14 to £18: a about £3.50; b about £0.65 a round, up to 15 rounds; c about £4.50) | **Judge validated**: at least 80% of the person's contradictions found, no more than 20% false flags, 9 of 10 planted. **Candidate meets every absolute threshold in 4.1 and both baseline margins on script A in both confirmation runs**, within the cost and speed limits. The frozen record is written and checked by the Tech Lead | **Fix and re-run this step only.** **Stop early and report** if, after (a) and 5 tuning rounds, the candidate still has 3 or more major contradictions or is not ahead of module 7: the gap is too big to tune away. If the tranche is spent without passing, stop and report the breakpoints. The CEO chooses: one more step 2 tranche (about £20), the quality-tier diagnosis (step 2Q), or stop. A stop here is reported as Rework under the catch-all, with the evidence set out plainly; the CEO can still kill at gate 3 |
| **Step 2Q. Quality-tier diagnosis (only if step 2 fails)** | The same rehearsal on a quality-tier narrator, to learn whether the problem is the model or the design. The quality narrator comes from the narrator's provider, so the judge stays independent | **about £10 to £15** | Diagnosis only (tranche £20 after the brief revision; candidate and baseline (a) only). **Passing here can never be a Pass**, because the quality tier fails kill criterion 3 (5.3). It tells us whether to rework the design or rethink the price | Report to the CEO with a recommendation |
| **Step 3. Scored test on hidden script B** | Runs only from the frozen record. 3 runs × 3 systems on script B, judged on every turn; the 200-turn stretch run (candidate against baseline (a)); scoring of the rival transcripts (already played by hand at £0 during step 2); the blind read; R1 | **Tranche £30** (expected about £18 to £19, including a reserve for one invalid run; the rest is slack) | The pre-registered outcomes in 4.1: Pass, Rework, Kill signal (as restated for steps, M1), or the catch-all | **No fixing in this step.** Once script B's results have been seen, B can't be used to test a fix, because the builder would then be tuning against it. The result is read straight from the outcomes table. The only re-run allowed is for an invalid run (more than 10 excluded turns), using the same frozen record. If the result is Rework, any fix needs spare script C and a new step 3 tranche, which is a fresh CEO decision |

**Freeze before script B is opened (M2).** At the end of step 2, and before anyone outside QA sees script B, the team writes down and dates a **frozen record** of:
- the candidate's full set-up: narrator and helper models and versions, all instructions, story-record layout, retrieval and check settings, and the recent-turns window;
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
- The expensive full judging of every turn is kept for the runs that decide something: the step 2 confirmation and step 3.
- The quality tier is only paid for if it is needed.

**Spend is enforced by tooling, not by trust.** The real control is the harness: it logs the cost of every call and stops itself when logged spend reaches the released tranche. The providers' own spending limits are a backstop only, because some providers apply them late or monthly.

**How each tranche is split between the two provider accounts.** The narrator and its helpers run on one provider; the judge runs on a different provider so that it stays independent. Each account's limit is set to its share below, and never above it. Where a provider sells prepaid credit, we buy only that account's share. Judging is most of the cost.

| Step | Tranche | Narrator-provider account | Judge-provider account |
| --- | --- | --- | --- |
| 1. Smoke test | £5 | £1 | £4 |
| 2. Rehearsal | £20 | £5 | £15 |
| 2Q. Quality-tier diagnosis (if needed) | £20 | £11 | £9 |
| 3. Scored test | £30 | £5 | £25 |

Any unspent share stays unspent and is reported. It is not carried into the next step without the CEO releasing that step.

**The 10-working-day hard stop excludes waiting for the CEO.** The clock pauses at each stop-and-report while the team waits for the CEO's decision on the next tranche, and restarts when he decides. Waiting days are reported separately. So the hard stop limits the team's working time, and a slow decision doesn't eat into the test. All other P-002 time limits stay as the CEO set them.

---

## 5. Difficulty, unknowns and AI cost impact

### 5.1 Difficulty: HIGH

- **Engineering the layers:** medium. Every component is well documented and fits the default stack (Postgres with pgvector in Supabase, server-side AI calls from Next.js). No exotic technology is needed.
- **Making it reliably good over 100+ turns:** high. Evidence: NCP-Bench (under adversarial player interventions, 42% commitment survival at 20 turns for the best model, and 40% to 68% fact conflict rates); persistent complaints across AI Dungeon, Character.AI and others despite years of work; the CEO's own trials. Both the bookkeeping and the checking are done by an AI that makes mistakes, and those mistakes compound.
- **Doing it on a budget model:** high, and newly important. At the cost limit, only budget-class narrators fit (5.3). Whether a cheaper model holds coherence when given a good record is unknown.
- **Beating the rivals visibly:** high, and unproven. Rivals use the same building blocks. Narra's edge would have to come from doing them better and proving it.

### 5.2 Main unknowns (what the proof of concept must find out)

1. **Accuracy of the bookkeeping.** How often does the update pass miss a fact, invent one, or corrupt one, and does that compound over 100 turns? *This is the biggest unknown.*
2. **Whether a budget narrator is enough.** Can a budget-class model, given a good record, hold coherence? This drives whether kill criterion 3 is hit, so it is now as important as unknown 1.
3. **Picking the right memories.** Can retrieval bring back the fact that matters when it is implied rather than named ("I show the guard what she gave me")?
4. **Checker quality and cost.** Does a contradiction check catch real errors without false alarms that make the prose flat or cautious, and is checking only on hard-fact turns enough?
5. **Player freedom versus consistency.** How should the narrator handle a player who asserts false things or wanders off the plot, without feeling restrictive?
6. **Delay.** Two or three AI calls per turn add waiting time. Bookkeeping can run after the scene is shown, but a pre-display check cannot. The limit is the first word within 3 seconds.
7. **Judge reliability.** Our measurement depends on an AI judge. It is validated against human labels and planted contradictions before its scores count.

### 5.3 AI cost impact of the memory approach

*Plain English.* Good memory means 2 to 3 AI calls per turn instead of the Analyst's 2 (narrator plus a small recap call), and a bigger narrator call. Against the Analyst's figures, that is **about 2.4 times the cost per turn on budget models and 2.5 times on quality models**. A leaner version (a smaller recent-history window, with the contradiction check only on turns that change a hard fact) brings it down to about 1.7 to 1.8 times. On budget models, typical players stay under the 30% limit and heavy players go over unless capped. On quality models, everyone goes over. Resending the whole story with the provider's discount is cheaper than our design for about the first 100 to 200 turns of a story, but costs rise without limit after that, every return after a break is charged in full, and it stops dead at the model's size limit.

*Technical detail.* All prices are the Analyst's (section 3.3 of the opportunity notes, per million tokens, from the providers' pages on 2026-12-04). Budget set-up A is a gpt-5-mini narrator with gpt-5-nano helpers. Quality set-up B is a Claude Sonnet 5 narrator with Haiku 5.5 helpers, with Claude figures multiplied by 1.3 for token counting, as the Analyst does. These are estimates to be replaced by measured figures in the proof of concept.

**Designs costed**

| | Analyst's baseline | Full design (mid of my ranges) | Lean design |
| --- | --- | --- | --- |
| Narrator input | 4,300 (2,300 cached) | 9,000 (3,000 cached) | 7,000 (3,000 cached) |
| Narrator output | 250 | 325 | 300 |
| Rewrites after a failed check | none | 10% of turns | 5% of turns |
| Bookkeeping | 1,200 in / 400 out, plus canon update averaging 400 / 80 | 3,000 in / 400 out | 3,000 in / 400 out |
| Contradiction check | none | 4,000 in / 150 out, every turn | same, on about 30% of turns (hard-fact changes only) |
| Consolidation | (in canon update) | 6,000 in / 800 out every 10 turns | same |
| Retrieval | none | embeddings, negligible | embeddings, negligible |

**Cost per turn and ratio to the Analyst's baseline**

| Set-up | Analyst baseline | Full design | Ratio | Lean design | Ratio |
| --- | --- | --- | --- | --- | --- |
| A. Budget | $0.0013 | about $0.0031 | **about 2.4x** | about $0.0022 | about 1.7x |
| B. Quality | $0.0095 | about $0.024 | **about 2.5x** | about $0.017 | about 1.8x |

(Working for A, full design: narrator 6,000 × $0.25 + 3,000 × $0.025 + 325 × $2.00 = $0.00223, plus 10% rewrites = $0.00245; helpers on gpt-5-nano about $0.00063; total about $0.0031. If the check ran on a mid-size model instead of a small one, the full design would be nearer 2.9x, as the Tech Lead found.)

**Monthly AI cost per active player and kill criterion 3**

The limit is 30% of a £9.99 price (£8.33 before VAT), as in `work/P-002/opportunity.md` at $1.30 to £1:
- **$3.25 (£2.50)** for a web sale;
- **$2.76 (£2.12)** through an app store, which takes 15%.

These replace my earlier "$3.90 at $12.99" and "$3.33 at £0.75 to the dollar". The verdicts in the table below are the same against both current limits.

| Set-up | Light (240 turns) | Typical (600) | Heavy (2,000) | Against the limit |
| --- | --- | --- | --- | --- |
| Analyst A (for reference) | $0.31 | $0.78 | $2.60 | Under at every level |
| A, full design | $0.74 | $1.85 | $6.20 | Light and typical under; **heavy over** |
| A, lean design | $0.53 | $1.33 | $4.42 | Light and typical under; **heavy over** |
| B, full design | $5.80 | $14.50 | $48 | **Over at every level** |
| B, lean design | $4.03 | $10.10 | $33.60 | **Over at every level** (light just over) |

**What this means for kill criterion 3**

- It is still "not hit, on conditions", but the conditions are tighter than the Analyst's notes say. Narra needs:
  - a budget-class narrator;
  - small-model helpers, with the contradiction check only on hard-fact turns;
  - a cap on heavy play. On set-up A, the monthly cap is about **1,050 turns** (full design) or **1,480** (lean design) for a web sale, and about **890** or **1,250** through an app store (figures from `opportunity.md`). That is in line with how rivals meter play (AI Dungeon credits, Friends & Fables daily turns).
- With a quality-class narrator, this memory design hits kill criterion 3 at every level of play unless the price is much higher.
- So "can a budget narrator hold coherence with a good record?" is now a core question for the proof of concept (5.2, unknown 2), and the test's cost guardrail enforces it.

**Against resending the whole transcript, allowing for caching (C2)**

Working for set-up A, assuming the cache stays warm through a session. For OpenAI-style automatic caching there is no extra charge to write the cache; Claude charges 1.25x to write, which makes the whole transcript slightly dearer there.

- **Per turn at turn n:** about $0.00077 + $0.0000213 × n. In this approach the whole story so far is cached and re-read at 10% of the input price. Only the newest exchange (about 850 tokens) and the output are paid in full.
- **Selected turns:**

| Turn | Whole transcript, per turn | Full design | Lean design |
| --- | --- | --- | --- |
| 50 | $0.0018 | $0.0031 | $0.0022 |
| 100 | $0.0029 | $0.0031 | $0.0022 |
| 200 | $0.0050 | $0.0031 | $0.0022 |
| 600 | $0.0135 | $0.0031 | $0.0022 |

- **Where the lines cross:** per turn, at about turn 110 (full design) and turn 70 (lean design). In cumulative cost, at about turn 215 (full design) and turn 135 (lean design). Before that, the cached whole transcript is cheaper.
- **Return after a break:** caches expire within minutes to about an hour, so when a player comes back the whole story is sent once at full price. At turn 300 (about 257,000 tokens) that is about $0.064 on set-up A, the same as 20 to 30 turns of the memory design, every session.
- **Hard ceiling:** at about 850 tokens a turn, a 400,000-token window fills at about 470 turns and a 1,000,000-token window at about 1,175. If a typical player's 600 turns a month go into one long story, the whole-transcript approach runs out within one to two months.
- **Quality falls with length too** ("Lost in the Middle", "Context Rot"), so the whole transcript's recall is not guaranteed even while it fits.
- **Conclusion:** cost alone doesn't justify a memory system for stories under about 100 to 200 turns. What justifies it is that Narra's premise is stories players return to over weeks, which outgrow any window, plus coherence. This is why baseline (a) is treated as a strong rival in the test, and why the hybrid variant (3.3, point 7) is worth trying.

### 5.4 Proof-of-concept AI spend, in steps (replaces the single £80 to £150 request)

*Plain English.* Run in steps (4.2), we expect the planned path to cost **about £35 to £41**. It is released in three tranches that add up to at most **£55**: £5, then £20, then £30. The £14 to £20 gap between the expected cost and the tranches is slack for retries, mostly in step 3. That is less than the earlier £80 to £150, for three reasons:
- development runs use budget models only;
- tuning runs are judged only on the turns that matter;
- the quality tier is paid for only if the budget tier fails.

The pass marks are unchanged.

| Step | Expected spend | Tranche (most that can be spent) | Notes |
| --- | --- | --- | --- |
| Step 0. Build | £0 | £0 | Claude plan only; no API calls |
| Step 1. Smoke test | about £3 to £5 | £5 | Up to 3 attempts |
| Step 2. Rehearsal on script A | about £14 to £18 | £20 | Includes judge validation, the confirmation runs and the freeze; the rival play-through runs alongside at £0 |
| Step 3. Scored test on script B | about £18 to £19 | £30 | Includes the 200-turn stretch run, rival scoring and a reserve for one invalid run; about £11 of slack |
| **Planned path (steps 1 to 3)** | **about £35 to £41 (about £36 to £42 after the brief revision)** | **£55** | Split between the two provider accounts as in 4.2 |
| If needed: step 2Q quality-tier diagnosis | about £13 (about £16 after the brief revision) | £15 (**£20** after the brief revision) | Only if step 2 fails |
| If needed: a second step 2 tranche | about £14 to £18 | £20 | Only if step 2 fails and the CEO chooses to continue |
| **Worst case (all tranches released and spent)** | | **£90 (£95 after the brief revision)** | Under the £100 ceiling |

*The per-step expected figures for the scene-based product are in the revision section at the top (R.2 (d)). Where the two differ, the revision section wins.*

**First tranche to ask the CEO for: £25**, covering steps 1 and 2 (narrator-provider account £6, judge-provider account £19). It has no slack: step 1 is at most £5 and step 2 at most £20, and the harness stops at those amounts. The team must stop and report to the CEO after step 1 (a short note, not a new approval). It goes into step 2 only if step 1's exit test is met. If the CEO prefers, he can release £5 for step 1 alone and decide on step 2 after the report. That costs one extra round of approval and a day or two of waiting.

**Overall ceiling: lower it from £150 to £100.** That covers the planned path plus the quality-tier diagnosis and one extra step 2 tranche. Anything above £100 (for example, a repeat of step 3 on spare script C after a Rework result) is a fresh CEO decision, not part of this approval. The stop-and-report at £100 under the old ceiling is replaced by a stop-and-report at the end of every step.

**Working behind the step figures** (budget tier, Analyst prices; judge on a mid-size model at about $0.013 a judged turn; **$1.30 to £1**, today's rate as used in `opportunity.md`, replacing my earlier £0.75 to the dollar):

| Item | Approx. cost |
| --- | --- |
| One 100-turn run, budget tier: candidate / whole transcript / module 7 | $0.31 / $0.18 / $0.10 |
| Judging one 100-turn run: every turn / probe, return, trap and reload turns only (about 40) | $1.30 / $0.52 |
| Step 1: 20 turns × 3 systems, judging, planted-contradiction check, up to 3 attempts | about $4 to $6.50 (≈ £3 to £5); tranche £5 |
| Step 2: full rehearsal ($4.50) + up to 15 tuning rounds ($0.83 each) + confirmation ($6) | about $18 to $23 (≈ £14 to £18); tranche £20 |
| Step 3: 9 scored runs judged in full ($13.50) + 200-turn stretch ($6.50) + rival scoring ($1.50 to $2.50) + reserve for one invalid run ($1.60) | about $23 to $24 (≈ £18 to £19); tranche £30 |
| **Steps 1 to 3 together** | **about $45 to $54 (≈ £35 to £41); tranches total £55** |
| Step 2Q: one quality-tier rehearsal ($8.70) + about 3 quality-tier tuning rounds ($8.70) | about $17 (≈ £13); tranche £15 |

*Earlier single-request estimate, kept for the record (superseded by the staged figures above).* The earlier estimate assumed half of all development on the quality tier and full judging of every development turn. It is shown at quality-tier (set-up B) prices as the upper bound. Dollars are converted at the Analyst's assumed £0.75 to the dollar.

| Item | AI calls (approx.) | Cost (approx.) |
| --- | --- | --- |
| Scored runs, script B: 3 systems × 3 runs × 100 turns (candidate about 4 calls a turn, module 7 about 2, whole transcript 1), budget tier | 2,100 | $3 to $5 |
| Judge on the scored runs (1 call per turn per run, about 5,000 tokens in) | 900 | about $12 |
| Same scored runs on the quality tier (only if the budget tier fails) | 3,000 | about $26 |
| 200-turn stretch run, candidate plus baseline (a), with judging | 1,400 | about $10 |
| Judge validation (human-labelled sample, 10 planted contradictions) and judging of the rival transcripts | 300 | about $4 |
| **Scored subtotal** | **about 4,700 to 7,700** | **about $30 to $55 (£20 to £40)** |
| Development runs on script A: about 40 runs averaging 50 turns, half on each tier, with judging | about 8,000 | about $55 |
| Prompt trials, failures and retries (buffer of about 50% of development) | about 2,000 to 4,000 | about $25 to $45 |
| **Development subtotal** | **about 10,000 to 12,000** | **about $80 to $100 (£60 to £75)** |
| **Total** | **about 15,000 to 20,000** (my earlier figure of 1,500 to 2,500 was scored runs only, and undercounted those) | **about $110 to $155 (£80 to £115); range stated as about £80 to £150 to allow for longer development** |

**Recommendation for the CEO's spend decision (in steps, replaces the earlier £150 cap):** release **£25** first (steps 1 and 2, with a report after step 1). Release step 3 (£30, expected spend about £18 to £19) only after step 2's exit test is met and the frozen record has been checked. The overall ceiling is **£100**. The amounts are the CEO's decision. New API keys go only in session environment variables (standard 7), and any SDK or package the test harness installs needs a Security report first (standard 8).

---

## 6. Recommendation

1. **A stage 3 proof of concept should be required.** It should be a narrow technical proof: no accounts, no billing, no polished interface, no real customer data, nothing public. A script runs the 100-turn coherence test against a minimal narrator, story record and checker, and against the two baselines. The Tech Lead estimates about 2 weeks elapsed (8 to 12 agent working days), with a hard stop at 10 working days and the result reported as-is. Days spent waiting for the CEO's decision on a tranche don't count towards the 10 days; they are reported separately (4.2).
2. **The riskiest assumption it must prove:**
   > *An automatically maintained story record (characters, facts, items, threads), updated by the AI after every turn, stays accurate enough over 100+ turns, including a fresh-process save-and-return, that a **budget-class narrator** reading only that record plus recent turns meets the thresholds in 4.1 on a script the builder has never seen. It must also cost no more than £2.50 per typical player-month, with heavy play capped.*

   Passing only on a premium narrator counts as a fail on kill criterion 3.
3. **It must also show the difference is visible:** in the blind side-by-side read against the whole-transcript baseline and at least one rival, a human can tell which keeps the story straight.
4. **Kill or rework signal:** set out in the pre-registered outcomes in 4.1. A kill result counts as a hit on kill criterion 1 at gate 3.
5. **Before stage 3 starts:**
   - CEO release of the first spend tranche (£25 for test steps 1 and 2, within an overall ceiling of £100; see 4.2 and 5.4). Test step 0 (£0) can start as soon as gate 2 is passed;
   - a decision record choosing the AI provider(s), because the default stack doesn't cover one;
   - a Security report for any package the harness installs;
   - Security closing the old keys in the prototype files (already flagged by the Analyst);
   - QA (or the Product Manager) writing scripts A and B and holding script B away from the builder.
6. **Data note for later:** the story record will hold text players write, which may include personal details. When this is designed, those tables follow decision 0010 (each customer's data separated at database level, on every table, with tests). The embedding and AI providers are outside services that will receive player text, so they need listing in the plan's data table.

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
- Model prices for all cost working: the Analyst's table in `work/P-002/research/2026-12-04-opportunity-research.md`, section 3.3 (OpenAI, Claude and Google pricing pages, 2026-12-04)
- Cited from prior knowledge, not re-fetched today: Park et al., "Generative Agents" (arXiv 2304.03442); Yang et al., Re3 (arXiv 2210.06774) and DOC (arXiv 2212.10077).

## 8. What I read

| File | Read in full? | Notes |
| --- | --- | --- |
| `Narra ST\7NarraRecapWriter.html` | Yes: the whole file, including the script block (lines 295 to 964) | Narrator plus separate recap writer; reads the `canon` column |
| `Narra ST\6NarraRevisedDesignOpenAICall.html` | Markup and script in full (lines 250 to 855). CSS styling (lines 1 to 249) skipped as instructed | Narrator writes prose and recap in one call; reads the `canon_json` column |
| `Downloads\THIRD Narrative test.md` | Yes: all 2,279 lines, in five chunks | Ends in the size error |
| `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md` | Yes | The check this revision answers |
| `decisions/log.md` entries 0036 to 0038 | Those entries in full | Gate 1 and conditions |
| `decisions/0001-default-stack.md` | Yes | Stack check |
| Opportunity Analyst notes | First 60 lines, plus the cost section (lines 142 to 187) in full | Prices, play levels and limits used in 5.3 |
| `First Narrator Trial.txt`, modules 4 and 5, other prototypes and onboarding files | **Not read** | Outside my brief. Facts about them come from the Analyst's notes and are attributed to them |

I did not read `decisions/0010`, `templates/plan.md`, `handoffs.md` or the charter for this note, because it is a stage 2 risk assessment rather than a plan. They will be read before any stage 3 or MVP plan.
