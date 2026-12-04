# Business case: Narra StoryTree (P-002)

- **Route:** new venture
- **Owner:** Business Case Analyst
- **Date:** 2026-12-04 (stage 2; due 2026-12-18)
- **Recommendation:** **go to stage 3 (proof of concept) only, on conditions.** This is not a go to build the product.
- **Inputs:** `work/P-002/opportunity.md` (Opportunity Analyst, final); `work/P-002/research/2026-12-04-memory-coherence-feasibility.md` (Architect, accepted by the Tech Lead; the staged plan in sections 4.2 and 5.4 is **still waiting for the Tech Lead's line check**, log 14:27); `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md`; decisions 0037 and 0041.
- **Status:** not yet checked by anyone else. Not committed.

> **CEO material.** Anything from the CEO's prototypes and trials is **CEO direction (to confirm)**. It shows what he wants, but it is not a spec.

---

## Recommendation in one paragraph

**Go to stage 3, the proof of concept, released £25 at a time, within a £100 ceiling. No product build yet.** None of the four kill criteria is clearly hit today, but two of them depend on one question nobody can answer from a desk: can a *cheap* AI narrator, given a good story record, keep a long story straight, and do it visibly better than the rivals? If it can't, criteria 1 and 3 are both hit and we should kill. The test that answers it costs about £45 to £55 in AI usage. The weak numbers are commercial, and the proof of concept will not fix them. In the UK alone this is a niche: about £2,600 to £13,000 a month of profit after AI and payment costs, at a 1% to 5% share of payers. Paid advertising does not pay back on a free-to-try model, so growth has to come from word of mouth and communities. As a pure commercial bet this would be marginal. As the factory's end-to-end test (0037), with a cheap, staged next step, it is worth taking.

**Conditions of the go:** adults only; a budget-class AI narrator; every paid plan has a monthly turn cap; no free daily allowance (a one-off trial instead). Each one comes from the numbers below.

---

## Kill criteria (approved at gate 1, decision 0037; unchanged)

| # | Criterion | Threshold | Result | Hit? | Evidence strength |
| --- | --- | --- | --- | --- | --- |
| 1 | Clear reason to choose Narra over the 5 biggest rivals | Hit if there is no clear reason | The only real reason found is better long-story memory, which is the most common complaint in story games (14 of 24 reviews sampled). It is **unproven**. The "stories you love, then a pitch and hooks" opening wasn't found at any rival, but it could be copied in weeks | **Not decided. Leaning hit** until the proof of concept passes, including the blind read against a rival | Mixed (memory complaints); weak ("nobody else does the onboarding") |
| 2 | Paid rivals charge under £5 a month, with no sign players would pay more | Hit if rivals are under £5 and there is no sign of more | UK App Store: AI Dungeon £9.99 to £49.99; Character.AI+ £9.99. Sub-£5 tiers (Character.AI Lite £1.99 and £4.99) sell alongside the dearer ones | **Not hit** | Strong |
| 3 | AI cost per active player above 30% of a realistic monthly price | Hit if over 30% | At £9.99 the limit is £2.50 a month on the web and £2.12 through an app store. With a budget narrator plus good memory, a typical player (600 turns) costs about £1.43. A heavy player (2,000 turns) costs about £4.77, which is **over**, so a cap of about 900 to 1,050 turns a month is needed. With a quality narrator it is over at every level of play | **Not hit, on conditions:** budget narrator, monthly turn cap, and "active player" read as *paying* player (CEO to confirm, decision 3). **Hit** with a quality or premium narrator at £9.99 to £14.99 | Mixed (model prices strong; turn counts and token sizes are our assumptions) |
| 4 | UK online-safety duties cost more than a small team can carry | Hit if it costs more than we can carry | Today, a single-player chatbot with no sharing and no sexual content is outside the Online Safety Act. The government plans duties for all chatbots, with extra rules for under-18s; no regulations had been laid as of 4 Dec 2026. For an adults-only Narra, the likely 2027 cost is a risk assessment, terms, a reporting tool and a named person | **Not hit today. Likely not hit in 2027 if adults only** (decision 2). Moves towards a hit if under-18s are admitted | Mixed. Not legal advice |

**How the proof of concept settles them.** The Architect's pre-registered outcomes link straight to the criteria:
- A **Kill signal** is a hit on criterion 1.
- **"Passes only on a quality-tier narrator"** is a hit on criterion 3.
- **"Coherent, but not visibly better than rivals"** is Rework, with criterion 1 leaning hit.

The CEO keeps the right to overrule any hit (0037).

---

## Who the rivals are (one line each)

- **AI Dungeon / Voyage (Latitude):** the oldest AI text-adventure app, since 2019. You type what you do and the AI narrates. Free, with paid tiers from £9.99 to £49.99 a month that buy more memory. Voyage is its newer game-world version.
- **Character.AI:** the biggest AI chat app, mostly for talking to characters rather than playing a story. Free with ads; £9.99 a month for c.ai+. It went bankrupt in October 2026. A buyer won the platform on 1 Dec, and Disney licensed its IP.
- **NovelAI:** an AI *co-writing* tool for fiction. The writer steers and keeps the story's facts straight by hand. $10 to $25 a month.
- **Friends & Fables:** an AI "dungeon master" for Dungeons & Dragons-style games, playable with friends. Free for 25 turns a day; $19.95 to $39.95 a month. In Aug 2026 it moved effort to a new product (Craft) and scaled back.
- **Hidden Door:** hand-built story worlds where the AI narrates, and it says every turn is checked against the world's facts. Small (24 players online when checked). No price shown.
- **StoryZone and Endless Library:** small apps that start a story from your interests or favourite genres. They are the nearest thing to Narra's opening, but neither offers a pitch and hooks.
- **Do-it-yourself:** players use a general chatbot or SillyTavern (free software, you pay for your own AI). This is how the CEO ran his own trials, and both stopped at a size limit. **CEO direction (to confirm).**

## Adopt / adapt / avoid

I checked the Chief of Staff's starting points against the sources. Two changed: the free daily allowance (moved to Avoid) and the strength of "players resent paying for memory" (weaker than stated).

**Adopt**
- **A story record the player can see.** Friends & Fables shows players a "Working Context" notepad: what the AI is currently working from (its patch notes). *Editable* is our addition, not something F&F is shown doing. The editing idea comes from NovelAI's lorebook and AI Dungeon's story cards, where players fix facts by hand. It builds trust and lets a player correct a slip. Evidence: F&F patch notes (primary). F&F's help page on this was captured by a summarising tool and needs a browser check before it is quoted.
- **Check each turn against the facts before the player sees it.** Hidden Door says every turn is "checked against canon before anyone sees them". The Architect's design already has this (a check on turns that change a hard fact). Adopt the idea, but see Avoid: an independent reviewer found Hidden Door's world still "unstable and ungrounded".

**Adapt**
- **Charge for how much you play, not for memory.** AI Dungeon sells bigger memory by tier and extra context with credits. One player complained of "paying for context while you already pay a subscription". That is a single quote from a secondary review, so "players resent it" is weak evidence. Even so, the point stands on our own logic: memory is Narra's whole reason to exist, so every plan should get the full memory, and plans should differ by turns per month. This fits the cost picture, because turns are what drive AI cost.
- **Start the story the way Character.AI Stories does, but from taste.** Character.AI Stories (pick 2 to 3 characters and a genre, then a generated premise) is the closest format to Narra's opening. Narra's twist is to start from stories the player already loves, then offer a pitch and three hooks. Treat it as a good first impression, not a moat: it is a prompt and a screen, and anyone can copy it.
- **A free taste, as a one-off.** Friends & Fables gives 25 free turns a day. At our costs that is unaffordable (see Avoid). Adapt it to a **one-off trial** of about 100 turns, which costs about 24p in AI on the budget narrator.

**Avoid**
- **A big free tier with few payers, open to under-18s.** About 1% of Character.AI users paid (our estimate). It banned under-18s from open chat, faced lawsuits and filed for bankruptcy. The sources don't show that the free tier *caused* the bankruptcy, so read this as "these came together", not "this caused it".
- **A free daily allowance like Friends & Fables'.** (The Chief of Staff listed this under Adopt; I've moved it.) A player using the full 25 turns a day costs about £1.80 a month in AI on the budget narrator, every month, and pays nothing. Even if free players used only a fifth of it, with 2.1% of downloads paying, the free play behind each paying player would cost about **£17 a month**, against about £6.55 a month that the payer brings in after costs.
- **Claiming coherence we can't prove.** Hidden Door promises canon checks, yet an independent reviewer watched a car turn into a dusty road. No rival publishes a coherence score. Narra should make claims only on measured results: the proof of concept's scores and the blind read.
- **Being caught out by memory costs.** Friends & Fables' own patch notes expected its memory upgrade (Franz 2.0) to raise its AI costs by 33% to 100%. Our sources show a forecast, not that it was surprised; I've worded it that way. Our design costs about 2.4 times the plain narrator per turn (Architect, checked by the Tech Lead). The proof of concept must measure the real cost, and the turn caps exist for this reason.

---

## The case

### Who pays, and why

- **Who:** adults who like stories and want to *play* one that follows their choices and keeps its facts straight over weeks. They are mostly people already paying for, or frustrated by, AI Dungeon, Character.AI, NovelAI or Friends & Fables, or who have built their own setup.
- **Why they would pay:** today's apps forget, contradict themselves and stall. Rivals already *charge for memory*, which shows players value it. Narra's promise is "the story remembers", shown by a published coherence score and a visible story record.
- **How many (UK, estimate, Opportunity Analyst):** about 4.1M adults have interacted with AI characters. About 1% pay for this kind of product, which is roughly 41,000 people. A 1% to 5% share of them is **400 to 2,000 subscribers**. Selling worldwide in English widens this considerably, but we haven't sized it.
- **Who it is not for:** under-18s, if the CEO chooses adults only (decision 2). Nor companion-chat users, whose complaints are about price and safety rather than memory.

### Pricing hypotheses (the CEO sets prices; these are options to test, not a recommendation of a price)

I priced these on value: the market's entry price for "an AI story that remembers" is £9.99 (AI Dungeon's entry tier and c.ai+), and players pay £14.99 or more for more memory or play. Cost decides only the turn cap, not the price.

| Hypothesis | What the player gets | Why | Weak point |
| --- | --- | --- | --- |
| **H1. £9.99 a month, capped** | Full memory; about **900 turns a month** (about 30 a day) through an app store, or about **1,000 on the web**; top-up packs for more | Matches the market anchor. The cap sits well above a typical month (600 turns) | Heavy players hit the cap. Top-up pricing is untested |
| **H2. £14.99 a month, lean memory design** | About **1,900 turns** (app store) to **2,200** (web), which covers heavy play almost uncapped | Fits the market's second tier (AI Dungeon £14.99). The most profit per player | The lean design is less tested. It may lose some coherence, and the proof of concept tests the full design first |
| **H3. Two-step ladder (recommended to test): £9.99 capped plus £14.99 higher cap** | The same full memory in both; they differ only in turns | Follows the "charge for play, not memory" lesson. Heavy players move up rather than leave | Two plans to explain |
| *Not viable: a "quality narrator" main plan* | A Sonnet-class narrator at £9.99 to £14.99 | n/a | Caps of only about 60 to 290 turns a month, below a typical month. At most a small add-on ("premium scenes" credits) |
| *Annual plan, for example £99.99* | As H1 | Annual subscribers churn less | It works out at £8.33 a month, so the cap tightens to about 870 turns a month on the web |

**Web or app store.** Selling on the web keeps about 15% more per subscriber. Stripe takes about 35p on £9.99 (1.5% + 20p); Apple and Google take 15%, about £1.25. App stores are where players look for apps. **Hypothesis:** web first for the early product (cheaper, no store review), and app stores once the product is proven. This is a pricing and positioning call for the CEO, and it isn't needed at gate 2.

**Free play.** A one-off trial of about 100 turns. The cheapest version asks for card details up front (a "card-first" trial). No free daily allowance.

### What it costs to build and run

- **Build:** agent time on the existing Claude plan. No cash, except AI usage for the proof of concept (below) and for later stages.
- **Run, per player:** the AI cost per turn below. Payment cost: Stripe 1.5% + 20p, or the app store's 15%.
- **Fixed running costs** (hosting, database) come at gate 3. At this size they are small next to the AI cost. **Assumption,** to be quoted at gate 3.
- **One-off costs before taking any money** (release checklist): trading company, solicitor review of terms, ICO fee, accountant for VAT. **Not costed here.** A CEO spend decision before stage 5.

---

## Numbers

All figures are estimates until the proof of concept measures real ones. **Exchange rate:** $1.30 to £1 (Wise, 4 Dec 2026, as used in opportunity.md). **AI set-up A** is the budget narrator (gpt-5-mini) with small-model helpers. The full memory design costs **$0.0031 a turn** and the lean design **$0.0022 a turn** (Architect, checked by the Tech Lead). **Play levels** (our assumption): light 240 turns a month, typical 600, heavy 2,000.

### Unit economics: profit per paying player per month, before fixed costs and acquisition

| Plan | Money we keep (after VAT and the payment or store cut) | AI: light | AI: typical | AI: heavy (capped where needed) | **Left after AI: light / typical / heavy** |
| --- | --- | --- | --- | --- | --- |
| £9.99 web, full design, cap ~1,050 | £8.33 − £0.35 Stripe = **£7.98** | £0.57 | £1.43 | £2.50 (at cap) | **£7.41 / £6.55 / £5.48** |
| £9.99 app store, full design, cap ~890 | £8.33 × 85% = **£7.08** | £0.57 | £1.43 | £2.12 (at cap) | **£6.51 / £5.65 / £4.96** |
| £14.99 web, lean design, no cap needed at 2,000 | £12.49 − £0.42 = **£12.07** | £0.41 | £1.02 | £3.38 | **£11.66 / £11.05 / £8.69** |
| £14.99 app store, lean design, cap ~1,880 | £12.49 × 85% = **£10.62** | £0.41 | £1.02 | £3.18 (at cap) | **£10.21 / £9.60 / £7.44** |

Sources: VAT 20% and store VAT handling (GOV.UK); Apple Small Business Program 15%; Google Play 10% + 5% billing fee (opportunity.md facts); Stripe 1.5% + 20p for standard UK cards ([Stripe UK pricing](https://stripe.com/gb/pricing); [Stripe support](https://support.stripe.com/questions/pricing-updates-for-businesses-in-the-united-kingdom)). Stripe Billing and Stripe Tax fees are **not included**; my assumption is they would take roughly 10p more.

**Reading:** on a budget narrator, a typical paying player leaves about **£5.65 to £6.55 a month at £9.99** (68% to 79% of the ex-VAT price) and **£9.60 to £11.05 at £14.99**. On a quality narrator (set-up B), a typical player costs about £11 a month in AI (B full: $14.40), which is more than a £9.99 subscription brings in. That one fact decides the narrator.

### Sales view

| Question | Answer | Basis |
| --- | --- | --- |
| **Who signs** | The player: one adult, paying by card on the web or through an app store account. No buying committee, no contract | Consumer subscription |
| **Sales cycle** | Minutes for a card-first trial. Up to the trial length (hypothesis: 7 days) on a free trial. 89% of app trials start on the day of download | [Adapty 2026](https://adapty.io/state-of-in-app-subscriptions/) (secondary, via search) |
| **How we reach them** | Self-serve and word of mouth: the communities where frustrated players already talk (AI Dungeon and Character.AI forums and Discords), app store search, short clips of "it remembered something from 80 turns ago", and a published coherence score (no rival publishes one). SaaSFactory has no Sales or Marketing department until after the pilot, so this is product-led | Constitution section 9; feasibility note 3.2 |
| **Download to paying** | Median 2.0% across apps (2.4% for AI apps). **10.7% when the app asks for payment up front**, against 2.1% for free-to-try (within 35 days) | [RevenueCat 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/); [PPC Land on RevenueCat](https://ppc.land/ai-apps-earn-41-more-per-user-but-churn-30-faster-revenuecat-finds/) |
| **How long payers stay** | AI apps: **6.1%** of monthly subscribers are still paying after 12 months (non-AI apps 9.5%). My working: that implies about **4 paid months** in year 1 (range 3 to 6). Median first-year revenue per AI-app payer is $30 (about £23) | RevenueCat via PPC Land; the 4-month figure is my working, assuming steady monthly churn |

**Acquisition cost and payback** (at £9.99; each payer leaves £5.65 to £6.55 a month after AI and fees):

| Route | Cost to win one paying player | Payback | Verdict |
| --- | --- | --- | --- |
| **Word of mouth, card-first trial** (cash cost is only the trial's AI) | At most £2.23: 100 trial turns ($0.31) ÷ 10.7% | **Under 1 month** | Works |
| **Word of mouth, free one-off trial** | £3 to £11. The low end assumes the average download plays 30 of the 100 trial turns; the high end assumes all 100 | **Under 1 to 2 months** | Works |
| **Word of mouth, 25 free turns a day** | About £17 *every month* per payer (see Avoid) | **Never** | Fails |
| **Paid ads, free-to-try** (UK iPhone cost per install about $2 to $5) | **£64 to £192** | **10 to 34 months**, against about 4 paid months | **Does not pay back** |
| **Paid ads, card-first** | **£14 to £36** | **2 to 6 months** | Borderline. Pays back only if payers stay longer than the AI-app median |

Cost-per-install figures come from game-app benchmarks (AppsFlyer Q3 2026 UK iOS, $1.14 to $4.71 for casual genres; other 2026 estimates of about $2 to $5). These are secondary sources that I saw only through search, not AI story apps, so they are **weak**. [AppsFlyer](https://www.appsflyer.com/?p=549948); [Segwise](https://segwise.ai/blog/cpi-ipm-roas-benchmarks-optimizing-ad-spend.md).

**Value of one payer in year 1:** about 4 months × £5.65 to £6.55, which is **about £20 to £39** of profit after AI and fees (my working; RevenueCat's $30 first-year revenue per AI-app payer is the same order). If we wanted ads to pay back within 3 months, the most we could pay to win a payer is about **£17 to £20**.

**Size of the prize, UK only, at £9.99 on the web:**
- 400 to 2,000 subscribers leave about **£2,600 to £13,100 a month** (£31,000 to £157,000 a year) before fixed costs.
- Reaching 400 payers takes about 3,700 (card-first) to 19,000 (free-to-try) downloads. Reaching 2,000 takes about 19,000 to 95,000.
- Holding the number steady means replacing churn of roughly 20% a month: about 80 to 400 new payers every month.

### Proof of concept: staged spend (decision 0041)

Source: Architect, sections 4.2 and 5.4. **These staged figures are awaiting the Tech Lead's line check** (log 14:27). The pass marks are unchanged from the accepted note.

| Stage | AI spend | Exit test before the next money | If it fails |
| --- | --- | --- | --- |
| 0. Build the test harness, write scripts A, B and C | £0 | Harness runs 100 turns on canned text, survives a reload; Tech Lead signs off the scripts | Fix; no money at risk |
| 1. Smoke test (20 turns, all three systems) | about £5 | Story record correct every turn; the judge catches at least 9 of 10 planted contradictions | Up to 3 tries within £5, then stop and report |
| 2. Rehearsal on script A | about £15 to £20 | Candidate meets every pass mark on two confirmation runs | Stop early if hopeless after 5 tuning rounds. CEO chooses: one more tranche (about £20), the quality-tier diagnosis (about £10 to £15) or stop |
| 3. Scored test on hidden script B, rival comparison, blind read | about £20 to £30 | The pre-registered outcomes: Pass, Rework or Kill signal | No fixing. Rework needs the spare script C and a fresh CEO decision |
| **Planned total** | **about £45 to £55** | | **Ceiling £100**, which includes the diagnosis and one extra stage 2 tranche |

**First tranche: £25** (stages 1 and 2), with a short note to the CEO after stage 1. Alternative: £5 for stage 1 alone, which adds a day or two and one more approval. Time: about 2 weeks elapsed, with a hard stop at 10 working days. Before stage 1 can start:
- a decision record choosing the AI provider;
- a Security report on any package the harness installs;
- keys held only in session environment variables;
- a spending limit on the provider account set to the tranche.

---

## Biggest risk

**A budget narrator can't keep the story straight, or can, but not visibly better than the rivals.** This is criteria 1 and 3 in one question. A quality narrator might well manage it, but costs 5 to 15 times our limit at £9.99 to £14.99. **A proof of concept is required** (Tech Lead: "Required, not skippable"), and the staged test above is designed to answer exactly this. Planned spend is about £45 to £55.

**Second risk (commercial; the proof of concept won't test it):** a small UK paying market, AI-app churn (only about 6% of monthly subscribers left after a year), and paid ads that don't pay back on free-to-try. Narra has to grow through communities and word of mouth, probably beyond the UK. A demand test, such as a waitlist page, could check this before an MVP, but it would collect personal data (a CEO decision). I suggest it for gate 3, not now.

## What would change our mind

- **To kill:** the proof of concept returns Kill signal, or passes only on a quality-tier narrator. Also if the CEO decides to admit under-18s (criterion 4 moves towards a hit), or counts free players against criterion 3 *and* wants a free tier.
- **To pause after a pass:** if measured turns per player are well above our assumptions (for example, typical 1,500 rather than 600), the caps would bite on ordinary players and the £9.99 plan stops working.
- **Towards a stronger go:** a pass with a clear blind-read win over a rival; a measured cost per turn below $0.0031; evidence of English-speaking demand outside the UK; a rival's collapse freeing up players (Character.AI's sale closes about 31 Dec).
- **Weakening the go:** Character.AI's new owner, or AI Dungeon, ships memory that players clearly rate. That would close the window.

---

## Decisions for the CEO at gate 2 (three)

The gate itself (go, kill or rework) is separate. These three come with it.

| # | Decision | Options | Recommendation | Default if no answer in 7 days | Cost of waiting |
| --- | --- | --- | --- | --- | --- |
| 1 | **First proof-of-concept tranche** | (a) £25 for stages 1 and 2, with a note after stage 1; (b) £5 for stage 1 only; (c) nothing | **(a) £25**, within a £100 ceiling; stage 3 (about £20 to £30) released only after stage 2 passes | **No money is spent** (spend never goes ahead by default). Stage 0 (£0) starts after a gate 2 go | None for about the first week, because stage 0 comes first. After that the test stalls |
| 2 | **Adults only?** | (a) Adults only (18+) at launch; (b) open to 13 to 17 year olds | **(a) Adults only.** Keeps criterion 4 at "not hit" and avoids age checks, a hard block on sexual content and required breaks for children. "Readable by a 14 year old" can stay as a *writing style* | (a) Adults only (easy to undo before anything is built) | The memory test doesn't depend on it, but the gate 3 spec and the safety plan do |
| 3 | **"Per active player" in criterion 3 means per *paying* player?** | (a) Yes: the 30% test is per paying player, and free play is counted as the cost of winning customers, limited to a one-off trial; (b) No: free players count too | **(a) Yes.** This is not a change to the 30% threshold; it only says whose cost is measured. Under (b), any free play at all fails the test, so Narra would have to charge from the first turn | (a) Yes | Without an answer, criterion 3 can't be scored |

Not needed at gate 2: the price itself, web or app store, and the AI provider. The provider is a decision record before stage 1, and its spend is covered by decision 1.

---

## Number checks between the inputs

Checked opportunity.md against the Architect's note and the Tech Lead's review. I recomputed the 30% limits, caps, monthly costs and market size; they hold. Differences:

1. **Proof-of-concept spend: three versions.**
   - opportunity.md ("What we don't know", item 1): "a £150 cap".
   - Tech Lead review 9.3: about £80 to £150, cap £150, stop-and-report at £100.
   - Architect's staged revision (4.2, 5.4; log 14:27): planned £45 to £55, ceiling £100, first tranche £25.

   I used the staged figures because they are the newest and follow 0041. They are **not yet line-checked by the Tech Lead**, and opportunity.md is out of date on this point.
2. **The stages don't quite add up to the stated total.** £5 + £15 to £20 + £20 to £30 = **£40 to £55**, but the note says "about £45 to £55". Its own working (about £3 to £5, £14 to £17 and £18) comes to about £35 to £40 before slack. Small; worth one line in the line check.
3. **Exchange rate.** opportunity.md uses $1.30 to £1 (today's rate). The Architect uses £0.75 to the dollar ($1.333), including in the proof-of-concept working. So the 30% limit is $3.25 against $3.33, and the caps are about 1,050 and 1,480 turns against "about 1,000 and 1,500". opportunity.md flags this itself. Effect about 3%, no verdict changes. The proof-of-concept £ figures are about 3% low at today's rate.
4. **Rounding in the monthly AI costs.** opportunity.md multiplies rounded per-turn costs; the Architect uses unrounded ones.
   - A full typical: $1.86 against $1.85.
   - A lean heavy: $4.40 against $4.42.
   - B full: $5.76 / $14.40 against $5.80 / $14.50.
   - B lean: $4.08 / $10.20 / $34.00 against $4.03 / $10.10 / $33.60.

   All under 2%; no verdict changes. I used opportunity.md's figures.
5. **The proof of concept's cost pass mark (£2.50 per typical month) is the web limit.** Through an app store the limit is £2.12. A typical month on set-up A (about £1.43) passes both, so it's not a conflict, but the pass mark assumes web sales.
6. **Old reference points.** The Architect's 5.3 still shows the session 1 limit "$3.90 at $12.99". opportunity.md replaces it with £9.99 and £14.99 cases. The cumulative cost crossover is turn 215 (Architect) against about 220 (Tech Lead). Trivial.

---

## Sources (added by this case; everything else is cited in the input files)

- [Stripe UK pricing](https://stripe.com/gb/pricing) and [Stripe: UK pricing update](https://support.stripe.com/questions/pricing-updates-for-businesses-in-the-united-kingdom): 1.5% + 20p for standard UK cards (seen via search)
- [RevenueCat, State of Subscription Apps 2026](https://www.revenuecat.com/state-of-subscription-apps-2026/) (opened; only the first part of the page read): download to paid 2.0% median; 10.7% asking for payment up front against 2.1% free-to-try, within 35 days
- [PPC Land on RevenueCat 2026](https://ppc.land/ai-apps-earn-41-more-per-user-but-churn-30-faster-revenuecat-finds/) (opened; secondary): AI apps 6.1% 12-month retention on monthly plans; $30.16 first-year revenue per payer; 2.4% download to paid
- [Adapty, State of In-App Subscriptions 2026](https://adapty.io/state-of-in-app-subscriptions/) (via search): 89.4% of trials start on day 0
- [AppsFlyer gaming benchmarks Q3 2026](https://www.appsflyer.com/?p=549948) and [Segwise CPI benchmarks](https://segwise.ai/blog/cpi-ipm-roas-benchmarks-optimizing-ad-spend.md) (via search; weak for this product type)
- Rival facts for the Adopt / adapt / avoid section: opportunity.md (competitors table) and `work/P-002/research/2026-12-04-opportunity-research.md` sections 3.1 and 3.5; feasibility note section 3.2
