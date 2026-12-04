(Filed word for word by the Chief of Staff, 2026-12-04 14:54. Note: F4 was overtaken during the check: N1-M1 to M4 were applied as N2 and ACCEPTED by the Tech Lead at 14:53.)

AUDITOR CHECK: P-002 Narra StoryTree, stage 2 evidence for the gate 2 pack (2026-12-04, about 14:55)

VERDICT: READY WITH CHANGES

The money figures agree across all three files, and every outside price I checked is correct. Two things need fixing before this goes to Ryn:
- **Old framing and stale text.** Parts of the files still describe the old game product or are out of date.
- **"Go" bias on kill criterion 1.** The case that Narra is clearly different from its rivals is stated more strongly than the evidence supports. The closest rival, PLOT, already sells almost the same idea in almost the same words.

None of this needs new research. It is rewording, marking old sections as replaced, and two additions to the pack.

---

## Findings, most serious first

**F1 (serious): kill criterion 1 leans towards "go", and the overlap with PLOT is not disclosed.**
Revision 2 drops the verdict from "unclear, leaning hit" to "unclear, no longer leaning hit". It gets there by judging Narra against the five biggest reading products (Kindle+, Audible, Wattpad, Choices, chatbots), which are not real substitutes. The closest rival, PLOT, is left out of the five because it is small. PLOT's own site (plotai.app, fetched today) says:
- "You're not the author — you're the reader"
- "The AI novel you don't write — you read"
- "Never lose the plot"
- "a personal daydream engine… the story only you wanted to read"
- "A/B choices or a blank line. Pick, or write what happens next."

That is close to Ryn's own line ("You're not the author and you're not the reader") and to Narra's core promise. Both files mention PLOT's "Never lose the plot", but neither says that PLOT already claims the same reader-not-writer positioning.

The business case's opening sentence also says "On paper Narra now has a clear reason to exist", while its own criterion 1 verdict is "Unclear" with weak evidence.

Fix:
- State criterion 1 against PLOT directly. Narra's only differences found are: previewing a branch before locking it, the look-back tree, and a story shaped like a whole book. All three come from app listings, not from using the app.
- Either keep "leaning hit" or justify dropping it on evidence, not on the choice of rivals.
- Replace "clear reason to exist" with wording that matches the "Unclear" verdict.

**F2 (serious): game-era text in opportunity.md is not all marked as replaced.**
The banners cover the old competitor table, the population estimate, the demand signals and the cost section. These parts have no banner and contradict the brief:
- Line 31, the problem statement: "Adults who enjoy stories want to *play* one".
- Lines 48-53, "How they solve it today": AI Dungeon, lorebooks, Friends & Fables credits.
- Line 166, the criterion 1 interpretation: still says "unclear, leaning hit", based on "onboarding… pitch with three hooks", and contradicts Revision 2.
- "What we don't know", items 1, 3, 4 and 8: "100+ turns", "turn counts", "guided stories rather than companion chat", and Character.AI's new owner.

There is also a game-era claim in the feasibility note. Section 1 tells Ryn "Every rival's players still complain that the story forgets", and section 5.1 cites AI Dungeon and Character.AI. Those complaints come from game products. The reading rivals have no reviews either way. This is fine as technical evidence but should be labelled as coming from game products.

Fix:
- Add superseded banners, or rewrite these parts to the reader framing.
- Write a reader-framed problem statement with an evidence strength. Gate 2 item 1 needs one, and it is currently missing.

**F3 (serious): the business case is behind the work it summarises.**
- Line 10 and number check 2 say B1 and F1 "need the Tech Lead's line check". The Tech Lead ruled at 14:43, N1 was applied at 14:49, and the Tech Lead returned N1-M1 to M4 at 14:52.
- Line 160 says "nothing scores 'does it read like a thriller'". N1 has since added the 8/10 opening score and the "keep reading?" check.
- Line 166 uses a £1.25 cost guardrail. The Tech Lead ruled £1.06 for app stores, or £1.25 for web only.
- Number check 5 says "3 or 6 minor contradictions" is still open. It was ruled at 6.
- Line 153 says the Architect "asks the Analyst" to name a rival. PLOT has since been named.
- Number check 1 says opportunity.md still quotes a £150 cap. It doesn't: line 174 now says £36-£42, £100 ceiling and £25 first. This claim is false and should be deleted.
- Line 12 says "Not committed". It was committed in 9c3f395.

Fix: refresh these lines before the pack draws on them.

**F4 (moderate): the feasibility note is still changing.**
The working copy of the research note has uncommitted changes, and the Tech Lead's N1-M1 to M4 (14:52) are not yet applied:
- a driver minimum
- opening calibration against Ryn's 6/10 and 9/10 examples
- a "keep reading?" minimum of half yes

These change pass marks. Fix: the pack must quote the pass marks only after those changes are applied and line-checked.

**F5 (moderate): decision 3 rests on a wrong premise and may not be needed.**
The business case says that under the strict reading, "any free chapter 'fails'". But criterion 3 compares AI cost per active player with 30% of a realistic monthly price, not with revenue. Counting free samplers (about 3p each) lowers the average cost per player, so the strict reading does not fail free chapters.

Fix: drop decision 3, or reword it correctly. That frees a slot for F6.

**F6 (moderate): gate 2 items are missing from the evidence.**
- **Time to reach gate 3.** gates.md says every pack shows "the cost and time to reach the next gate". The cost is there but the time is not. Inputs exist: the 10-working-day hard stop, and the design outlook's "no later than 10 working days after gate 2".
- **Screens and when the prototype is ready (gate 2 item 7).** This is now covered by design-outlook.md (14:51), but it is not yet in either evidence file. It must go into the pack.
- **A Laptop task for Ryn.** He deleted all OpenAI and Anthropic keys (0037). The test needs two AI provider accounts, with £10 and £15 spending limits, that only he can open. No file asks him for this. Fold it into decision 1 as a tagged task.
- **The AI provider decision record.** The Architect flagged this at 14:09 and step 0 requires it. Nobody owns it yet.

**F7 (minor): cross-file loose ends.**
- The design outlook's tree view shows "the branches you passed". The feasibility note says unlocked branches "are thrown away". These need to agree, or go to Ryn together with the open question on how much a preview shows.
- PLOT has free-text input (confirmed on its site), so the note's fallback for "If PLOT has no 'say your own'" can go.
- Business case, paid ads: free-to-try cost per payer is given as "£64 to £192". At $2-$5 per install, $1.30 to £1 and 2.0-2.1% converting, the low end is about £73-£77. The verdict ("does not pay back") does not change.
- The business case restates criterion 2 with "readers" where 0037 says "players", while calling the criteria "unchanged". Kill criteria can't change after gate 1, so quote them word for word.
- "Kindle+ (unlimited)": the Amazon page describes a catalogue, with up to 20 titles held at a time. "All you can read from its catalogue" is more accurate.

---

## The five checks

**1. Match to the brief.** Revision 2, the business case and the feasibility note (revision 3) describe a reading product:
- direct but never write
- three options plus "say your own"
- preview, lock as canon, look back but never forward
- a whole book that feels like a thriller

The "300 pages is a feel" note is respected. Game-era leftovers are listed in F2. Nothing else contradicts the brief.

**2. Honest verdicts.**
- Criterion 1 has a go bias (F1).
- Criterion 2, not hit: supported.
- Criterion 3, not hit on a budget AI model and hit on a quality one: supported, and the arithmetic checks out.
- Criterion 4: supported if Narra is adults only.

Outside claims I re-fetched today:

| Claim | Source | Result |
| --- | --- | --- |
| Kindle+ £9.49 a month, renamed 22 Oct 2026 | About Amazon UK | Confirmed |
| PLOT: 33 pages $1.29, 130 for $3.89, 270 for $6.49, 600 for $12.99; 1 rating; "turn 3 or turn 300"; 40 languages; Thriller genre | US App Store and plotai.app | Confirmed |
| Choices VIP £14.49; diamonds £1.99 to £99.99; keys £1.99 and £9.99; 24k ratings | UK App Store | Confirmed. Rated 16+, though the page shows 17+ in one place |
| Wattpad Premium £4.99, Premium+ £9.99; coins £2.99 to £7.99; 85k ratings | UK App Store | Confirmed |
| Audible Standard £5.99, Premium £8.99 | Audible UK | Confirmed |
| Choice of Games: 150+ novels since 2010, more than a dozen a year | Its about page | Confirmed |
| Immersive Novels $5.99 a month, first 4 chapters free, AI-written | US App Store | Confirmed |

**3. Numbers across the files.** They agree.
- Cost per novel: £0.48 on a budget AI model (range £0.35-£0.69), £3.39 on a quality model.
- Test spend: expected £36-£42, three amounts adding up to £55, worst case £95, ceiling £100, first £25 (split £10 / £15).
- Novels a month within the cost limit: about 5 on the web, 4 through an app store.
- I re-ran the business case's margins for options A to D, the reading-pace working, £1.60 and £11.30 per novel, and 3p per free sample. All correct.

The exceptions are F3 (stale guardrail and status lines) and the £64 low end in F7.

**4. CEO decisions.**
- There are three, each with a recommendation, a default and the cost of waiting.
- Every rival is explained in one line in the business case.
- Decision 3's premise is wrong (F5), and the Laptop task for provider accounts is missing (F6).
- Words to strip from the pack: "tranche", "canon", "baseline (a)", "module 7", "step 2Q", and codes like R1, B1, F1.

**5. Missing for gate 2.** The time to gate 3, the screens and prototype timing (it exists in design-outlook.md but must be carried into the pack), a reader-framed problem statement with an evidence strength, and the provider set-up task.

## Exact list of changes before filing the pack
1. Opportunity Analyst: restate criterion 1 against PLOT, including its positioning quotes. Re-justify or restore "leaning hit". Add banners or rewrite the parts listed in F2, and add a reader-framed problem statement.
2. Business Case Analyst: change the "clear reason to exist" wording. Refresh every stale line in F3. Fix or drop decision 3 (F5). Correct £64 and quote the criteria word for word (F7).
3. Architect: label the game-era complaint evidence in sections 1 and 5.1. Apply N1-M1 to M4 and get the Tech Lead's line check. Remove the "if PLOT has no 'say your own'" fallback. Agree with the Product Designer on whether passed branches are kept.
4. Chief of Staff, in the pack: add the time to gate 3, the screens and prototype timing from design-outlook.md, and the Laptop task for provider accounts. Give the provider decision record an owner. Use plain wording.

## Rule notes for the improvement log
- Agents writing "clock not checked by this agent" in the log (lines 15 and 26) breaks the timestamp discipline.
- Business case status lines go stale within minutes when several roles work in parallel. A "status as of HH:MM" line would help.

## Files read in full
- C:\Users\darry\SaaSFactory\work\P-002\brief.md
- C:\Users\darry\SaaSFactory\work\P-002\ceo-design-notes.md
- C:\Users\darry\SaaSFactory\work\P-002\opportunity.md
- C:\Users\darry\SaaSFactory\work\P-002\business-case.md
- C:\Users\darry\SaaSFactory\work\P-002\log.md (including entries up to 14:52)
- C:\Users\darry\SaaSFactory\work\P-002\design-outlook.md
- C:\Users\darry\SaaSFactory\departments\product-engineering\gates.md

## Read in part
- C:\Users\darry\SaaSFactory\work\P-002\research\2026-12-04-memory-coherence-feasibility.md: header, change log and sections 1, 4 and 5 (lines 1-436). The working copy had uncommitted changes while I read it.
- C:\Users\darry\SaaSFactory\decisions\log.md: entries 0035 to 0044, including 0037 and 0041.

I did not re-read the charters, definition-of-done.md, handoffs.md or the Tech Lead review for this scoped check. I edited no files. The fetched source pages are in my scratchpad only.
