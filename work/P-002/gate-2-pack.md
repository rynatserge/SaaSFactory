# Gate 2 pack: Narra StoryTree (P-002)

Prepared by the Chief of Staff, 2026-12-04 14:58. The evidence was checked by the Tech Lead (accepted 14:53) and the Auditor (re-check READY, 14:57).
Read in full by the Chief of Staff: `brief.md`, `business-case.md`, `ceo-design-notes.md` and your design chat. The research, feasibility note and design outlook were read in full by their makers and checkers; I've read their summaries and the sections quoted here.

## In one line

**Recommendation: go to the proof of concept only.** It's a small, staged test of whether an AI can write a whole novel that holds together and makes people want to keep reading. This is not a go to build Narra.

## What Narra is (your words, `brief.md`)

A reading experience where you direct the story but never write it. It grows into something that feels like a 300-page airport thriller, in your taste, about your character.

## Is there a real business? Honest answer: not proven yet

- **The problem:** readers want a new thriller in their taste, about their character, that they can steer. Evidence is **weak**: nobody has measured whether readers want to *steer* a novel rather than just read one.
- **Closest rival, PLOT** (a small Korean app, live in the US App Store; AI writes a story page by page and you choose A or B or type a line; sold by the page, about £5 for 270 pages). It already says *"You're not the author — you're the reader."* It has 1 rating and no known revenue or user numbers.
- **What only Narra seems to do:** preview a branch before locking it; a tree you can look back down but never forward; a story with a whole book's shape and a real ending. All three are seen from PLOT's listing and website, not hands-on.
- **Other reading rivals:** Kindle+ (£9.49 a month), Audible (£6 to £9), Wattpad (£5 to £10), Choices (up to £14.49). None gives a reader a new novel shaped by their choices.

## Kill criteria (approved at gate 1, 0037)

| Criterion | Verdict |
| --- | --- |
| 1. No clear reason to choose Narra over the biggest rivals | **Unclear, leaning hit.** PLOT is close. The test against PLOT decides it |
| 2. Paid rivals under £5 a month, with no sign people pay more | **Not hit.** Readers already pay about £9 to £10 a month |
| 3. AI cost above 30% of a realistic price | **Not hit on a cheaper AI model**: about **48p of AI per finished novel**, fine at £9.99 a month up to about 5 novels. **Hit on a premium model** (about £3.39 a novel) |
| 4. UK online-safety duties too costly | **Not hit if adults only** |

## The money

- **Per reader:** about £7 to £7.50 a month left after VAT, fees and AI at £9.99 (1 to 2 novels a month). Or about £3.40 to £6.70 per novel if sold book by book.
- **Growth** has to come from word of mouth. Paid ads don't pay back on a free-to-try model.
- **Pricing** (monthly or per novel, and the price itself) is your call at gate 3, once the test has measured the real cost.

## What the next step costs, and how long it takes

The proof of concept is staged (your rule, 0041). Each step must pass before money goes to the next:

| Step | What | Cost |
| --- | --- | --- |
| 0 | Build the test | £0 (your Claude plan) |
| 1 | 10-scene smoke test | about £5 |
| 2 | Full practice novels | about £15 to £20 |
| 3 | The real test: an unseen story script, against PLOT, read blind | about £20 to £30 |

- **Expected total:** £36 to £42. **Ceiling:** £100. Each AI account has a hard spending limit.
- **Time:** at most 10 working days of work (waiting for your decisions doesn't count). A clickable prototype for you to try could be ready about a week after the spec, which comes after a successful test.
- **What it must show:** an opening of 8/10 or better on your own scale (calibrated against your Helena 6/10 and Arthur Fenkle 9/10); readers wanting to keep reading at least half the time; no story-breaking contradictions; the lead's driver not taking over; better than PLOT in a blind read; and under about £1.06 of AI per novel.

## Your decisions

**Gate 2: go (to the proof of concept), kill, or rework?**

With a go, two decisions:

> **Decision 1: first test money.**
> **Options:** A) £25 (steps 1 and 2, with a short note to you after step 1); B) £5 (step 1 only, then you decide again); C) nothing yet.
> **Recommendation:** A. Mistakes still get caught at the £5 step, and you avoid an extra stop.
> **Cost of waiting:** about a week costs nothing, because the free step 0 runs first.
> **Laptop task with it:** open two AI accounts (one each for writing and judging), with spending limits of £10 and £15. Only you can do this, because the old keys were deleted. The team will send step-by-step instructions.

> **Decision 2: adults only?**
> **Recommendation:** yes, 18+. It suits thriller content and keeps the safety rules light.
> **Default if no answer in 7 days:** yes (easy to undo).

**For later (gate 3, not now):** how much a branch preview shows (a line, a paragraph, a scene), and whether passed branches stay visible in the tree as dead ends.

## Sources

`work/P-002/brief.md`, `opportunity.md` (Revision 2), `business-case.md` (revision 3), `research/2026-12-04-memory-coherence-feasibility.md` (revision 3, accepted), `design-outlook.md`, `ceo-design-notes.md`, `reviews/` (Tech Lead and Auditor).
