# Gate 2 pack: Narra StoryTree (P-002), version 2

**Replaces the 14:58 pack.** Prepared by the Chief of Staff, 2026-12-04 16:24, after the ideation session with Ryn (15:38-16:00) and his input at 16:11 and 16:21.

- **Checked by:** Business Case Analyst (rivals and demand, revision 2), Tech Lead (test design, revision 4.3), Architect (checks of the test), Auditor (two checks of the evidence; it re-reads this pack and the test's sections 1b and 4b before this goes to Ryn).
- **What I read in full:** your quotes in `brief.md`; the test design revision 4.2, sections "In plain English", 1, 1b, 4b, 5 and 6 (the 4.3 changes I know from the Tech Lead's and Architect's reports; the Auditor read 4.3 in full); the rivals re-judgement, lines 1-60; every checker report filed today. Skimmed or not reopened: the earlier opportunity research and business case (their figures are carried from the 14:58 pack).

## In one line

**Recommendation: go to the proof of concept only, starting with £25.** It's a small, staged test of two things: can the AI hold a whole book together, and do real people prefer Narra's journey to doing it themselves in a chatbot? This is not a go to build Narra.

## What Narra is (your words, today)

- **For** people who love reading and dream of shaping their own stories but don't write. Roots: Fighting Fantasy and Choose Your Own Adventure.
- **How:** you bring a half-formed idea (a character, a plot, a world). A ghost writer who knows the craft guides it to clarity, then writes it scene by scene. You get three ways forward or your own, including its craft suggestions (e.g. "a flashback to Kyle's youth"). Nothing is locked: you can go back down another branch. Any genre.
- **"The joy is in the journey, the curation."** The edited ebook (Kindle and other e-readers) is a **paid** outcome. A shared library, where being remixed is the highest praise, comes later.
- **What you traded:** the 14:37 ideas of previewing a branch before locking it and a tree you can only look back down are replaced by going back, craft suggestions and the ebook.

## The rivals, one line each

- **General AI chatbots** (ChatGPT, Claude, Gemini): you ask for a story from your idea and steer it yourself. **The closest and biggest rival** (64% of UK adults have used one, Ofcom).
- **PLOT:** a small Korean app; the AI writes a novel page by page, you pick A or B, and it writes an ending (about $6.49 for 270 pages).
- **Noval** and **Nellie:** small apps that turn your idea into a whole book in one go, no steering. Nellie exports an ebook.
- **Sudowrite:** a tool for writers drafting their own novels.
- The new app details (Noval, Nellie, Sudowrite) are from their listings and are **unverified**.

**What might make Narra the one to choose (all unproven):** the reader doesn't have to drive; a planned whole-book arc; craft suggestions; going back; and a story that still holds together late in the book, where you expect chatbots to fail.

## Kill criteria (approved at gate 1, 0037)

| Criterion | Verdict now |
| --- | --- |
| 1. No clear reason to choose Narra over the biggest rivals | **Unclear, no lean either way.** Settled by the test (rule below), at gate 3 |
| 2. Paid rivals under £5 a month, with no sign people pay more | **Not hit.** Readers already pay about £9 to £10 a month |
| 3. AI cost above 30% of a realistic price | **Not hit on a budget AI model** (about **52p** of AI per finished novel). Hit on a premium model |
| 4. UK online-safety duties too costly | **Not hit if adults only.** Romance and the share of explicit content in this kind of use are gate 3 questions |

**Demand: mixed and weak.**
- **You're probably right that lots of people try this in chatbots.** The studies count messages, not people, and even 1% of ChatGPT's messages is a lot of attempts. One 2026 study describes a "solipsistic reader-writer, who both generates and consumes fiction": people who write stories with a chatbot just to read them themselves.
- **But:** most of that use comes from a small group of heavy users, much of it fan fiction and explicit material; nothing shows anyone would pay to leave a free chatbot for it; and it makes chatbots the rival to beat.

## The test, and how criterion 1 is decided

**Part 1, automatic (steps 0 to 3):** the AI writes full 60-scene novels: practised on a romance idea, then scored on an unseen thriller idea. It must have no story-breaking contradictions, get going back down a branch right, open at 8/10 or better on your scale, make craft suggestions that are judged good story moves, and cost £1.06 or less per novel. A full-length chatbot run (no set-up, as people really use it, typed to a fixed plan nobody can tune) is scored the same way. PLOT is checked on contradictions and on whether readers would keep reading.

**Part 2, real people (step 4, only if part 1 holds together):** 5 adults you know each bring their own idea.
- **A. Journey:** they steer Narra and their own chatbot for about 8-10 scenes each, then answer "Which would you rather keep going with?"
- **B. Late-book read:** they read, blind, a chapter two-thirds through (scene 40 of 60) from the full-length Narra and chatbot runs, then answer "Which would you keep reading?"
- **Narra wins a part only if 4 or 5 of the 5 choose it.** 3 to 2 counts as level.
- **Criterion 1 passes** if Narra isn't behind on a blind read of the full books (against the chatbot run, PLOT, and Noval if you buy it), and either it wins the journey without losing the late chapter, or it's level on the journey and wins the late chapter. **Anything else comes to you as "kill criterion 1 hit".** If Narra loses the journey but wins the late chapter (the result you predicted at 16:21), that comes to you by name, as a split, so you can judge it.

**Why it's fair (your 16:21 point):** the chatbot gets a real person prompting their own way, because that's what readers actually do, so your guided opening is part of what's tested. The short session favours the chatbot; the late chapter favours whichever holds together. **Stated plainly:** with only 5 people, it could pass by luck somewhat more than 1 time in 4. It's a direction, not proof of a market.

**Testers' privacy:** the team writes the invitation and privacy notice and you forward them, so no names or contact details reach us. We keep only each tester's code, their idea, the story they steered and their answers (including free-text comments), deleted within 30 days of the gate 3 report, and at most 90 days after collection.

## Money and time

| Step | What | Up to |
| --- | --- | --- |
| 0 | Build the test | £0 |
| 1 | A 10-scene trial | £5 |
| 2 | Practice novels | £20 |
| 3 | The scored test, on an unseen story plan | £30 |
| 4 | 5 testers: journey and late-chapter read | £5 |

- **Expected AI spend: £41.50 to £48.** Plus up to £8 if you buy one Noval book.
- **First ask: £25** (steps 1 and 2). Each later step is released only on the evidence (your rule, 0041). **Ceiling £100.** If every fallback is needed and you buy Noval, it could reach £108; the team stops and asks before passing £100.
- **Hosting must cost £0**, or it comes to you as a separate ask.
- **Time:** at most 10 working days for steps 0 to 3, plus 4 for step 4. Time spent waiting for testers is reported separately.

## Your decisions now

**Gate 2: go (to the proof of concept), kill, or rework?**

A go also moves your right to overrule criterion 1 (0037 says "at gate 2") to gate 3, where the test settles it.

With a go:

> **Decision 1: first test money.**
> **Options:** A) £25 (steps 1 and 2, with a short note after step 1); B) £5 (step 1 only, then you decide again); C) nothing yet.
> **Recommendation:** A. Mistakes still get caught at the £5 point, and it saves an extra stop.
> **Cost of waiting:** about a week costs nothing, because the free step 0 runs first.
> **Laptop task with it:** open two AI accounts (one for writing, one for judging) with spending limits of £10 and £15. The team sends step-by-step instructions.

> **Decision 2: adults only (18+)?**
> **Recommendation:** yes. It suits the content and keeps the safety rules light.
> **Default if no answer in 7 days:** yes (easy to undo).

**Coming later, not asked now:** before step 4, whether you'll forward the invitation to 5 adults (about 2¼ hours each) and approve the privacy notice wording; with step 3, the Noval book (up to £8).

**For gate 3:** writing in named authors' styles; romance and explicit content; the shared library.

## Sources

`brief.md` (CEO quotes to 16:21); `research/2026-12-04-poc-test-revision-4.md` (revision 4.3); `research/2026-12-04-criterion-1-rejudge.md` (revision 2); `research/2026-12-04-memory-coherence-feasibility.md` (revision 3); `business-case.md` (revision 3); `opportunity.md` (revision 2); checker reports in `reviews/` dated 2026-12-04.
