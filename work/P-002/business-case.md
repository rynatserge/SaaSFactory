# Business case: Narra StoryTree (P-002)

- **Route:** new venture (a passion project chosen to test the factory end to end, 0037)
- **Owner:** Business Case Analyst
- **Date:** 2026-12-04, revision 2. Rewritten for the CEO's brief: Narra is a **reading** experience, not a game.
- **Recommendation:** **go to stage 3 (proof of concept) only, on conditions.** This is not a go to build the product.
- **Inputs:**
  - `work/P-002/brief.md`
  - `work/P-002/opportunity.md`, including "Revision 2: reading-product rivals"
  - `work/P-002/research/2026-12-04-memory-coherence-feasibility.md`, including "Revision for the CEO's brief". **Its per-novel figures (B1) and the F1 arithmetic still need the Tech Lead's line check** (log 14:35 and 14:41); the stepped plan itself was accepted at 14:31.
  - Tech Lead review; decisions 0037 and 0041
- **Status:** not yet checked by anyone else. Not committed.

> **CEO material.** His prototypes and trials are **CEO direction (to confirm)**. `brief.md` is his current description. "About 300 pages" is a feel, not a fixed length.

---

## Recommendation

**Go to stage 3, the proof of concept, released £25 at a time, within a £100 ceiling.** On paper Narra now has a clear reason to exist: none of the big reading products gives you a new novel in your own taste, about your own character, that you steer. The economics work on a budget AI model: about **48p of AI cost per finished novel**. But both of these depend on one question nobody can answer from a desk: can a budget model write a whole book that still reads like the same gripping thriller at chapter 20? That is what the test measures, for an expected **£36 to £42**.

**The weak numbers:**
- There is no evidence yet that readers want to *steer* a novel rather than simply read one. Criterion 1 evidence is weak.
- We haven't sized the reader market.
- Paid ads don't pay back on a free-to-try model.

**Conditions of the go:** adults only; a budget-class AI narrator; and a cap of about 5 novels a month on any monthly plan. The last isn't needed if Narra charges per novel.

---

## Kill criteria (0037; unchanged)

| # | Criterion | Result | Hit? | Evidence |
| --- | --- | --- | --- | --- |
| 1 | No clear reason to choose Narra over the 5 biggest rivals | The biggest rivals are now Kindle+, Audible, Wattpad, Choices and a general chatbot used do-it-yourself. None offers a novel in your taste, about your character, that you steer. Previewing a branch, locking it as canon, and a tree you can look back down but never forward weren't found anywhere. **But** it only counts if the output reads like a real thriller over a whole book, and the "nobody does this" finding comes from listings, not hands-on use | **Unclear, no longer leaning hit.** The proof of concept decides it | **Weak** |
| 2 | Paid rivals under £5 a month, with no sign readers pay more | Readers pay £9.49 (Kindle+), £9.99 (Wattpad Premium+) and £14.49 (Choices VIP) a month, and about £8.66 for a printed book. Sub-£5 plans exist (Wattpad £4.99, Audible £5.99 is near it), but they sit alongside the dearer ones | **Not hit.** The anchor moves down, though: £9.99 a month is about the ceiling in a reading frame | Strong |
| 3 | AI cost per active player above 30% of a realistic monthly price | Budget model: **£0.48 a novel** (range £0.35 to £0.69). At £9.99 the limit is £2.50 (web) or £2.12 (app store), which is about **5 novels a month on the web, 4 through an app store**. Quality model: **£3.39 a novel**, over the limit even at one novel a month. Priced *per novel*, the budget model passes at any reading pace from £1.60 a novel before VAT | **Not hit on a budget model** (monthly plan capped at about 5 novels, or per-novel pricing). **Hit on a quality model** at £9.99 | Mixed: prices strong; novel shape and reading pace are assumptions |
| 4 | UK online-safety duties cost more than a small team can carry | Unchanged. One reader, no sharing, no sexual content: outside the Online Safety Act today. Duties for all chatbots are expected in 2027 and are affordable if adults only. Readers typing "say your own" still makes it an AI chatbot service | **Not hit today; likely not hit in 2027 if adults only.** Moves towards a hit with under-18s | Mixed. Not legal advice |

The Architect's pre-registered outcomes map to these: a Kill signal is a hit on criterion 1; "passes only on the quality tier" is a hit on criterion 3. The CEO keeps the right to overrule any hit.

---

## Who the rivals are (reading products; replaces the role-play set the CEO rejected)

- **A thriller from the shop** (Freida McFadden, Richard Osman and others): the same book for every reader, about £9. This is the bar Narra has to feel like.
- **Kindle+** (Amazon, formerly Kindle Unlimited): read as many e-books as you like for £9.49 a month.
- **Audible:** Amazon's audiobooks, £5.99 or £8.99 a month, one book credit a month on Premium.
- **Choices: Stories You Play:** an illustrated phone app of stories read chapter by chapter, with choices. Free; VIP £14.49 a month; special choices cost "diamonds".
- **Choice of Games:** text-only interactive novels with hundreds of pre-written choices. More than 150 titles since 2010.
- **Wattpad:** free serial stories by amateur and professional writers; £4.99 or £9.99 a month, or coins to unlock chapters.
- **PLOT** (Korea): **the closest direct rival.** An AI writes a story page by page and you choose A or B or type a line. Sold by pages: about $6.49 for 270 pages. Tiny, but it updates almost weekly.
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
- **The monthly habit,** but mind the anchor: Kindle+ gives *unlimited* books for £9.49. Audible's "one credit a month" shape (a monthly plan that includes one or two novels) fits our cost better than "unlimited".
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
The value anchors: a paperback (about £8.66 paid), Kindle+ (£9.49 a month, unlimited), PLOT (about £5 for 270 pages).

| Option | What the reader gets | Left per reader after VAT, payment fees and budget AI (web / app store) | Criterion 3 | Strength | Weakness |
| --- | --- | --- | --- | --- | --- |
| **A. £9.99 a month** | Read as much as you like, fair-use cap of about 5 novels (web) or 4 (app) | 1 to 2 novels: **£7.02 to £7.50 / £6.12 to £6.60**. At the cap: **£5.58 / £5.16** | Passes up to the cap | Matches Kindle+ and Wattpad Premium+; predictable revenue | Looks dearer than Kindle+'s *unlimited* £9.49; readers may cancel after one novel; needs a cap |
| **B. Per novel, about £4.99** | One novel, first chapters free | **£3.40 / £3.05** per novel | Passes at any pace (AI is 12% of the ex-VAT price) | Matches PLOT; low barrier; no cap needed | Least money per book; a reader who stops halfway has paid (or we refund) |
| **C. Per novel, about £6.99 to £8.99** | As B | **£5.05 to £6.68 / £4.47 to £5.89** | Passes at any pace | Priced like a book; same profit per book as a monthly subscriber reading 1 novel | Must feel worth a paperback; untested |
| *D. Monthly plan with 1 novel credit (Audible shape), £9.99* | 1 novel a month, extra novels at a per-novel price | As A at 1 novel: **£7.50 / £6.60** | Passes | Clear value; no cap argument | Two prices to explain |
| *Not viable: quality AI model* | Any of the above | At £9.99, one novel leaves £4.59 (web) and breaks the 30% limit | **Hit** | n/a | Would need at least £11.30 per novel before VAT (about £13.56 including VAT) |

**Working** (assumptions stated):
- AI costs £0.48 a novel on budget, £3.39 on quality (Architect B1, $1.30 to £1).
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
| Paid ads, free-to-try (UK iPhone installs about $2 to $5; games benchmark, **weak**) | **£64 to £192** | 9 to 27 months, or 10 to 38 books | **Does not pay back** |
| Paid ads, pay up front | **£14 to £36** | 2 to 5 months, or 2 to 7 books | Borderline |

Cost-per-install sources: [AppsFlyer Q3 2026](https://www.appsflyer.com/?p=549948); [Segwise](https://segwise.ai/blog/cpi-ipm-roas-benchmarks-optimizing-ad-spend.md). These are game apps, not reading apps.

**Value of one payer in year 1:** about **£28 to £30** on the monthly plan (4 months × £7.02 to £7.50). Growth therefore has to come from word of mouth.

### Proof of concept: stepped spend (0041; Architect B1, **awaiting Tech Lead line check**)
| Step | What it does | Expected | Tranche |
| --- | --- | --- | --- |
| 0 | Build the harness, write scripts A, B and C. A script is now about 60 scenes (a full novel) with a reload at scene 30 | £0 | n/a |
| 1 | Smoke test (10 scenes); prove the judge catches at least 9 of 10 planted contradictions | £3 to £5 | £5 |
| 2 | Rehearsal on script A; must pass every mark twice, including the new **0 major leaks from discarded branches** | £13 to £17 | £20 |
| 3 | Scored test on hidden script B, a 90-scene "long novel" run, rival comparison, blind read | about £20 | £30 |
| **Total** | | **£36 to £42** | **at most £55** |
| If needed | Quality-model diagnosis (2Q) £20; a second step 2 | | Worst case **£95**, ceiling **£100** |

**First tranche: £25** (steps 1 and 2), with a short note to the CEO after step 1.

**Rival for the play-through:** the Architect asks the Analyst to name one. **PLOT** is the obvious candidate (free pages; QA must check its terms first). If none is usable, a Pass rests on the blind read alone, flagged as weaker.

---

## Biggest risk
**A budget AI model can't write a whole novel that stays coherent and gripping.** This is criteria 1 and 3 in one question. A quality model may manage it, but costs about £3.39 a novel and breaks £9.99. A proof of concept is **required** (Tech Lead).

One gap to close: the test scores contradictions and gives prose a 1-to-5 rating on 10 scenes, but **nothing scores "does it read like a thriller"** (pacing, tension, an ending). I suggest the blind read also asks "would you keep reading?" at scenes 10, 30 and 60. This is a request for the Architect and Tech Lead, not a new pass mark.

**Second risk (commercial; the proof of concept won't test it):** unproven demand for *steering* a novel, plus paid ads that don't pay back. Possible check at gate 3: a waitlist page or a hands-on PLOT review. A waitlist collects personal data, so it's a CEO decision.

## What would change our mind
- **To kill:** a Kill signal, or a pass only on the quality model. Also the CEO admitting under-18s (criterion 4).
- **Towards rework:** the blind read finds it coherent but not a book people want to keep reading. Or measured cost per novel is above about £1.25 (the test's guardrail), which would squeeze the monthly plan.
- **Towards a stronger go:** readers prefer Narra to PLOT in the blind read; a measured cost below 48p; any demand signal for "personalised novel" or "AI novel".
- **Weakening it:** PLOT, or a big player (Amazon, Wattpad), ships book-length personalised stories that hold together.

---

## Decisions for the CEO at gate 2 (three)
The gate itself (go, kill or rework) comes first. These three go with it.

| # | Decision | Recommendation | Default if no answer in 7 days | Cost of waiting |
| --- | --- | --- | --- | --- |
| 1 | **First proof-of-concept tranche:** £25 (steps 1 and 2), or £5 (step 1 only), or nothing | **£25**, within a £100 ceiling; step 3 (£30 tranche) released only after step 2 passes | **No money is spent.** The free step 0 starts after a go | About a week costs nothing, because step 0 runs first |
| 2 | **Adults only?** | **Yes, 18+.** "Airport thriller" content suits adults, and it keeps criterion 4 at "not hit". Choices is rated 16+ for comparison | Yes (easy to undo before anything is built) | The safety plan and the gate 3 spec need it |
| 3 | **Criterion 3 is scored per *paying* reader** (free first chapters count as the cost of winning a customer)? | **Yes.** This doesn't move the 30% threshold. The stakes are now small, because a free sample costs about 3p a reader. Under the strict alternative, any free chapter "fails", which would mean charging from page one | Yes | Without an answer, criterion 3 can't be scored cleanly |

Pricing model (monthly or per novel), the price itself, and web or app store are **not needed at gate 2**. They come as options at gate 3, after the test has measured the real cost per novel.

---

## Number checks between the inputs
1. **opportunity.md is out of date in two places** (not mine to edit):
   - Its criterion 3 row and cost section still use turn-based caps (900 to 1,500 turns). The Architect's per-novel figures replace them, and opportunity.md says the Architect is re-checking.
   - Its "What we don't know" item 1 still quotes a **£150 cap**. The current figures are an expected £36 to £42 and a **£100 ceiling**.
2. **The proof-of-concept figures changed three times.** First £80 to £150 (cap £150), then a planned £45 to £55, then £35 to £41 (F1), and now **£36 to £42** (B1). Tranches £5, £20 and £30 throughout; ceiling £100. I've used B1. **F1 and B1 are waiting for the Tech Lead's line check.**
3. **Cost per novel:** $4.40 ÷ 1.30 = £3.38, against the £3.39 stated; $0.62 → £0.48 (the scene sum is $0.606). Rounding only. The Architect's plain-English section rounds these to "£0.50" and "£3.40".
4. **The test's cost guardrail of £1.25 a novel** assumes 2 novels a month; my pace check supports 1 to 2 as typical. Through an app store the matching figure would be £1.06; the budget model (£0.48) passes either.
5. **Open with the Tech Lead:** 3 or 6 minor contradictions allowed per novel. It doesn't affect the economics.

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
