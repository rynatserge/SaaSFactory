# Tech Lead check: memory and coherence feasibility note (P-002)

- **Note checked:** `work/P-002/research/2026-12-04-memory-coherence-feasibility.md` (maker: Architect)
- **Checker:** Tech Lead (no part in writing the note)
- **Date:** 2026-12-04
- **Verdict:** **ACCEPTED WITH CHANGES** (8 changes, section 6). None of them overturns the note's conclusions. Two (C1 cost and C3 test loopholes) must be fixed before the note goes into the gate 2 pack.

## 1. Plain-English summary for the Chief of Staff

The note is good. It is well evidenced, honest about what is unknown, and its main call is right: memory over a long story is the make-or-break question for Narra, and we should prove it in a small, time-boxed proof of concept before building anything else. I agree with the HIGH difficulty rating.

There are two real problems:

1. **The cost multiplier understates the cost.** The note says good memory costs "1.3 to 1.8 times" per turn and tells the reader to apply that to the Analyst's figures. But the note measures against a bigger starting point than the Analyst used. Measured against the Analyst's own figures, the note's design costs **about 2.3 to 2.6 times** per turn. On the budget models, that pushes **heavy** players over the 30% cost limit in kill criterion 3 (typical players stay under). The gate 2 pack must use the corrected figure.
2. **The 100-turn test has a few loopholes that could let a weak build pass.** The most important are: the builder could tune the system to the one known test script; the AI judge could look accurate just by rarely flagging anything; and "clearly beat the baselines" has no number. Each has a simple fix (section 3).

Three smaller factual slips were found in the spot-checks (section 2). None changes the conclusions.

## 2. Are the claims supported? Spot-checks

Six external claims were checked against the live sources today (fetched 2026-12-04).

| # | Claim in the note | Source checked | Result |
| --- | --- | --- | --- |
| 1 | NCP-Bench (ICML 2026): best model kept commitments in 42% of runs after 20 turns; fact conflict rates 40% to 68%; "high linguistic quality does not guarantee commitment preservation" | arXiv 2608.08160 abstract and comments | **Confirmed**, including authors (Ma et al.) and "Accepted by ICML 2026". The best model was GPT-5.2. **Missing context:** the 42% is "under adversarial interventions" by a player agent. The plain-English summary (section 1) says only "kept its story promises in only 42% of runs after just 20 turns", which reads as normal play. Needs the qualifier (change C5). |
| 2 | ConStory-Bench (Li et al., Findings of ACL 2026); ConStory-Checker cites evidence for each flag | arXiv 2603.05890 | Paper, authors and the evidence-citing checker **confirmed**. The venue "Findings of ACL 2026" is **not shown** on the arXiv page; mark as unverified or remove. |
| 3 | Ahuja et al. 2025: LLM summarisation of stories increases plot holes by more than 50% | arXiv 2504.11900 | **Confirmed** ("more than 50% and 100% increases in plot hole detection rates" for summarisation and generation). Published at CoLM 2025. |
| 4 | AI Dungeon help: when details fall out of context the AI "mostly makes up what it can't recall"; fixes "don't work 100% of the time" | help.voyage.io/faq/why-does-the-ai-forget-or-mix-things-up | **Meaning confirmed, wording not.** The page says "most of the time, it's just making it up as best it can" and "not guaranteed to work 100% of the time". The note puts paraphrases in quotation marks. Use the real words. |
| 5 | AI Dungeon: "a new memory is created every four actions"; spare context split about 25% Story Cards, 50% history, 25% Memory Bank | help.aidungeon.com memory system and context pages | **Split confirmed. Frequency wrong:** the page says "a new memory is created every six actions" (and a summary every 15 actions, which matches the Analyst). |
| 6 | Friends & Fables help page on what the AI sees | help.fables.gg article 4035786 | **Could not verify**: the page loads its text by script and returned only styling. Not counted against the note. |

Internal claims checked against the Analyst's notes: the trial size errors (30,193 and 30,408), the prototype gaps (canon never written, canon sent once, recap rewritten from itself, null recap on failure) all agree. One gap the Analyst found is missing from the note: module 7 reads a database column `canon` while modules 4 to 6 read `canon_json`, so module 7 may never get canon at all. Worth one line, because module 7 is a baseline in the test (C7).

The caching claim ("about 10% or less of the normal input price for cached reads") is true for the Claude and gpt-5 models in the Analyst's table, but GPT-4o, the CEO's prototype model and so likely the module 7 baseline, charges 50%. Say "10% or less on current models; 50% on GPT-4o".

**Overall:** claims are supported and sources are real and cited, with the slips above. Evidence quality is good for a stage 2 note.

## 3. Is the 100-turn coherence test sound?

**What is right.** It is measurable. Planting facts in the player's own turns keeps them under our control. The traps, the save-and-return at turn 50, three runs per system with all three required to pass, a judge from a different provider, human checking of the judge, two baselines and cost and quality guardrails are all good practice. It is a much better test than anything a rival publishes.

**Where a weak build could pass, or the comparison could be unfair:**

| # | Problem | Why it matters | Fix |
| --- | --- | --- | --- |
| T1 | **One script, known to the builder.** | The builder can tune prompts (or worse, special-case the traps and probes) to that script. It then passes the test without being good at stories in general. This is the biggest loophole. | Write **two** scripts of the same shape. The builder develops against script A only. The pass/fail is scored on script B, which the builder never sees. The script author must not be the builder (suggest QA or the Product Manager writes them). |
| T2 | **Judge agreement measured as plain agreement.** | Most turns contain no contradiction, so a judge that hardly ever flags anything can still agree with the human on 90%+ of turns. A lazy judge then passes every system. | Measure the judge on contradictions only: it must find at least 80% of the contradictions the human found, with no more than 20% of its flags being false. Also plant 10 known contradictions into a copy of a transcript and require the judge to catch at least 9. |
| T3 | **Judge's fact ledger source not stated.** | If the judge's ledger is built from the candidate's own story record, the judge inherits the record's mistakes and the bookkeeping errors become invisible. That is exactly the thing being tested. | State that the judge's ledger is built only from the transcript (and the seed canon), never from any system's internal record. |
| T4 | **"Clearly beat both baselines" has no number.** | Unmeasurable, so it will be argued after the results are in. | Set it in advance. Suggest: in every one of the 3 paired runs, the candidate has fewer major-plus-minor contradictions than each baseline and at least as good probe, character and thread scores. Also set the absolute bar (the thresholds already in the note). Say before running which result means pass, rework or kill. |
| T5 | **Baseline (a) is defined as "until it overflows".** | The overflow in the CEO's trials was his account's per-minute rate limit, not the model's size limit (the note says so itself). Current models hold 85,000 tokens easily, so baseline (a) will probably run all 100 turns, with strong recall. That is a fair, tough baseline, but the note's framing assumes it will fail. | Define baseline (a) as "the whole transcript every turn, same model, with caching" and expect it to be strong. Narra's case against it is then "as coherent or better, at much lower cost and with no length limit". Also run all three systems on the **same narrator model**, so only the memory design differs. |
| T6 | **"Response starts within the agreed time" and "cost within the Analyst's limit" are not numbers.** | Guardrails without numbers cannot fail. | Set them now. Suggest: time to first word under 3 seconds for 9 in 10 turns; cost per turn x 600 turns (typical month) under £2.50 (the Analyst's 30% of £8.33), with heavy play reported separately. |
| T7 | **"Memory persistence: turns 51 to 100 no worse than 1 to 50".** | Later turns naturally have longer gaps and more facts, so a drop is expected even with a perfect reload, and with small counts the comparison is noise. | Make the reload a genuinely fresh process (new process, nothing held in memory, rebuilt from the database only). Judge persistence by the reload turns themselves: the "where were we?" recap and the first 5 turns after it, scored against the ledger, with no major errors. |
| T8 | **No rival in the comparison.** | Kill criterion 1 is about rivals, and the Analyst says the difference only counts if players can see it. Our own baselines do not show that. | Play script B once, by hand, through the free tier of one or two rivals (AI Dungeon free; Friends & Fables gives 25 free turns a day, so 4 days). Costs £0. Score with the same judge. Then a blind side-by-side read of a few matching excerpts by a human (the CEO if he wishes) to check the difference is noticeable. |
| T9 | **Scripted turns can stop making sense** if the narrator takes the story somewhere unexpected. | Could penalise or favour a system for reasons other than memory. | Add a rule: turns that no longer make sense are logged and excluded for **all** systems in that comparison, and a run with more than 10 excluded turns is invalid. |
| T10 | **Prose quality "rated blind" by whom?** | If the builder rates, it is not independent. | Rater must not be the builder. 10 turns per system is fine for a proof of concept. |

With T1 to T6 fixed, the test is sound and fair. T7 to T10 are strongly recommended.

## 4. Is the difficulty rating right, and do the cost figures agree with the Analyst?

**Difficulty HIGH: agreed.** The split is right: building the layers is medium (all known parts, all in the default stack), and making it reliably good, then visibly better than rivals who use the same parts, is high and unproven. NCP-Bench (even with the adversarial qualifier), the rivals' own help pages and the CEO's trials all support it.

**Cost: not consistent with the Analyst. Must be fixed (C1).**

- The note's 1.3 to 1.8x is measured against "a plain bounded narrator, one call, about 6,000 tokens in". The Analyst's per-turn costs assume a narrator of **about 4,300 tokens in** (2,300 cached) plus one small bookkeeping call. The note then says "these are the multipliers to apply to [the Analyst's figures]", which mixes two different starting points.
- The note's own design uses 8,000 to 10,000 narrator tokens, a bookkeeping call, a check call, rewrites on 5% to 15% of turns and consolidation every 10 turns. Worked with the Analyst's prices (my working, taking the middle of the note's ranges: 9,000 narrator in with 3,000 cached, 325 out, rewrites at 10%, helpers on the small model):

| Analyst set-up | Analyst per turn | Note's design per turn | Ratio | Typical month (600 turns) | Heavy month (2,000) | 30% limit ($3.90 at $12.99; about $3.33 at £9.99) |
| --- | --- | --- | --- | --- | --- | --- |
| A. Budget (gpt-5-mini narrator, gpt-5-nano helpers) | $0.0013 | about $0.0031 | **about 2.4x** | about $1.85 | about $6.20 | Typical under; **heavy over** (the Analyst had A under at every level) |
| B. Quality (Sonnet 5 narrator, Haiku 5.5 helpers, x1.3) | $0.0095 | about $0.024 | **about 2.5x** | about $14 | about $48 | Over, except light play with caps |

- Even against the note's own 6,000-token baseline, my mid-range working gives about 1.9x (1.7x at 8,000 narrator tokens). If the contradiction check runs on a mid-size model rather than a small one, it is nearer 2.9x. So 1.3x is the optimistic end.
- **What this means for the gate 2 pack:** kill criterion 3 is still "not hit, on conditions", but the conditions get tighter: budget-class narrator, small-model helpers, contradiction checks only when hard facts change, and a cap on heavy play. The proof of concept must measure the real figure. This makes "can a cheaper narrator hold coherence with a good record?" (the note's unknown 6) as important as coherence itself.
- The "a quarter of the cost of sending the whole transcript" comparison ignores that the growing transcript can also be cached (the earlier part does not change). With caching the gap is smaller. The note's real point, that the whole-transcript approach grows without limit, still stands; the "quarter" figure should be dropped or recalculated with caching (C2).

**Proof-of-concept running cost (£20 to £80).** This covers the scored runs only. By my count the scored runs alone are nearer 3,500 to 4,000 calls than 1,500 to 2,500 (the candidate makes about 4 calls a turn, module 7 makes 2, and judging is one call per turn per run). More important, it leaves out the many development runs needed to tune the design before the scored runs. See my estimate in section 5.

## 5. My view: is a stage 3 proof of concept needed?

**Yes. Required, not skippable.** There is a risky assumption that no desk research can settle, and the CEO made proving memory and coherence a condition of gate 1 (decision 0037). If it fails, kill criterion 1 is hit, because there is no other clear reason to choose Narra.

**What it must prove (pre-registered before any run):**

1. **Coherence:** on the held-out 100-turn script, the candidate meets the note's absolute thresholds in 3 of 3 runs, and beats both baselines by the pre-set margin (T4).
2. **Affordable coherence:** it does so with a narrator and helper models whose measured cost per turn keeps a typical month under £2.50 per player, with heavy play capped. Passing only on a premium model counts as a fail on kill criterion 3.
3. **Visible coherence:** in a blind side-by-side read against at least one rival transcript and the whole-transcript baseline, a human can see the difference. This answers the Analyst's point that players must notice.

**Not in scope:** accounts, billing, interface polish, onboarding, safety moderation. A script and a database are enough. No real customer data, nothing public (pipeline stage 3 rules).

**Rough effort (time-boxed):** about **2 weeks elapsed, 8 to 12 agent working days**, with a hard stop at 10 working days and the result reported as-is.

| Work | Who (maker / checker) | Rough effort |
| --- | --- | --- |
| Two test scripts, fact ledger and scoring rules | QA or Product Manager / Architect | 1.5 to 2 days |
| Test harness, two baselines, judge, reload | Builder / QA | 2 to 3 days |
| Candidate memory design (record, retrieval, bookkeeping, check) and tuning on script A | Builder with Architect / Tech Lead | 3 to 5 days |
| Judge validation (human labels, planted contradictions) | QA / Tech Lead | 1 day |
| Scored runs on script B, rival play-through, blind read, report | QA / Tech Lead, then Auditor | 1 to 2 days |

**AI spend (CEO decision at gate 2):** my estimate is about £20 to £80 for the scored runs and £30 to £100 for development runs, so **about £50 to £180 in all**. I recommend asking the CEO for a hard cap (I suggest £150), with a stop-and-report at £100. Cost is mainly driven by the judge and the whole-transcript baseline. This is a recommendation; the amount is the CEO's call.

**Before stage 3 can start:** CEO spend approval; a decision record choosing the AI provider(s) (the default stack names none; new keys stored only as session environment variables, standard 7); a Security report for any SDK or package the harness installs (standard 8); and Security closing the old keys in the prototype files.

## 6. Changes required (for the Architect)

| # | Change | Must fix before gate 2 pack? |
| --- | --- | --- |
| C1 | Restate the cost multiplier against the Analyst's baseline (about 2.3 to 2.6x per turn for the full design), show the effect on kill criterion 3 (budget set-up: heavy play goes over), and say what cuts it (check only on hard-fact changes, smaller narrator, caps). Remove "apply these multipliers to the Analyst's figures" or correct it. | Yes |
| C2 | Recalculate or drop "about a quarter of the cost" of the whole-transcript approach, allowing for caching of the transcript. | Yes |
| C3 | Add test fixes T1 to T6 (held-out script, judge measured on contradictions, independent ledger, numeric "beat the baselines", baseline (a) redefined with the same model for all, numeric guardrails). | Yes |
| C4 | Add T7 to T10, or say why not. | Recommended |
| C5 | Add the qualifier to the 42% figure in section 1: "when a player actively tried to break the story". | Yes (it goes to the CEO) |
| C6 | Fix the source slips: AI Dungeon memory every **six** actions, not four; use the help page's actual words in quotation marks; mark the ConStory-Bench venue as unverified; caching price note for GPT-4o (50%). | Yes |
| C7 | Note the `canon` vs `canon_json` column mismatch in module 7 (from the Analyst), since module 7 is a baseline. Fix it in the baseline so we test the design, not a typo. | Recommended |
| C8 | Update the proof-of-concept call count and spend to include development runs (section 4 and 5 figures). | Yes |

## 7. Process notes for the improvement log

- The `work/P-002/reviews/` folder did not exist; this file creates it.
- The Friends & Fables help pages load by script and cannot be checked with a plain fetch. Research roles should record how a quote was captured (date, and whether by browser) for script-loaded pages.
- Cost figures from two roles used different starting points without saying so. Suggest a single shared "cost per turn" table owned by one role (the Analyst) that other notes refer to, rather than restating it.

## 8. What I read

| File | In full? |
| --- | --- |
| `work/P-002/research/2026-12-04-memory-coherence-feasibility.md` | Yes |
| `work/P-002/research/2026-12-04-opportunity-research.md` | Yes |
| `work/P-002/log.md` | Yes |
| `decisions/log.md`, entry 0037 | Yes (also 0003, 0010, 0036, 0038, 0039 lines for context) |
| `departments/product-engineering/pipeline.md` | Yes |
| `departments/product-engineering/gates.md` | Gate 2 and gate 3 sections only |

Outside sources fetched today: arXiv 2608.08160, 2603.05890, 2504.11900; AI Dungeon/Voyage help pages on forgetting, the memory system and context composition; Friends & Fables help article 4035786 (could not be read).

---

## 9. Re-check of revision 2 (2026-12-04)

The whole revised note was read again, including the change log, and its new cost working was reworked independently using the Analyst's prices.

### 9.1 Changes C1 to C8

| # | Applied? | Check |
| --- | --- | --- |
| C1 | **Yes** | Ratios against the Analyst's baseline now 2.4x (budget) and 2.5x (quality), matching my working. The lean design comes out at 1.7x / 1.8x; I reworked set-up A lean and got about $0.0022 per turn, as stated. Heavy-play caps (about 1,000 turns full, 1,500 lean, for £2.50) are right. "Quality tier is over at every level" is right: even lean B at light play is $4.03, above both $3.90 and $3.33. |
| C2 | **Yes** | The cached whole-transcript working checks out. Per-turn crossover is at about turn 110 (full) and 70 (lean), and the cumulative crossover is at about turn 220 and 135; I got the same. The note now argues for memory on long-lived stories, a hard size ceiling and the full-price resend after each break, not on short-story cost. This is a more honest case. |
| C3 | **Yes** | Held-out script B written and kept by QA or the PM; judge measured on its recall and false flags plus 9 of 10 planted contradictions; ledger from the transcript only; same narrator model for every system; numeric speed and cost limits; pre-registered outcomes. One deliberate difference on T4, ruled on below. |
| C4 | **Yes** | Fresh-process reload scored on the reload turns, the rule for excluding turns that stop making sense, an independent prose rater, and the rival play-through and blind read. |
| C5 | **Yes** | The adversarial qualifier is in sections 1, 2.4, 5.1 and the sources. |
| C6 | **Yes** | Six actions, not four; quotes now use the verified wording; ConStory venue marked unverified; GPT-4o caching at 50%; the Friends & Fables capture method is stated, and a browser check is required before quoting it at gate 2. |
| C7 | **Yes** | The mismatch is documented and fixed in the baseline only, otherwise module 7 is left as written. Correct for a fair baseline. |
| C8 | **Yes, with one small slip** | The calls and the dollar subtotals add up (scored $30 to $55, development $80 to $100, total $110 to $155, or £80 to £115). But the stated range is "£60 to £150", and the £60 lower end is below the note's own minimum of about £80. Say **"about £80 to £150"** in sections 1 and 5.4 (R2). The £150 cap and the stop-and-report at £100 are unchanged. |

The new riskiest assumption is right and I endorse it: **"a budget-tier narrator holds coherence given a good story record"**. It follows from the corrected cost work, it makes kill criteria 1 and 3 one test, and the cost guardrail in the test enforces it. Running the quality tier only when the budget tier fails, to tell a model gap from a design gap, is sensible and keeps spend down.

### 9.2 Ruling on "no worse" against the whole-transcript baseline

**Ruling: accepted, on one condition (R1).**

The Architect's reasoning holds. At 100 turns the whole transcript is fully in view and at its best, and the corrected cost work shows it is also cheap at that length. Narra's advantage is designed to appear beyond the length the test covers: no size limit, lower cost after about 200 turns, and no full-price resend on every return. Demanding a strict win at the baseline's best length could kill a design that wins where it matters. The absolute thresholds still apply in full, so "no worse" cannot let a weak build through: the candidate must still score 0 major contradictions, 3 or fewer minor, 9 of 10 probes, and so on. The "1 below on each measure" tolerance is acceptable for the same reason.

**What loosening it removes, and the condition.** With a tie allowed against baseline (a), nothing in the pre-registered outcomes now requires the candidate to be *better than anything a player can buy*. Beating module 7 only shows we beat the CEO's prototype. Kill criterion 1 is about rivals, and the Analyst's point is that the difference must be visible. The rival play-through and the blind read are in the note, but they don't count towards pass or fail. So:

- **R1 (condition of this ruling).** Add the rival comparison to the pre-registered outcomes. **Pass** also requires: (a) on the rival transcript(s), scored by the same judge over the same turns (excluding turns the rival's free tier blocked), the candidate's run has fewer major-plus-minor contradictions than each rival; and (b) in the blind read, the reader picks the candidate as keeping the story straighter than the rival in a majority of excerpts. If the candidate passes everything else but not this, the result is **Rework** and goes to the CEO as "coherent, but not visibly better than rivals" (kill criterion 1 leaning hit). If no rival's terms allow the play-through, say so in the gate 3 pack, and Pass rests on the blind read against baseline (a) alone, flagged as weaker evidence.
- **Recommended, not a condition:** report the 200-turn stretch result for candidate against baseline (a) next to the pass/fail. It is the only evidence for the "wins beyond 100 turns" claim the ruling relies on.
- **Small gap in the outcomes table:** results not listed (for example, budget tier meets every threshold but misses the cost limit) need a home. Add: "Any result not listed above is Rework, called by the Tech Lead and Architect together and reported to the CEO."

### 9.3 Final verdict

**Changes still needed: two small edits (R1 and R2), plus the one-line outcomes catch-all.** Everything else is accepted. None of these changes the conclusions, the difficulty rating, the effort or the spend cap. Once the lines are in, the note is **ACCEPTED** for the gate 2 pack. A line check by the Tech Lead is enough, with no full re-review.

**Proof-of-concept view (unchanged, updated for revision 2):** required. It must show that a budget-tier narrator with an automatically kept story record meets the absolute thresholds on a hidden script, is no worse than the whole transcript and better than module 7 and a rival, at £2.50 or less per typical player-month. About 2 weeks elapsed, 8 to 12 agent-days, hard stop at 10 working days. AI spend about £80 to £150, with a £150 cap and a stop-and-report at £100 (CEO decision at gate 2).

**Line check (2026-12-04): ACCEPTED.** R1 (rival margin in Pass, and its Rework row), R2 (about £80 to £150 in sections 1 and 5.4), R3 (catch-all outcome) and R4 (200-turn stretch reported by 50-turn block) are all present in section 4.1 and the change log, and they match the conditions in 9.2. The note can go into the gate 2 pack.

### 9.4 Line check of the staged proof of concept (S1, decision 0041)

Checked: change-log row S1, sections 1, 4.2, 5.4 and 6. The pass marks and outcomes in 4.1 are textually unchanged. The cost working agrees with the per-turn figures I accepted earlier: candidate about $0.31 per 100 turns, judging $1.30, stage 3 about $23, planned path £45 to £55.

**What is right:**
- **"No fixing in stage 3" is the correct rule.** Once script B has been seen, any fix tested on B would be tuned against it, which brings back the loophole T1 closed.
- Allowing a re-run only for an invalid run stops results being re-rolled until they pass.
- The stage 2 exit (every threshold on script A in two confirmation runs) is stricter than needed. That is fine, because it is a spend gate, not the pass.
- Using the real stage 3 judge in stage 1 is right.
- The early stop in stage 2 is sensible: if the candidate still has 3 or more major contradictions, or isn't ahead of module 7, after 5 tuning rounds, the team stops and reports.
- **First tranche £25:** makes sense, but it has no slack. Stage 1 is at most £5 and stage 2 at most £20.
- **£100 ceiling:** makes sense. It covers the planned path plus the quality-tier diagnosis plus one extra stage 2 tranche. A repeat on script C sits above it as a fresh CEO decision, which is correct.
- **Spend enforced by the harness:** a stop on logged cost is the real control. Provider limits are a backstop, and some providers enforce them late or monthly.

**Must fix (3):**
- **M1. Kill signal no longer reachable as written.** In 4.1 the kill signal is "fails the absolute thresholds in 2 or more runs on *both tiers*". Staged stage 3 runs only the budget tier on script B, and 2Q runs on script A. So the "both tiers on B" condition can never be met, and a clear failure on B falls into the catch-all as Rework. Restate the kill signal for the staged plan, for example: fails the absolute thresholds in 2 or more of 3 budget-tier runs on B **and** 2Q (if run) also failed on A, or can't beat module 7. Without 2Q evidence, the result is Rework, with the B result reported plainly. This is the one place where staging changed the meaning of an outcome.
- **M2. Spare script C rules.** Script C must be written in stage 0 together with A and B, by the same non-builder author, to the same shape. It is held exactly like B (out of the builder's reach) and used once only. Once B's results are seen, B becomes development material like A. After C is used there is no hidden script left, so any later attempt needs a new script written by a non-builder. Also add: **freeze and record the candidate's configuration and the judge's instructions and model at the end of stage 2**, before script B is opened. "No fixing" needs a fixed thing to point to.
- **M3. Name clash.** The test's "stage 0 to 3" collides with the pipeline's stage 3, the proof of concept itself. "Stage 3 allows no fixing" and section 6's "Before stage 3 starts" will confuse the CEO. Rename the test stages to **steps** (step 0 to step 3, step 2Q) throughout 4.2, 5.4, section 1 and the change log.

**Recommended (not blocking):**
- The narrator and judge are on different providers, so say how each tranche is split between the two accounts' limits.
- Start the rival play-through on script B during step 2, because Friends & Fables needs 4 days, so it doesn't hold up step 3.
- The 10-working-day hard stop should exclude days spent waiting for a tranche decision, or say that it includes them.

**Verdict on S1: ACCEPTED WITH CHANGES (M1 to M3).** Staging does not weaken any pass mark. M1 restores the kill path and M2 keeps the hidden-script protection intact across a Rework. After those edits, a line check is enough.

**Line check of M1 to M3 and L1 to L3 (2026-12-04): ACCEPTED.** The kill signal is restated and reachable (4.1). The script C and freeze rules are in 4.2, and the frozen record is checked by the Tech Lead as checker, with the Architect and Builder as makers. "Step" naming is consistent, and "stage 3" now means only the pipeline stage. The split of each tranche between the two provider accounts adds up (£6 + £19 = £25). The rival play-through starts in step 2 and is scored only by the frozen judge. Days waiting for the CEO pause the 10-day clock. Reporting a step 2 stop as Rework under the catch-all is accepted, since the CEO keeps the kill decision at gate 3. The note is ready for the gate 2 pack.

### 9.5 Line check of B1 (revision for the CEO's brief) and two rulings

Read: `work/P-002/brief.md` in full and the "Revision for the CEO's brief" section of the note, with change-log row B1. I reworked the cost per scene and per novel myself. Budget: narrator $0.0062, about $0.010 a scene, $0.62 a novel. Quality: $0.0361 before the 1.3 factor, about $4.40 a novel. These convert to £0.48 and £3.39 at $1.30 to the pound. The limits come out at 5.2 novels a month (web) and 4.4 (app) on budget. The tranche total is 5 + 20 + 30 = £55. The worst case is £95, under the £100 ceiling. All of this is right. Writing the story record only when a scene is locked is a real simplification, and treating the whole-novel baseline as a genuine contender is the honest call.

**Ruling 1: minor contradictions. Accept 6 per novel, with a clustering cap.**
- **Why:** the scored text is several times longer than before. Keeping 3 would make the bar several times stricter per word and would mostly measure the judge's nit-picking over 90,000 words. Six per novel is still stricter per word than the bar I accepted.
- **Condition:** no more than **2 minor contradictions in any 10 consecutive scenes**. A reader notices clusters, and the cap stops all six landing together, for example straight after the reload.
- **Unchanged:** 0 major contradictions; 0 major branch leaks; the margins against both baselines; the planted-element counts (30 facts, 8 returning characters, 6 threads, 15 returns, 10 probes, 5 traps). The new script must keep at least these counts.

**Ruling 2: cost pass mark. Accept a per-novel limit at 2 novels a month, set against the stricter app-store channel.**
- Using 2 novels a month, the top of the assumed typical range, is the right conservative choice.
- The sales channel isn't decided, so the pass mark is **£1.06 or less per novel** (the app-store limit of £2.12 a month ÷ 2). If the CEO decides web-only before step 3, it becomes **£1.25**. The budget tier, at about £0.48, passes either way, so this doesn't change the expected result.
- **Measured cost** covers everything a reader would trigger: narrator, rewrites, options, the previews the script opens, bookkeeping, checks, consolidation and the resend at the reload. It excludes the judge. Also report the 90-scene long-novel cost (informational) and the novels-a-month cap for heavy readers.

**Must fix (1):**
- **B1-M1. Previews must be the same for every system, and only locked text counts as story history.** The script must fix which previews are opened in each scene (for example, the first two options by position), and all three systems must follow the same rule. Every system, including baseline (a), the whole novel, must carry only the locked trunk as history, never discarded previews. Otherwise baseline (a) would be scored on leaks the candidate is protected from by design, or the reverse. The leak ledger is built from the discarded preview text, as stated.

**Rival:** PLOT (an AI-written story, page by page) is the right rival play-through for R1, if its terms allow. If PLOT has no "say your own" option, the planted material can't be fed in. In that case compare on contradictions and branch leaks over the same number of scenes, plus the blind read, and flag that comparison as partial in the gate 3 pack.

**Not blocking:** sections 1, 4.1 and 5 still describe 100 turns. The note says the revision section wins, which is acceptable for now, but the gate 2 pack must quote the revision figures. Fold them into the body at the next tidy-up.

**Verdict on B1: ACCEPTED WITH CHANGES.** Write rulings 1 and 2 into the pass marks, and make B1-M1. After that, a line check is enough.

### 9.6 Line check of N1 (revision 3: rulings applied, the CEO's design notes added)

Read: `work/P-002/ceo-design-notes.md` in full; change-log row N1; sections 3.3 and 4.1 (setup, ledgers, scoring, outcomes, one-line version); the step 0 to 3 rows of 4.2.

**Applied correctly:**
- Ruling 1, the clustering cap: 6 minor per novel, no more than 2 in any 10 scenes.
- Ruling 2: £1.06 per novel, or £1.25 web-only, counting everything the reader triggers and excluding the judge.
- B1-M1: fixed previews, and only locked text counts as history, for every system including baseline (a).
- Planted counts are written as minimums.
- PLOT is named as the rival, with the partial-comparison fallback.
- The CEO's recap rules in 3.3 are consistent with the design. The 4-key recap holds only the current scene, while threads, items and off-stage characters live in the story record, so prototype gap 4 is not brought back. Rejecting invented proper nouns in code is a good, testable rule.

**The new pass marks: measurable, fair, and safe against a weak build?**

| Pass mark | Measurable | Fair | Can a weak build pass? |
| --- | --- | --- | --- |
| Opening 8/10 or better | Yes, by blind rating | Yes. Same seed for every system, first opening only, no "regenerate" | **Yes, two ways.** (1) If the readers are AI agents or uncalibrated people, "8/10" isn't the CEO's 8/10. (2) An average can hide one weak opening (for example 9, 9, 6) |
| "Keep reading?" no worse than baseline (a) and the rival | Yes | Mostly. The order of systems shown should be randomised | **Yes.** If readers say no to everything, the candidate ties and passes. Ties are fine as a check against being drier than the alternatives, but there is no floor |
| Driver central in no more than 12 of 60 scenes, never 3 in a row | Only partly: "central beat" is a judge's call, and the judge is validated only on contradictions | Not quite. A "say your own" turn that steers to the driver counts against the narrator | **Yes.** A narrator that ignores the driver entirely (0 of 60) passes, and a story that never touches the lead's emotional engine is the flat book the CEO doesn't want |
| Two new Rework outcomes (opening below 8; "coherent but not gripping") | Yes | Yes. They correctly separate model or prompt problems from memory problems | No; they catch, not pass |

Branch leaks have the same validation gap as the driver mark: "0 major leaks" counts towards Pass, but nothing checks that the judge can find leaks.

**Must fix (4):**
- **N1-M1. Validate the judge on every judged measure that counts towards Pass, not only contradictions.**
  - *Leaks:* plant at least 5 leaks into a transcript copy; the judge must catch at least 4.
  - *Driver-central scenes:* the same non-builder person marks them on the 20% sample. The judge must find at least 80% of them, with no more than 20% false marks.
  - Until both checks pass, the leak and driver scores don't count.
- **N1-M2. Driver mark needs a floor and a fair count.**
  - *Floor:* the driver is central in **at least 3 scenes, at least one of them in the final third** (the note's own reasoning: the midpoint and the climax).
  - *Fair count:* the script lists any "say your own" turns that deliberately steer to the driver (no more than 3 per script). Scenes answering those turns are excluded from the ceiling count.
- **N1-M3. Make the opening rating mean the CEO's 8/10.**
  - At least one reader must be a person; the CEO, if he wishes, since it is his bar.
  - Every reader also rates, blind and mixed in, the CEO's two anchor openings from his design chat (the one he scored 6/10 and the Arthur Fenkle opening he scored 9/10). A reader's scores count only if they rate the 9/10 opening at least 2 points above the 6/10 one.
  - Pass needs an average of 8 or better **and** no single opening averaging below 7.
  - State that what is rated is the opening the CEO defined: about 180 to 220 words, a scene in motion, ending on a "your move" beat.
- **N1-M4. A floor for "keep reading?"** The candidate must get "yes" on **at least half** of its answers, otherwise the result is Rework ("coherent but not gripping"), as well as being no worse than baseline (a) and the rival. Randomise the order the systems are shown at each checkpoint. The absolute rate still goes to the CEO.

**Not blocking:**
- The one-line version says everything must hold "in 3 of 3 runs". "Keep reading?" is measured on run 1 only, and the opening is averaged across runs, so word it that way.
- Add an order of precedence to the outcomes table: Kill signal beats Rework, which beats Pass, when several rows apply.

**Verdict on N1: ACCEPTED WITH CHANGES (N1-M1 to N1-M4).** The new marks are the right things to measure, and they bring in the CEO's two real bars (the opening, and the driver not being the goal). As written, three of them can be passed by a weak or flat build, and two are scored by a judge nobody has checked. After the edits, a line check is enough.

**Line check of N2 (2026-12-04): ACCEPTED.** N1-M1 to N1-M4 and both non-blocking points are present in 4.1 and the change log. The Architect also excluded scripted steer-to-driver scenes from the floor count as well as the ceiling. That is accepted and correct: it stops the script, rather than the narrator, from meeting the floor. The note is ready for the gate 2 pack.
