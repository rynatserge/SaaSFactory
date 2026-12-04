# Business case: Narra StoryTree (P-002)

- **Route:** new venture (a passion project chosen to test the factory end to end, 0037)
- **Owner:** Business Case Analyst
- **Date:** 2026-12-04, revision 3. Revision 2 rewrote the case for the CEO's brief (Narra is a **reading** experience, not a game). Revision 3 applies the Auditor's change 2 (`reviews/2026-12-04-auditor-gate2-evidence-check.md`).
- **Status as of:** 14:56 (clock time, stamped by the Chief of Staff on filing)
- **Recommendation:** **go to stage 3 (proof of concept) only, on conditions.** This is not a go to build the product.
- **Inputs:**
  - `work/P-002/brief.md`
  - `work/P-002/opportunity.md`, including "Revision 2: reading-product rivals"
  - `work/P-002/research/2026-12-04-memory-coherence-feasibility.md`: revision 3 with N2, **accepted by the Tech Lead at 14:53**, ready for the gate 2 pack
  - Tech Lead review; Auditor check (14:54); decisions 0037 and 0041
- **Checks:** revision 2 was committed in 9c3f395. The Auditor checked it (READY WITH CHANGES) and this revision applies those changes. Revision 3 is not committed.
- **Criterion 1:** aligned with the Opportunity Analyst's restatement against PLOT ("unclear, leaning hit (weak evidence)"; opportunity.md, committed).

> **CEO material.** His prototypes and trials are **CEO direction (to confirm)**. `brief.md` is his current description. "About 300 pages" is a feel, not a fixed length.

---

## Recommendation

**Go to stage 3, the proof of concept, released £25 at a time, within a £100 ceiling.** **Kill criterion 1 (a clear reason to choose Narra) is unclear, leaning hit, on weak evidence.** The closest rival, **PLOT**, already sells almost the same idea in almost the same words:
- "You're not the author — you're the reader"
- "The AI novel you don't write — you read"
- "Never lose the plot"

The CEO's own line is "You're not the author and you're not the reader". The only differences found are previewing a branch before locking it, the look-back tree, and a story shaped like a whole book. All three come from PLOT's listings, not from using it. The economics do work on a budget AI model, at about **48p of AI cost per finished novel**.

Both questions come down to one thing a desk can't answer: can a budget model write a whole book that holds together and makes people want to keep reading, clearly better than PLOT? That is what the test measures, for an expected **£36 to £42**. The proof of concept is the cheap way to find out. It is not evidence that the reason exists.

**The weak numbers:**
- There is no evidence yet that readers want to *steer* a novel rather than simply read one. Criterion 1 evidence is weak.
- We haven't sized the reader market.
- Paid ads don't pay back on a free-to-try model.

**Conditions of the go:** adults only; a budget-class AI narrator; and a cap of about 5 novels a month on any monthly plan. The last isn't needed if Narra charges per novel.

---

## Kill criteria (0037; wording quoted exactly from 0037)

| # | Criterion (0037, word for word) | Result | Hit? | Evidence |
| --- | --- | --- | --- | --- |
| 1 | "no clear reason to choose Narra over the 5 biggest rivals" | **Against PLOT, the closest rival:** PLOT already makes the same promise (an AI novel you read and steer rather than write; "Never lose the plot"), with A/B choices or your own line, and sells by the page. Narra's only differences found are previewing a branch before locking it, the look-back tree, and a book-shaped arc with a real ending; all three come from listings, not hands-on use. PLOT ships updates almost weekly and could copy them. **Against the big reading products** (Kindle+, Audible, Wattpad, Choices, do-it-yourself chatbots), Narra is different, but those aren't close substitutes, so that comparison shouldn't move the verdict | **Unclear, leaning hit (weak evidence).** This matches the Opportunity Analyst's restatement against PLOT in opportunity.md. Narra's differences are branch preview and lock, the look-back tree and a whole-book shape, all taken from PLOT's site and listing, not from use. It stays leaning hit until the proof of concept beats PLOT in the blind read and a hands-on look at PLOT confirms the differences | **Weak** |
| 2 | "paid rivals charge under £5 a month with no sign players would pay more" | Readers pay £9.49 (Kindle+), £9.99 (Wattpad Premium+) and £14.49 (Choices VIP) a month, and about £8.66 for a printed book. Sub-£5 plans exist (Wattpad £4.99, Audible £5.99 is near it), but they sit alongside the dearer ones | **Not hit.** The anchor moves down, though: £9.99 a month is about the ceiling in a reading frame | Strong |
| 3 | "AI cost per active player above 30% of a realistic monthly price" | Budget model: **£0.48 a novel** (range £0.35 to £0.69). At £9.99 the limit is £2.50 (web) or £2.12 (app store), which is about **5 novels a month on the web, 4 through an app store**. Quality model: **£3.39 a novel**, over the limit even at one novel a month. Priced *per novel*, the budget model passes at any reading pace from £1.60 a novel before VAT | **Not hit on a budget model** (monthly plan capped at about 5 novels, or per-novel pricing). **Hit on a quality model** at £9.99 | Mixed: prices strong; novel shape and reading pace are assumptions |
| 4 | "UK online-safety duties cost more than a small team can carry" | Unchanged. One reader, no sharing, no sexual content: outside the Online Safety Act today. Duties for all chatbots are expected in 2027 and are affordable if adults only. Readers typing "say your own" still makes it an AI chatbot service | **Not hit today; likely not hit in 2027 if adults only.** Moves towards a hit with under-18s | Mixed. Not legal advice |

The Architect's pre-registered outcomes map to these: a Kill signal is a hit on criterion 1; "passes only on the quality tier" is a hit on criterion 3. The CEO keeps the right to overrule any hit.

---

## Who the rivals are (reading products; replaces the role-play set the CEO rejected)

- **A thriller from the shop** (Freida McFadden, Richard Osman and others): the same book for every reader, about £9. This is the bar Narra has to feel like.
- **Kindle+** (Amazon, formerly Kindle Unlimited): read as much as you like from its e-book catalogue, up to 20 titles at a time, for £9.49 a month.
- **Audible:** Amazon's audiobooks, £5.99 or £8.99 a month, one book credit a month on Premium.
- **Choices: Stories You Play:** an illustrated phone app of stories read chapter by chapter, with choices. Free; VIP £14.49 a month; special choices cost "diamonds".
- **Choice of Games:** text-only interactive novels with hundreds of pre-written choices. More than 150 titles since 2010.
- **Wattpad:** free serial stories by amateur and professional writers; £4.99 or £9.99 a month, or coins to unlock chapters.
- **PLOT** (Korea): **the closest direct rival.** An AI writes a story page by page and you choose A or B or type a line. Sold by pages: about $6.49 for 270 pages. It already uses Narra's positioning: "You're not the author — you're the reader". Tiny, but it updates almost weekly.
- **StoryLoom and Immersive Novels:** small AI apps where you choose at the end of each chapter. Immersive Novels is $5.99 a month, with the first 4 chapters free.
- **Do-it-yourself:** asking ChatGPT, Gemini or Claude for a story. Free or about £20 a month. This is how the CEO ran his trials, and the stories fell apart. **CEO direction (to confirm).**

## Adopt / adapt / avoid (from opportunity.md Revision 2, checked against its sources table)

**Adopt**
- **The book's bar:** chapter pacing, cliffhangers and a proper ending. The test should judge the output *as a book* (see Biggest risk).
- **The chapter-end choice and a chapter-a-day rhythm** (Choices). These match Narra's scene-by-scene loop.
- **Free first chapters** (StoryLoom, Immersive Novels, Choices). For Narra they are almost free: about 4 scenes cost about **3p** in AI.
- **Proof that adults buy long, text-only choice fiction** (Choice of Games, 150+ titles).
- **Later: listening.** Audio narration is how many people "read" thrillers (Audible).

**Adapt**
- **Price by the book, not the turn.** PLOT sells by pages; we'd sell "your novel" like a book (see Pricing).
- **The monthly habit,** but mind the anchor: Kindle+ gives all-you-can-read from its catalogue for £9.49. Audible's "one credit a month" shape (a monthly plan that includes one or two novels) fits our cost better than "unlimited".
- **The memory claim.** PLOT leads with "Never lose the plot", so memory is the battleground here too. Narra should claim it only with measured results.

**Avoid**
- **Charging at the moment of immersion.** Choices' pay-per-choice diamonds make the reader pay mid-scene.
- **"Stop whenever" stories.** PLOT ends when you say so; Narra's promise is a book-shaped story with a real climax.
- **Pricing one story above a paperback,** or looking like "a worse library" next to Kindle+.
- **Menu-of-genres starts** (StoryLoom). Narra starts from the books and films you love, which is richer.
- **The do-it-yourself failure:** a story that falls apart or runs out of room, with the reader left to fix it.

---

## The case

### Who pays, and why
- **Who:** adults who read for pleasure, especially thrillers and genre fiction, who would like a book "in your taste, about your character" and enjoy choosing where it goes, without writing anything.
- **Why:** something no book or subscription can offer, a new novel shaped by their choices; and something do-it-yourself chatbots can't deliver, a story that holds together for a whole book.
- **How many:**
  - **Not yet sized for readers.** The earlier figure of 400 to 2,000 UK subscribers was built on AI role-play users and no longer applies.
  - Context: 53% of UK adults say they read regularly ([Reading Agency 2025](https://peters.co.uk/news-page/reflections-on-the-state-of-the-nations-adult-reading), secondary). The median British adult read or listened to **3 books** in the past year, and 40% none ([YouGov 2025](https://yougov.com/en-gb/articles/51730-40-of-britons-havent-read-a-single-book-in-the-last-12-months)).
  - Nobody has measured what share would pay to *steer* a novel. Evidence: none found.

### Reading pace (re-checked)
The Architect assumed a typical reader finishes 1 to 2 novels a month and a heavy reader 4 to 6.
- **Reading time:** fiction is read at about **260 words a minute** (range 200 to 320) ([Brysbaert 2019, meta-analysis of 190 studies](https://www.Gwern.net/doc/psychology/linguistics/2019-brysbaert.pdf)). A 90,000-word novel is therefore about **6 hours** of reading. Add about 30 to 60 seconds per scene for choosing and previewing, and it comes to about **6.5 to 7 hours per novel** (my working).
- **What that means for pace:**
  - Half an hour a day, 4 days a week, is about 1 novel a month.
  - An hour a day is about 4.
  - Two hours a day is about 9.
- **Verdict:**
  - **Typical 1 to 2 is reasonable for paying readers.** They are self-selected heavy readers; the median adult reads only 3 books a *year*.
  - **Heavy 4 to 6 is reasonable, but the tail goes higher** (8 to 10 is possible), so a monthly plan needs its cap.
  - Shorter novels (if "feels like 300 pages" lands at fewer words) cost proportionally less *and* are finished faster, so the risk roughly cancels out.
  - **Evidence: weak** (our inference from reading speed; no data on interactive reading).

### Pricing hypotheses (the CEO sets prices; these are options, priced on value)
The value anchors: a paperback (about £8.66 paid), Kindle+ (£9.49 a month, all-you-can-read from its catalogue), PLOT (about £5 for 270 pages).

| Option | What the reader gets | Left per reader after VAT, payment fees and budget AI (web / app store) | Criterion 3 | Strength | Weakness |
| --- | --- | --- | --- | --- | --- |
| **A. £9.99 a month** | Read as much as you like, fair-use cap of about 5 novels (web) or 4 (app) | 1 to 2 novels: **£7.02 to £7.50 / £6.12 to £6.60**. At the cap: **£5.58 / £5.16** | Passes up to the cap | Matches Kindle+ and Wattpad Premium+; predictable revenue | Looks dearer than Kindle+'s all-you-can-read £9.49; readers may cancel after one novel; needs a cap |
| **B. Per novel, about £4.99** | One novel, first chapters free | **£3.40 / £3.05** per novel | Passes at any pace (AI is 12% of the ex-VAT price) | Matches PLOT; low barrier; no cap needed | Least money per book; a reader who stops halfway has paid (or we refund) |
| **C. Per novel, about £6.99 to £8.99** | As B | **£5.05 to £6.68 / £4.47 to £5.89** | Passes at any pace | Priced like a book; same profit per book as a monthly subscriber reading 1 novel | Must feel worth a paperback; untested |
| *D. Monthly plan with 1 novel credit (Audible shape), £9.99* | 1 novel a month, extra novels at a per-novel price | As A at 1 novel: **£7.50 / £6.60** | Passes | Clear value; no cap argument | Two prices to explain |
| *Not viable: quality AI model* | Any of the above | At £9.99, one novel leaves £4.59 (web) and breaks the 30% limit | **Hit** | n/a | Would need at least £11.30 per novel before VAT (about £13.56 including VAT) |

**Working** (assumptions stated):
- AI costs £0.48 a novel on budget, £3.39 on quality (feasibility note, accepted at 14:53; $1.30 to £1).
- VAT is 20%. App stores keep 15%. Stripe charges 1.5% + 20p per payment ([Stripe UK](https://stripe.com/gb/pricing)), so its fixed 20p weighs more on small payments. Stripe Billing and Tax fees are not included (assumption: about 10p).
- Example: £4.99 → £4.16 before VAT → minus 27p Stripe → minus 48p AI = £3.40.

**Reading:** a **monthly plan earns more per reader if they read 1 to 2 novels; per-novel pricing is the safer cost model** and matches how readers buy books. **My suggestion to test, not a price:** option D. It combines A's predictable monthly revenue with C's "a book has a price", and it makes the cap unnecessary. Web or app store, and the exact prices, are decisions for the CEO later, not at gate 2.

### Sales view
| Question | Answer | Basis |
| --- | --- | --- |
| **Who signs** | One adult reader, paying by card or through an app store account. No contract | Consumer |
| **Sales cycle** | Minutes. Free first chapters, then pay to carry on; 89% of app trials start on the day of download | [Adapty 2026](https://adapty.io/state-of-in-app-subscriptions/) (via search) |
| **How we reach them** | Reader communities rather than gamer ones: BookTok and Bookstagram, thriller reader groups, app store search for "interactive stories", and shareable jacket blurbs. Product-led, because SaaSFactory has no Sales or Marketing department until after the pilot | Constitution section 9 |
| **Download to paying** | 2.0% median; 10.7% when the app asks for payment up front, 2.1% for free-to-try (within 35 days) | [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) |
| **How long subscribers stay** | AI apps: 6.1% of monthly subscribers are still paying after 12 months, which is about **4 paid months** in year 1 (my working) | [PPC Land on RevenueCat](https://ppc.land/ai-apps-earn-41-more-per-user-but-churn-30-faster-revenuecat-finds/) |

**Cost to win a paying reader, and payback** (monthly £9.99 web, £7.02 to £7.50 a month per reader; or per novel at £6.99 to £8.99, £5.05 to £6.68 per book):

| Route | Cost per payer | Payback | Verdict |
| --- | --- | --- | --- |
| Word of mouth, free first chapters | **Under £2**: 3p of AI per sampler ÷ 2.1% | Within the first month or first book | Works |
| Paid ads, free-to-try (UK iPhone installs about $2 to $5; games benchmark, **weak**) | **£73 to £192** ($2 to $5 ÷ 2.0% to 2.1% converting, at $1.30 to £1; the low end is £73 to £77) | 10 to 27 months, or 11 to 38 books | **Does not pay back** |
| Paid ads, pay up front | **£14 to £36** | 2 to 5 months, or 2 to 7 books | Borderline |

Cost-per-install sources: [AppsFlyer Q3 2026](https://www.appsflyer.com/?p=549948); [Segwise](https://segwise.ai/blog/cpi-ipm-roas-benchmarks-optimizing-ad-spend.md). These are game apps, not reading apps.

**Value of one payer in year 1:** about **£28 to £30** on the monthly plan (4 months × £7.02 to £7.50). Growth therefore has to come from word of mouth.

### Proof of concept: stepped spend (0041; feasibility note revision 3 with N2, **accepted by the Tech Lead at 14:53**)
| Step | What it does | Expected | Tranche |
| --- | --- | --- | --- |
| 0 | Build the harness, write scripts A, B and C. A script is now about 60 scenes (a full novel) with a reload at scene 30 | £0 | n/a |
| 1 | Smoke test (10 scenes); prove the judge catches at least 9 of 10 planted contradictions | £3 to £5 | £5 |
| 2 | Rehearsal on script A; must pass every mark twice, including the new **0 major leaks from discarded branches** | £13 to £17 | £20 |
| 3 | Scored test on hidden script B, a 90-scene "long novel" run, rival comparison, blind read | about £20 | £30 |
| **Total** | | **£36 to £42** | **at most £55** |
| If needed | Quality-model diagnosis (2Q) £20; a second step 2 | | Worst case **£95**, ceiling **£100** |

**First tranche: £25** (steps 1 and 2), split £10 to the narrator's AI account and £15 to the judge's, with a short note to the CEO after step 1.

**Time:** a hard stop at 10 working days. The clock pauses while the team waits for a CEO decision.

**Key pass marks** (accepted at 14:53; the full list is in the feasibility note):
- **Coherence:** 0 major contradictions; 6 or fewer minor per novel, with no more than 2 in any 10 scenes.
- **Branches:** 0 major leaks from discarded branches.
- **Cost:** £1.06 or less per novel (app store), or £1.25 if the CEO decides web-only.
- **Opening:** averages 8/10 or better, with none below 7, rated by calibrated readers.
- **"Would you keep reading?":** yes at least half the time, and no less often than the whole-novel comparison and the rival.

**Rival for the play-through:** **PLOT**, if its terms allow (QA checks).

---

## Biggest risk
**A budget AI model can't write a whole novel that stays coherent and gripping.** This is criteria 1 and 3 in one question. A quality model may manage it, but costs about £3.39 a novel and breaks £9.99. A proof of concept is **required** (Tech Lead).

"Does it read like a thriller" is now scored. The test has the 8/10 opening bar, the "would you keep reading?" minimum of half yes, and a check that the lead's driving motive doesn't take over the story (Tech Lead, 14:53). A pass on all three, against PLOT, is the evidence criterion 1 needs.

**Second risk (commercial; the proof of concept won't test it):** unproven demand for *steering* a novel, plus paid ads that don't pay back. Possible check at gate 3: a waitlist page or a hands-on PLOT review. A waitlist collects personal data, so it's a CEO decision.

## What would change our mind
- **To kill:** a Kill signal, or a pass only on the quality model. Also the CEO admitting under-18s (criterion 4).
- **Towards rework:** the blind read finds it coherent but not a book people want to keep reading. Or measured cost per novel is above £1.06 (the test's cost pass mark; £1.25 if web-only), which would squeeze the monthly plan.
- **Towards a stronger go:** readers prefer Narra to PLOT in the blind read; a measured cost below 48p; any demand signal for "personalised novel" or "AI novel".
- **Weakening it:** PLOT, or a big player (Amazon, Wattpad), ships book-length personalised stories that hold together.

---

## Decisions for the CEO at gate 2 (two from this case)
The gate itself (go, kill or rework) comes first. These two go with it.

| # | Decision | Recommendation | Default if no answer in 7 days | Cost of waiting |
| --- | --- | --- | --- | --- |
| 1 | **First proof-of-concept money:** £25 (steps 1 and 2), or £5 (step 1 only), or nothing. **With a Laptop task:** open two AI provider accounts, with spending limits of £10 and £15. Only the CEO can do this, because he deleted the old keys (0037) | **£25**, within a £100 ceiling; step 3 (£30) released only after step 2 passes | **No money is spent.** The free step 0 starts after a go | About a week costs nothing, because step 0 runs first. After that, step 1 waits for the accounts |
| 2 | **Adults only?** | **Yes, 18+.** "Airport thriller" content suits adults, and it keeps criterion 4 at "not hit". Choices is rated 16+ for comparison | Yes (easy to undo before anything is built) | The safety plan and the gate 3 spec need it |

**Decision 3 is dropped.** It was premised on a mistake (Auditor F5). Criterion 3 compares AI cost per active player with 30% of the price, not with revenue. Counting free samplers (about 3p each) lowers the average cost per player, so free chapters pass on either reading. Nothing needs confirming, and the slot is free for the Chief of Staff.

Pricing model (monthly or per novel), the price itself, and web or app store are **not needed at gate 2**. They come as options at gate 3, after the test has measured the real cost per novel.

---

## Number checks between the inputs
The Auditor (14:54) found that the numbers agree across the files. What remains:
1. **opportunity.md:** its criterion 3 row and cost section still use turn-based caps (900 to 1,500 turns). The Architect's per-novel figures replace them. (My earlier claim that it still quoted an out-of-date spending cap was wrong and is withdrawn.)
2. **Proof-of-concept figures:** I use the accepted figures. Expected £36 to £42; £5, £20 and £30 released in turn; worst case £95; ceiling £100; first £25.
3. **Cost per novel:** $4.40 ÷ 1.30 = £3.38, against the £3.39 stated. Rounding only.
4. **Cost pass mark:** £1.06 per novel (app store) assumes 2 novels a month, which my pace check supports. The budget model (£0.48) passes it.

## Sources added by this case
(All other sources are cited in the input files.)
- [Brysbaert 2019, reading rate meta-analysis](https://www.Gwern.net/doc/psychology/linguistics/2019-brysbaert.pdf) (via search)
- [YouGov 2025, books read by Britons](https://yougov.com/en-gb/articles/51730-40-of-britons-havent-read-a-single-book-in-the-last-12-months) (via search)
- [Reading Agency 2025, via Peters](https://peters.co.uk/news-page/reflections-on-the-state-of-the-nations-adult-reading) (via search, secondary)
- [Stripe UK pricing](https://stripe.com/gb/pricing)
- [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/)
- [PPC Land on RevenueCat](https://ppc.land/ai-apps-earn-41-more-per-user-but-churn-30-faster-revenuecat-finds/)
- [Adapty 2026](https://adapty.io/state-of-in-app-subscriptions/)
- [AppsFlyer](https://www.appsflyer.com/?p=549948); [Segwise](https://segwise.ai/blog/cpi-ipm-roas-benchmarks-optimizing-ad-spend.md)
