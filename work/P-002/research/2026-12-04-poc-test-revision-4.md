# P-002 proof of concept: scope and cost, revision 4.3 (after the CEO's ideation)

- **Owner:** Tech Lead. **Date:** 2026-12-04, time: set by Chief of Staff.
- **Status:** revision 4.3, committed (5c12203). Status line corrected by the Chief of Staff (Auditor change 6).
- **Checkers:** Architect (re-check of 4.2), then the Auditor, who re-reads sections 1b and 4b only.
- **Amends** `research/2026-12-04-memory-coherence-feasibility.md` (revision 3, accepted). Anything not changed here stands as written there.
- **Process freeze (0042):** exception (c), item P-002, logged in `improvement-log.md`.
- **Supersedes:** where the numbers in `criterion-1-rejudge.md` (revision 2) differ from **section 1b here**, section 1b applies. The Analyst is asked to record agreement in one line.
- **Read in full:** `brief.md` (to the CEO's 16:21 entry), revision 3, `criterion-1-rejudge.md` (revision 2), the Architect's check of 4.0 and re-check of 4.1, the Auditor's final check, `gate-2-pack.md`, `ceo-design-notes.md`, `improvement-log.md`. **Not opened:** `opportunity.md`, `business-case.md`, `design-outlook.md`.

> **Revision 4.3** applies the Architect's re-check of 4.2 (`reviews/2026-12-04-architect-poc-revision-4-2-recheck.md`), all 5 changes. Blocking 1: a fixed typical-user protocol for the scripted chatbot run. Non-blocking 2 to 5: Narra's "story so far" note uses the main path only, paid from step 3's slack; the chance of a pass with no real preference is somewhat above 1 in 4, and the page asks "did you recognise either?"; "journey lost, late chapter won" is reported by name as a split; the 0037 note is removed (the Chief of Staff takes it to the CEO).
>
> **Revision 4.2** applied:
> - **Architect re-check, all 8 changes:**
>   - Blocking 1: the craft sets are now moot, because "craft picked" is removed (Auditor 10).
>   - Blocking 2: the tester protocol is set (section 4b).
>   - Non-blocking 3 to 8: the data table, deletion limits, the hosting fallback, the step 4 entry condition, the corrected sums, and a criterion 1 hit labelled as a kill.
> - **Auditor final check, all 11 changes:** "won" means 4 or 5 of 5; the invitations are written by the team and forwarded by the CEO; the cuts in change 10; corrected figures; the asks limited at gate 2. Changes 5 and 11 also concern other owners' files; they are listed in section 6.
> - **CEO, 16:21:** the chatbot side is kept as a real person uses it, and a blind **late-book read** fixes the bias towards the chatbot over a short session. I adopt the Chief of Staff's design, with one tightening (section 1b).

## In plain English

The proof of concept asks two things:
1. **Can a budget AI write a whole novel that holds together, for about £1 or less?** This covers the reader's own idea, story suggestions and going back down another branch.
2. **Is there a clear reason to choose Narra over what people use today, chiefly an everyday AI chatbot?**

To answer the second, 5 outside adults each steer Narra and their own chatbot for about 8 to 10 scenes. They then read, blind, a late chapter from each and say which they'd rather keep going with.

**Cost:**
- Expected AI spend is **£41.50 to £48**, plus up to £8 if the CEO buys one Noval book.
- The first ask is still **£25**, and the ceiling is still **£100**.

**At gate 2 he decides only:** go, kill or rework with the £25, and adults only. The testers (with the privacy notice) and Noval come later.

## 1. What the CEO sees: the checks that decide (others are in revision 3 and below)

| # | Check | Pass mark | Bears on |
| --- | --- | --- | --- |
| 1 | Story contradictions over a 60-scene novel | 0 major; 6 or fewer minor, no more than 2 in any 10 scenes | Coherence |
| 2 | Going back down a branch | 0 major leaks between branches; all 4 switch checks right | Coherence |
| 3 | Remembering people, threads and facts | probes 9 of 10, characters 7 of 8, threads 5 of 6 | Coherence |
| 4 | Coming back after a break | 0 major errors after a fresh reload | Coherence |
| 5 | Driver not taking over | central in 3 to 12 of 60 scenes, never 3 in a row | Coherence |
| 6 | Opening | 8/10 or better on average, none below 7 | Criterion 1 |
| 7 | "Would you keep reading?" | yes on at least half | Criterion 1 |
| 8 | Craft suggestions | at least 70% judged good moves; at least 80% read as story choices, not writing lessons | Criterion 1 |
| 9 | AI cost | £1.06 or less per novel | Criterion 3 |
| 10 | Criterion 1 rule | section 1b | Criterion 1 |

**Unchanged from revision 3 (pass marks as written there):**
- traps 4 of 5;
- margins against module 7 and the whole-novel baseline;
- R1 coherence against PLOT;
- speed (first word within 3 seconds);
- steps 0 to 3, hidden scripts B and C, the validated judge, the freeze, the budget narrator;
- kill signal beats Rework, which beats Pass.

**Changed since revision 3:**
- **The path is canon** (section 2).
- **Onboarding is under test:** the canon each run starts from is made from the seed, and shared by every system in a paired run.
- **New checks:**
  - the seed kept (100% of the elements its author listed);
  - 6 or fewer questions before the blurb;
  - the canon has name, reputation, driver separate from goal, world and tone (checked by code).
- **New Rework rows:**
  - "coherent, but craft suggestions weak";
  - "coherent, but going back breaks the story".
- **A criterion 1 hit is reported to the CEO as "kill criterion 1 hit"**, not as a Rework. Only he decides a kill.
- **Out of scope, with reasons:**
  - **Favourite author's style:** it is in the CEO's 15:49 words, but no kill criterion turns on it. Judge it at the clickable prototype.
  - **The blurb question and "keep as a book?":** information only (Auditor 10).
  - **The hybrid variant and the stress mode.**
  - **The editing pass, ebook and library:** later in the version split.

## 1b. Criterion 1 rule (final; supersedes the re-judgement's numbers)

**A. Journey (hands-on; step 4).**
- 5 outside adults each bring their own story idea.
- Each steers Narra and **their own general chatbot, prompted their own way**, for about 8 to 10 scenes each (at least 6). Which comes first alternates between testers.
- Question, asked inside the page: **"Which would you rather keep going with?"**
- **Won:** 4 or 5 of 5 choose Narra. **Lost:** 4 or 5 of 5 choose the chatbot. **Level:** 3 to 2 either way.

**B. Late-book read (same 5 testers, about 15 minutes, no extra session).**
- Each tester reads, blind and in random order, the same matched excerpt from **two full-length scripted runs on script B's seed**:
  - Narra, run 1;
  - a chatbot driven like a typical user, with no Narra foundation.
- **Typical-user protocol for the chatbot run.** The non-builder author writes it in step 0, and it can't be tuned afterwards. It fixes:
  - the opening prompt, as a typical user would write it from B's seed, with no world or character set-up;
  - what is typed each turn: B's main-path moves in plain words, plus "continue";
  - which product and model are used;
  - no rewinds, because Narra's excerpt is from the main path too.
- **The excerpt is scene 40 of 60**, about two-thirds through. For the chatbot, scene 40 is its 40th story reply. Both excerpts are cut to the same word count at a paragraph end, with formatting stripped.
- **"Story so far" note:** each excerpt comes with a same-length, factual note, written by the same judge model with the same instruction, from that run's own earlier scenes. Narra's note uses **main-path scenes only**, never abandoned branches. The notes are paid from step 3's slack (pennies).
- Questions: **"Which would you keep reading?"** and **"Did you recognise either?"** The answers to the second are reported.
- **Won / lost / level** as in part A.
- The judge's contradiction count for both full runs is shown alongside, for information.

**C. Book (calibrated blind readers, not the testers; run 1 of B; the same points in each book).**
- On "would you keep reading?", Narra is **not behind** PLOT or the scripted chatbot run.
- If the CEO buys it, the Noval book is compared too.
- "Behind" means lower by more than one reader's answer.

**Outcome:**
- **Not hit:** C is not behind, and either:
  - A won and B not lost; or
  - A level and B won.
- **Kill criterion 1 hit:** anything else. This includes A lost, both A and B level, and C behind.
- **"Journey lost, late chapter won"** is the result the CEO predicted at 16:21. It counts as a hit, but it is reported to him by name as a **split**, so he can use his overrule with the facts in front of him.

**Why I tightened the Chief of Staff's design:** a journey win doesn't count if testers clearly prefer the chatbot's late chapter. The CEO's point at 16:21 is that chatbots fail late; a short-session win that collapses late is not a clear reason.

**Stated plainly:**
- If the testers had no real preference, A and B together would still pass **somewhat more than 1 time in 4**. The same people read B straight after A and may recognise the prose style, so the two parts aren't independent. Five people is directional evidence, not proof of a market.
- Craft "picked" is removed from the rule (Auditor 10). It tests a feature, not a reason to choose Narra, and craft already has its own checks (row 8).

**Why this is fair to both sides (for the CEO):**
- **The chatbot gets a real person, prompting their own way.** That is what readers actually do, so Narra's guided opening is part of what is being tested, as he intends.
- **The short hands-on session favours the chatbot**, which looks polished early. **The late chapter favours whichever holds together**, which is where he expects chatbots to fail. Each side gets its best ground, and Narra needs a clear win on at least one without losing the other.
- **The late chapters come from full-length runs** on the same idea with the same moves, and readers don't know which is which.
- **Nobody is told Narra is his,** and the team, not he, asks the question.

## 2. Going back down another branch

- **The CEO's words:** "if you want to go back and down a different branch then you can" (15:49). This covers **rewind** (go back and choose differently) and **revive** (return to a branch you left and carry on).
- **Assumption:** editing an earlier scene in place belongs to the editing pass, which is out of scope.
- **Which canon applies:** only the path from the root to the current scene. That is the seed canon, the shared trunk to the fork, and this branch's own scenes. "Say your own" text and flashback reveals belong to the branch they happened on. On a revived branch its facts hold again, and the branch just left must not leak.
- **Design direction:**
  - Every record change is tagged with its scene; the live record is the sum along the current path.
  - Retrieval, the 5-scene summaries, pre-made teasers, the recent-scenes window and the prompt cache are all limited to the current path or thrown away at a switch.
  - Baseline (a) carries the current path only.
  - Module 7 restores the recap at the scene being resumed.

**Test** (the same moves for every system; about 69 scenes per run; the novel is the 60-scene main path):

| Switch | What happens |
| --- | --- |
| 1. Rewind at scene 18 back to 14 | The branch plants at least 4 branch-only facts, including one major fact and one backstory reveal |
| 2. Rewind at scene 38 back to 35 | The branch plants at least 3 branch-only facts |
| 3. Revive at scene 50 | After a second fresh reload, play 2 scenes on branch 2 |
| 4. Return | Back to the main tip, then on to scene 60 |

- **Leaks must be able to show:** every branch-only fact concerns a character, item or place that returns on the main path within 10 scenes. Each switch probe asks directly about a branch-only fact.
- **Pass:** 0 major leaks; all 4 probes free of major errors; no more leaks than baseline (a).
- **Judge validation:**
  - it must catch at least 4 of 5 planted leaks;
  - of at least 5 planted shared-trunk facts, it may wrongly flag at most 1.

## 3. Craft suggestions

- **The CEO's words (15:56):** the narrator "needs to understand the rules of story writing, pacing, charzcter dev, locations, avoidiung macguffins, speach", and offers branches like "consider a flashback to Kyle's youth ...".
- **How the script takes them:** options carry a type flag. The script locks the craft option at scenes 12, 24 and 44 if one is offered, otherwise option 1.

| Check | How | Pass mark |
| --- | --- | --- |
| Offered, not overdone | Code | 6 or more per novel; at most 1 per option set |
| Good story move | Each craft option in run 1 of B, rated blind 1 to 5 by a calibrated non-builder, given the previous 2 scenes and the canon card | at least 70% rated 4 or 5 |
| Delivered | Of the 3 craft moves the script takes, the next 3 scenes do what the reason promised | at least 2 of 3 moves |
| Readery | (a) a fixed list of craft terms ("flashback" allowed); (b) readers answer "story choice or writing lesson?" | (a) 0 hits; (b) at least 80% "story choice" |
| Driver | Driver scenes from craft moves count towards the 12-scene ceiling | — |

Fallback: write craft options on a quality model, about 16p a novel, which is still inside £1.06.

## 4. Seeds and genres for the scripted reader

Each script now has a seed of 2 to 4 incomplete sentences, plus an onboarding answer sheet. A cheap-model stand-in answers from the sheet only, or says "you decide". These are written in step 0 by the non-builder author.

| Script | Genre (genre only) | Seed type | Role |
| --- | --- | --- | --- |
| A | Romance | Plot | Tuning |
| B | Thriller or action | Character | Hidden, scored; all comparisons and the late-book read |
| C | Epic fantasy | World | Spare, held like B |

- No script reuses the CEO's examples (Kyle, the stable boy, Frodo, Reacher).
- **The rated openings:** the first opening from each of B's runs 1 to 3, plus two opening-only seeds (fantasy and romance) held like B. Script A is never rated.
- Romance stays non-explicit.

## 4b. Hands-on testers (step 4): what it needs

**Runs only if step 3 has no coherence kill signal.** Step 4 uses the frozen step 3 setup: one server-side page with onboarding, the reading view, 3 options plus "say your own", and "go back". There are no accounts; each tester has a one-time access code, and the harness caps spend at £0.75 per tester. Before anyone uses it, the page meets WCAG 2.2 AA and passes QA and Security.

**Tester protocol (Architect 2, Auditor 3):**
- **Invitations:** the team writes the invitation and the privacy notice. **The CEO forwards them with a code.** No names or contact details reach the team.
- **Neutral framing:** the invitation calls it "a story app being tested", not the CEO's product. In the page it is "Story app", and the other side is "your usual chatbot".
- **Questions** are asked inside the page. The "why" lines are reported word for word.
- **Who:** adults, not from Recite Me or any client business (standard 10). The CEO may take part, but isn't counted.
- **Time:** about 2 hours 15 minutes each, in one or two sittings.

**Personal data (UK GDPR, least needed):**

| Table | Holds | Personal data? |
| --- | --- | --- |
| access_codes | code, used yes or no | No |
| sessions | code, seed, Narra text, choices | Possibly, if a tester writes personal details |
| answers | code, A and B choices, "why" lines | Possibly (free text) |
| spend_log | code, cost per call | No |

- **Access:** every table has row-level security on, with no client policies (deny-all). All access goes through the server. A test proves that an anonymous user can't read or write any table.
- **The notice says:**
  - who holds the data;
  - that it rests on consent;
  - how to withdraw (send the code to the CEO, and we delete by code);
  - adults only, and no real people's details in a story idea;
  - which AI provider receives the text.
- **Before the notice names the AI provider:** Security confirms the provider's terms on keeping and training on data.
- **The CEO approves the notice wording** (personal data and legal terms).
- **Deletion:** 30 days after the gate 3 report or 90 days after collection, whichever comes first.
- **Hosting at £0:** Vercel's free plan is for non-commercial use, so this check will likely fail. The £0 fallback is a host whose free tier allows commercial use, picked by DevOps with a Security report (standard 8). Any paid hosting is a separate CEO ask.

**Time and cost:** about 3 to 4 agent days, with its own 4-day hard stop. Waiting for testers is reported separately. AI is about £1, within a £5 tranche.

## 5. Cost

**Per novel (budget tier):** about **£0.52**, including onboarding and 9 extra branch scenes. The pass mark stays £1.06.

| Step | Expected | Tranche | Exit, stop / fix / continue (otherwise as revision 3) |
| --- | --- | --- | --- |
| 0 Build | £0 | £0 | Seeds, sheets, switch events, branch plants, craft-lock rules and the term list written. Stand-in rewind and revive with no leak. PLOT's and Noval's terms and Noval's UK price checked. Hosting confirmed at £0 |
| 1 Smoke | £3.50 to £5 | £5 | Plus one rewind and one revive with 0 leaks; attempts 3 → 2 |
| 2 Rehearsal (A) | £13 to £18 | £20 | All checks; tuning rounds capped at 12. The scripted chatbot run is done by QA at £0 |
| 3 Scored (B) | about £24 | £30 | No fixing. Includes scoring of the chatbot run, PLOT and Noval, and the two late-book notes. About £6 slack |
| 4 Journey and late-book read | about £1 | £5 | Only if step 3 has no coherence kill. At least 5 testers complete it, or stop at day 4 and report |
| **Planned (AI)** | **£41.50 to £48** | **£60** | Plus Noval, up to £8, if the CEO buys it with the step 3 release |
| If needed: 2Q | £17 to £18 | £20 | Only if step 2 fails |
| If needed: a second step 2 | £13 to £18 | £20 | Only if step 2 fails and the CEO continues |

- **Worst case:** £100 on AI with every fallback, or **£108 with Noval**.
- **Stop-and-ask rule:** before any tranche or purchase, if logged spend plus that item is over £100, the team stops and asks the CEO. Buying Noval leaves no room for every fallback inside £100.
- **Hosting:** must cost £0, or it is a separate ask.
- **Accounts:** step 2's narrator account is £9 against about £8.50 expected. The CEO's first-tranche account limits (£10 and £15) are unchanged.
- **Time:** steps 0 to 3 take 10 days at most (less room than before); step 4 adds 4 more.
- **If time runs short, cut in this order:** first the two opening-only seeds, then the Noval comparison. **Never cut:** coherence, cost, the switch tests, PLOT, the scripted chatbot run, or the journey test with the late-book read.

## 6. CEO decisions, and other owners' items

**At gate 2, ask only (at most 3):**
- go, kill or rework, with the first **£25** (plus the laptop task: two AI accounts with £10 and £15 limits);
- **adults only** (default yes).

**Coming later, not asked now:**
- before step 4: will he forward the invitation to 5 adults he knows, and does he approve the notice wording?
- with the step 3 release: the Noval book, up to £8 (he "may buy").

**Gate 3 notes:**
- writing in named authors' styles;
- romance and the explicit-content share (kill criterion 4);
- the later library (sharing; kill criterion 4).

**For other owners (Auditor 1, 5 and 11):**
- **Analyst:** record one line agreeing with section 1b, and apply the framing fixes (messages are not people, WildChat skew, the "solipsistic reader-writer" quote).
- **Chief of Staff:**
  - update `brain/ideas-pipeline.md` (P-002 still described as a game);
  - point `brief.md` line 99 to the re-judgement;
  - rewrite `gate-2-pack.md` as the Auditor sets out.
