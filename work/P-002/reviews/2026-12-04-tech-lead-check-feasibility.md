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
