# Opportunity: Narra StoryTree (P-002)

- **Owner:** Opportunity Analyst
- **Date:** 2026-12-04 (stage 2, session 2 of 2; due 2026-12-18)
- **Route:** New venture
- **Evidence strength (overall):** **mixed** (definitions in `departments/product-engineering/pipeline.md`: strong = 3+ independent primary sources agree; mixed = sources conflict or only secondary; weak = fewer than 2 sources or our own inference)
- **Kill criteria:** the four approved at gate 1 (decision 0037), unchanged. The CEO keeps the right to overrule any hit at gate 2.
- **Working notes behind this file:** `work/P-002/research/2026-12-04-opportunity-research.md` (session 1). Cost design figures: Architect, `work/P-002/research/2026-12-04-memory-coherence-feasibility.md` section 5.3 (revised after the Tech Lead check, `work/P-002/reviews/2026-12-04-tech-lead-check-feasibility.md`).

> **CEO material.** Anything from the CEO's own Narra prototypes and trial transcripts is labelled **CEO direction (to confirm)**. Under his instruction of 2026-12-04 it shows what he wants and where memory held or broke. It is not a spec, and none of his choices (model, stack, onboarding steps) is a requirement. No key-like string from his files appears here.

---

## Kill criteria: verdicts

| # | Criterion (0037) | Verdict | Evidence strength | In one line |
| --- | --- | --- | --- | --- |
| 1 | No clear reason to choose Narra over the 5 biggest rivals | **Unclear, leaning hit** | Mixed | No rival found doing "stories you love, then pitch and hooks", but that is easy to copy. Better long-story memory is a real opening, because it is the top complaint in story games, but it is unproven until the proof of concept. |
| 2 | Paid rivals charge under £5 a month, with no sign players would pay more | **Not hit** | Strong | UK prices: AI Dungeon £9.99 to £49.99, Character.AI+ £9.99. Sub-£5 tiers exist (Character.AI Lite £1.99/£4.99), but higher tiers sell alongside them. |
| 3 | AI cost per active player above 30% of a realistic monthly price | **Not hit, on tighter conditions.** Hit on quality or premium narrators at £9.99 | Mixed | With good memory, a budget narrator fits for light and typical players, but heavy play needs a cap of about 900 to 1,500 turns a month or a dearer tier. Quality and premium narrators go over at every level of play. **Turn-based caps superseded:** see the per-novel note at the top of "Kill criterion 3" below. |
| 4 | UK online-safety duties cost more than a small team can carry | **Not hit today; likely not hit in 2027 if adults-only, no sharing, no sexual content** | Mixed | Government plans (July 2026): illegal-content duties for all chatbots, no sexual content for under-18s, and required breaks for under-18s. No regulations found laid as of today. Cost rises sharply if Narra serves under-18s. |

> **Criteria 1 and 2 were re-judged against reading-product rivals in Revision 2 (end of this file). Those verdicts replace the rows above for 1 and 2.** Criterion 1 is now **unclear, leaning hit (weak)**, judged directly against PLOT. Criterion 2 is **not hit (strong)**. Criteria 3 and 4 are unchanged here; the Architect is re-checking cost shape.

**What would flip them.** Criterion 1 becomes "not hit" only if the proof of concept passes, including the blind "can a person see the difference" read against a rival. Criterion 3 becomes "hit" if the proof of concept shows that only a quality-class narrator holds the story together.

---

## Who has the problem, and how many

**The problem, reader-framed (current).** Adults who love a kind of book, such as airport thrillers, want a novel that is *theirs*: in their taste, about a character they shaped, going where they steer it, without writing a word (the CEO's brief). Today they choose between:
- a book that is the same for everyone (paperbacks, Kindle+);
- pre-written branches (Choices, Choice of Games);
- other people's stories (Wattpad);
- a general chatbot that loses the thread over a long story (the CEO's trials, **CEO direction, to confirm**);
- small new AI apps such as PLOT, which promise the same thing but end whenever the reader stops, not as a book.

**Evidence strength: weak.**
- What is evidenced: adults pay for steerable fiction (Choices: 24k UK ratings, VIP £14.49 a month; Choice of Games: 150+ titles), and thrillers sell strongly (NielsenIQ: crime and thriller had its second-highest UK value on record in 2025).
- What isn't: that readers *want* an AI-written novel they steer. That rests on the CEO's description and our inference. The AI reading apps are too small to have reviews, and no survey or search data was found. Sources: Revision 2 below.

> **SUPERSEDED (game-era framing, kept for the record):** Adults who enjoy stories want to *play* one: a story that follows their choices, keeps its facts straight over weeks, and moves the plot along. Today's AI story apps forget, contradict themselves and stall (see Demand signals). The CEO hit the same wall in his own trials. **CEO direction (to confirm).**

**How many (UK, estimate, bottom-up).** Labelled as an estimate. Only the inputs are sourced.

> **Does not carry over to readers (Revision 2):** this estimate, including the 400 to 2,000 subscribers, is built on AI character and role-play users and payers. It is not a reading-market estimate. No reader-based estimate has been made yet.

| Step | Figure | Basis |
| --- | --- | --- |
| UK population, 30 June 2026 | 69.6M | ONS provisional estimate (fact) |
| Adults | **~54M** | **Our assumption** (~78% of the population). The ONS provisional release has no age split |
| Used an AI chatbot in the last 6 months | 64% → ~34.6M | Ofcom, 24 Nov 2026 (fact) |
| Of those, have interacted with AI-generated characters | 12% → **~4.1M** | Ofcom, 24 Nov 2026 (fact). This is broader than story play; it includes companion chat |
| Who pay for an AI character or story product | ~1% → **~41,000** | **Estimate** from Character.AI's revenue ÷ price ÷ users (session 1, section 3.2) |
| Narra share of UK payers, if it wins 1% to 5% | **~400 to 2,000 subscribers** → about **£3,300 to £16,700 a month** before AI and store costs (at £8.33 ex VAT) | **Estimate.** Not a forecast; it shows the order of size |

**Interpretation.** In the UK this is a niche paying market on top of a big free audience. Selling worldwide in English widens it a lot. Character.AI alone had ~20M monthly users (Oct 2024). It is a passion-project-sized business unless Narra travels beyond the UK. Who exactly wants *guided stories* rather than companion chat is still unmeasured.

## How they solve it today, and what it costs them

> **SUPERSEDED (game-era).** The bullets below describe RPG and role-play players. For how *readers* meet this need today, and what it costs them, see the six categories and prices in Revision 2: books at about £9, Kindle+ £9.49 a month, Audible £5.99 to £8.99, Choices VIP £14.49, Wattpad £4.99 to £9.99, PLOT about $6.49 per 270 pages, and free chatbots. Kept for the record.

- **Paying for a rival:** UK app store prices are £9.99 to £49.99 a month (AI Dungeon), £9.99 (Character.AI+), or $10 to $25 on the web (NovelAI). Friends & Fables charges $19.95 to $39.95.
- **Managing memory by hand:** players use lorebooks, author's notes, pinned memories and story cards (NovelAI, AI Dungeon, Character.AI), or they buy extra context with credits (AI Dungeon sells 375 credits for £4.99 and 800 for £9.99 on the UK App Store).
- **Do-it-yourself:** general chatbots or SillyTavern with their own model key. The CEO's trials used this route, and both runs stopped mid-story at a size limit. **CEO direction (to confirm).**
- **Cost to them:** money, plus the effort of keeping the story straight themselves, plus stories that break down and get abandoned.

## Competitors

> **SUPERSEDED (2026-12-04) by "Revision 2: reading-product rivals" at the end of this file.** The CEO rejected this rival set as RPG and role-play ("thats not what this is"); Narra is a reading experience (see `brief.md`). Kept for the record.

| Name | Price | Strengths | Gaps | Source |
| --- | --- | --- | --- | --- |
| **AI Dungeon / Voyage** (Latitude) | Free; UK App Store £9.99, £14.99, £29.99, £49.99 a month; credit packs £4.99 and £9.99. US web $14.99 to $99.99 | Oldest brand. Memory bank sized by tier, a summary every 15 actions. Voyage "World Engine" for rules and persistence (Apr 2026). UK iOS rating 4.3 (2.3k ratings) | Latitude itself calls context length "a real, unavoidable constraint". Memory and coherence complaints in reviews. Charges extra for context | [UK App Store](https://apps.apple.com/gb/app/ai-dungeon/id1491268416); [Voyage help](https://help.voyage.io/faq/the-memory-system); [TechCrunch](https://techcrunch.com/2026/04/21/voyage-is-an-ai-rpg-platform-for-creating-custom-gaming-worlds-with-ai-generated-npc-interactions) |
| **Character.AI** | Free with ads; UK: c.ai+ £9.99 a month (£99.99 a year); "Lite" £1.99 and £4.99; "Charms" packs £0.99 to £49.99 | Huge reach. "Stories" mode: pick 2 to 3 characters and a genre, then write or auto-generate a premise. UK iOS 4.1 (68k ratings), rated 18+ | Filed Chapter 11 on 2026-10-12. **Platform won at auction on 1 Dec 2026 by Smirks and Pangs Acquisition LLC** (about $24.7M cash; company says over $32M including other consideration). Disney takes an IP licence for $20M and hired 66 of 86 staff. Sale hearing 7 to 8 Dec, closing about 31 Dec; 42 states object to selling chat histories. Trustpilot 1.2 | [Character.AI blog, 2 Dec 2026](https://blog.character.ai/character-ai-announces-successful-completion-of-section-363-sales-auction/); [PPC Land](https://ppc.land/smirks-and-pangs-wins-character-ai-auction-for-app-and-chats-at-24-7m/) (secondary, cites court filings); [UK App Store](https://apps.apple.com/gb/app/character-ai-chat-talk-text/id1671705818); [Engadget](https://www.engadget.com/ai/characterai-launches-guided-stories-format-after-banning-teens-from-its-chatbots-133000131.html) |
| **NovelAI** (Anlatan) | Free trial; $10, $15, $25 a month | Writing-tool control (lorebook, memory). Top tier remembers "up to 28,672 tokens". Self-funded | Co-writing, not guided play; the player manages continuity. **No user count from a source I could open** | [NovelAI docs](https://docs.novelai.net/en/subscription) |
| **Friends & Fables** | Free (25 turns a day); $19.95, $29.95, $39.95 | D&D-style, multiplayer. "Plot & Plan" memory, working-context notepad | Its own notes say feedback is "primarily around memory + planning". **Aug 2026: launched a successor, Craft (open beta), and narrowed F&F's scope.** Features like a mobile app are "unlikely", and annual subscribers can get prorated refunds. Two self-funded founders (2024). No user count published | [F&F pricing](https://fables.gg/pricing); [Craft changelog, Aug 2026](https://help.fables.gg/changelog/craft-open-beta-and-credit-transfer); [F&F blog, 2024](https://fables.gg/blog/a-new-chapter) |
| **Hidden Door** | Not shown | Authored worlds; each turn "checked against canon"; content ratings per world | An independent review found state "unstable and ungrounded". Small (home page showed "24 players online") | [Hidden Door](https://www.hiddendoor.co/); [Ian Bicking](https://ianbicking.org/blog/2025/08/hidden-door-design-review-llm-driven-game) |
| *Smaller apps checked for the onboarding idea* | StoryZone $9.99 and $22.99; Endless Library $4.99 a month | StoryZone: "Start with a scene that matches your interests", plus a step-by-step "Story Assistant". Endless Library: "Input your interests, favorite genres, or ideas" and the AI writes a story | Small (192 and 5 ratings). Neither asks for favourite stories and then offers a pitch plus hooks | [StoryZone](https://apps.apple.com/us/app/storyzone-cyoa-ai-rpg-story/id6737759861); [Endless Library](https://apps.apple.com/us/app/endless-library/id6757995235) |

**Does any rival already do "start from stories you love, then pitch and hooks"?** Not that I found. The nearest are Character.AI Stories (characters, a genre, then an auto-generated premise), StoryZone (a scene matched to interests, plus a guided assistant) and Endless Library (interests or favourite genres turned into a non-interactive story). Evidence: **weak**. It rests on app listings and press, I did not test the apps, and absence in listings doesn't prove absence. Even if the onboarding is new, it is a prompt and a screen, and any rival could copy it in weeks. It helps Narra make a first impression, but it doesn't protect the business.

## Demand signals

> **Does not carry over to readers (Revision 2):** these counts come from RPG and role-play products, not reading products. Treat them as indirect evidence only.

**Complaint themes in reviews (session 2 count).** Reddit, Google Play and AI Dungeon's Steam reviews would not load (blocked, script-loaded, or behind a content gate). I used other routes instead. These are small, non-random samples: the first page shown, sorted by "top rated".

| Source | Sample | Memory, repetition or coherence | Top other themes |
| --- | --- | --- | --- |
| AI Roguelite (AI text RPG), Steam, negative reviews | 10 | **5 of 10 (most common)** | Gameplay design 3, setup 1, writing 1 |
| AI Roguelite, Steam, positive reviews (criticisms mentioned) | 10 | **6 of 10** | Hardware or setup 6, price 3 |
| AI Dungeon, US App Store reviews shown | 4 | **3 of 4** | Bugs 2, filter 1 |
| Character.AI, Trustpilot (1.2 from 752) | 24 | 3 of 24 | **Price, paywall or ads 12**, safety or age checks 5, filter 2 |
| NovelAI, Trustpilot | 2 | 0 | Account 1, images 1 |

**Reading (interpretation).** In *story and RPG* products, coherence and memory is the most common complaint in this sample: 14 of 24 reviews across the first three rows. In *companion chat* (Character.AI), money and safety dominate and memory is minor. Narra is a story product, so the signal supports the CEO's view that memory and coherence are the biggest threat and the biggest opening. **Strength: mixed to weak** (about 50 reviews, one of the three game sources is a different product type, and the samples aren't random).

**Other signals (from session 1, still current):** rivals charge for memory (AI Dungeon tiers and context credits; NovelAI's top tier; c.ai+ "Enhanced memory"). Friends & Fables says its feedback is "primarily around memory + planning". A 2026 benchmark (NCP-Bench) found the best model kept its story commitments in 42% of runs after 20 turns, **under adversarial play by a player agent** (Tech Lead qualifier).

**Market movement.** Character.AI is not disappearing: its platform continues under a new owner (closing about 31 Dec 2026). Friends & Fables is moving effort to a successor product. The market is turbulent, but session 1's "Character.AI winds down" opening is smaller than it looked.

## Facts

| Fact | Source (opened) |
| --- | --- |
| UK population 69.6M on 30 June 2026 (provisional); no age split | [ONS](https://ons.gov.uk/peoplepopulationandcommunity/populationandmigration/populationestimates/bulletins/provisionalpopulationestimatefortheuk/latest) |
| 64% of UK adults used an AI chatbot in the last 6 months; 12% of adult chatbot users have interacted with AI-generated characters; 35% of chatbot-using 13 to 17 year olds have role-played with one (24 Nov 2026) | [Ofcom](https://www.ofcom.org.uk/online-safety/protecting-children/eight-in-10-uk-children-now-using-ai-chatbots-vs.-two-thirds-of-adults) |
| Government (July 2026): stop under-18s from using chatbots that "primarily offer sexualised content"; other chatbots "will not be able to offer children features that enable sexually explicit or sexual role-playing content"; "Chatbots will have to introduce regular breaks for children under-18"; all chatbots to act on illegal content ("will act swiftly to ensure that this loophole is closed"); scope "set out in regulations in due course" | [GOV.UK response, CP 1643](https://www.gov.uk/government/consultations/growing-up-in-the-online-world-a-national-consultation/outcome/growing-up-in-the-online-world-government-response-july-2026) |
| Ofcom (Nov 2026) repeats that "some chatbots currently fall outside of the regime" and lists the planned measures without dates | [Ofcom](https://www.ofcom.org.uk/online-safety/protecting-children/eight-in-10-uk-children-now-using-ai-chatbots-vs.-two-thirds-of-adults) |
| UK standard VAT rate is 20%. On app store sales, the platform accounts for the VAT | [GOV.UK VAT rates](https://www.gov.uk/vat-rates); [GOV.UK digital services VAT](https://www.gov.uk/guidance/the-vat-rules-if-you-supply-digital-services-to-private-consumers) |
| Apple Small Business Program: 15% commission (proceeds up to $1M a year) | [Apple Developer](https://developer.apple.com/app-store/small-business-program/) |
| Google Play, UK, from 30 June 2026: auto-renewing subscriptions 10% plus a 5% billing fee | [Google Play Console Help](https://support.google.com/googleplay/android-developer/answer/112622?hl=en-GB) |
| GBP to USD mid-market about 1.298 (Wise page, 14:19 UTC; page undated, read 2026-12-04) | [Wise](https://wise.com/gb/currency-converter/gbp-to-usd-rate) |
| UK App Store prices: AI Dungeon £9.99, £14.99, £29.99, £49.99; Character.AI+ £9.99; Character.AI Lite £1.99 and £4.99 | [AI Dungeon UK](https://apps.apple.com/gb/app/ai-dungeon/id1491268416); [Character.AI UK](https://apps.apple.com/gb/app/character-ai-chat-talk-text/id1671705818) |
| Character.AI platform auction won by Smirks and Pangs Acquisition LLC on 1 Dec; platform "will continue to operate under new ownership"; hearing 7 to 8 Dec; closing about 31 Dec 2026 | [Character.AI blog](https://blog.character.ai/character-ai-announces-successful-completion-of-section-363-sales-auction/) |
| Friends & Fables: Craft open beta (Aug 2026); F&F to continue with narrower scope; prorated refunds offered to annual subscribers | [F&F changelog](https://help.fables.gg/changelog/craft-open-beta-and-credit-transfer) |
| Model prices per million tokens (gpt-5-mini $0.25/$2.00; gpt-5-nano $0.05/$0.40; Sonnet 5 $2/$10; Haiku 5.5 $0.10/$0.50; Opus 5.5 $4/$20; cached input about 10%) | Session 1 notes, section 3.3 (provider pages opened 2026-12-04) |
| Memory design costs per turn: full design about 2.4x (budget) and 2.5x (quality) the plain narrator; lean design about 1.7 to 1.8x; a cached whole transcript is cheaper for roughly the first 100 to 200 turns | Architect note, section 5.3 (checked by the Tech Lead) |

## Kill criterion 3: the cost picture, restated

> **SUPERSEDED: the turn-based tables and caps below are kept for the record only.** The Architect's revision for the CEO's brief costs Narra per finished novel: about **£0.48 per novel on a budget narrator** and **£3.39 on a quality narrator**. On the budget narrator, the 30% limit at £9.99 is met for up to about **5 novels a month** per reader. The current figures are in the Architect's note (`work/P-002/research/2026-12-04-memory-coherence-feasibility.md`, "Revision for the CEO's brief").

**Basis.** These figures supersede session 1, which assumed a plain narrator with no memory system. The memory designs are the Architect's, and the Tech Lead's 2.4 to 2.5x correction is applied. I added a premium tier on the same method. Play levels are our assumptions: light 240 turns a month, typical 600, heavy 2,000. All figures are estimates until the proof of concept measures real ones.

**The 30% limit, in four price cases** (exchange rate $1.30 to £1, today's Wise rate rounded):

| Price | Ex VAT | 30% limit, web sale | 30% limit, app store (15% cut) |
| --- | --- | --- | --- |
| £9.99 a month | £8.33 | £2.50 = **$3.25** | £2.12 = **$2.76** |
| £14.99 a month | £12.49 | £3.75 = **$4.87** | £3.19 = **$4.14** |

(Session 1 and the Architect used £2.50 = $3.33 at £0.75 to the dollar. Today's rate makes it $3.25. The difference is small, but every cap below is about 3% lower than the Architect's. The app store cut wasn't in either earlier figure. It tightens the limit by a further 15%.)

**Cost per turn** (USD; Claude figures include the 1.3x token-count factor):

| Tier | Plain narrator (session 1) | Lean memory design | Full memory design |
| --- | --- | --- | --- |
| A. Budget: gpt-5-mini narrator, gpt-5-nano helpers | $0.0013 | $0.0022 | $0.0031 |
| B. Quality: Sonnet 5 narrator, Haiku 5.5 helpers | $0.0095 | $0.017 | $0.024 |
| C. Premium: Opus 5.5 narrator, Haiku 5.5 helpers | $0.018 | ~$0.032 (my working) | ~$0.046 (my working) |

(Working for C, full design, using the Architect's token sizes: narrator 6,000 × $4 + 3,000 × $0.20 + 325 × $20 = $0.0311 per turn, plus 10% rewrites = $0.0342; helpers on Haiku $0.0011; total $0.0353 × 1.3 = $0.046. Lean: 4,000 × $4 + 3,000 × $0.20 + 300 × $20 = $0.0226, plus 5% rewrites = $0.0237; helpers $0.0007; total × 1.3 = $0.032.)

**Monthly AI cost per paying active player, and the test at £9.99 (web $3.25 / app $2.76):**

| Tier and design | Light (240) | Typical (600) | Heavy (2,000) | Verdict at £9.99 |
| --- | --- | --- | --- | --- |
| A, lean | $0.53 | $1.32 | $4.40 | Light and typical under; **heavy over** |
| A, full | $0.74 | $1.86 | $6.20 | Light and typical under; **heavy over** |
| B, lean | $4.08 | $10.20 | $34.00 | **Over at every level** |
| B, full | $5.76 | $14.40 | $48.00 | **Over at every level** |
| C, lean | $7.63 | $19.08 | $63.60 | **Over at every level** |
| C, full | $11.02 | $27.54 | $91.80 | **Over at every level** |

**Caps or tiers that keep heavy players under 30%** (monthly turn cap = limit ÷ cost per turn):

| Option | Web sale | App store |
| --- | --- | --- |
| £9.99, budget narrator, full design | cap **~1,050 turns** a month (~35 a day) | cap **~890** |
| £9.99, budget narrator, lean design | cap **~1,480** | cap **~1,250** |
| £14.99, budget narrator, full design | cap **~1,570** | cap **~1,340** |
| £14.99, budget narrator, lean design | cap **~2,200** (heavy 2,000 fits) | cap **~1,880** |
| Price for *uncapped* heavy play (2,000 turns), budget full design | about **£19** inc VAT | about **£22.50** |
| £29.99 "quality narrator" tier, Sonnet 5 | cap ~405 turns (full) or ~575 (lean); **below a typical month** | ~345 or ~490 |
| Any £9.99 to £14.99 plan on the quality or premium narrator | caps of ~70 to ~290 turns; not a usable product | ~60 to ~245 |

**Agreement with the Architect.** My figures agree with its per-turn costs, its ratios, and its finding that heavy budget play needs a cap of about 1,000 to 1,500 turns. Where they differ: (1) at today's exchange rate the caps are about 3% lower (1,050 and 1,480 rather than about 1,000 to 1,075 and 1,500); (2) selling through app stores lowers them by a further 15% (to about 890 and 1,250), which the Architect's figures don't include; (3) I add the premium tier, which is far over at every level. I don't dispute its finding that a cached whole transcript is cheaper for the first 100 to 200 turns. But my plain narrator ($0.0013) is cheaper than both, and it has the memory problems this product is meant to fix.

**Interpretation.**
- The criterion is **not hit only on these conditions**: a budget-class narrator, small-model helpers (the contradiction check only on hard-fact turns), and a monthly turn cap. Two shapes look workable: **£9.99 with ~900 to 1,000 turns** (about 30 a day, well above a typical month), with top-up credits as AI Dungeon sells; or a **£14.99 tier with a lean design** that covers heavy play almost uncapped. Pricing is the CEO's decision. These are options for the gate 2 pack, not recommendations of a price.
- A quality narrator only works as a small add-on (credits for "premium scenes"), not as the main plan.
- **Free players are pure cost and are outside this test.** One reading of "per active player" counts free players too, which would make any free daily allowance fail. I've read it as *per paying active player* and treat free play as an acquisition cost. Suggest a one-off trial (100 turns on A full ≈ $0.31) rather than Friends & Fables-style daily free turns. **The CEO may want to confirm this reading. It is not a change to the criterion.**
- **The deciding unknown is quality, not price.** If the proof of concept shows a budget narrator can't hold the story even with a good record, criterion 3 is hit, because the only coherent options are 5 to 15 times over the limit.

## Interpretation (other criteria)

> **SUPERSEDED (game-era):** the criterion 1 paragraph below was judged against RPG and role-play rivals. The current verdict is in Revision 2, "Kill criterion 1, re-judged", judged directly against PLOT: unclear, leaning hit (weak). The criterion 2 paragraph below is likewise replaced by Revision 2. Criterion 4 still stands.

**Criterion 1 (reason to choose Narra).** The direction the CEO set out has three parts: taste-led onboarding, a pitch with three hooks, and recap-plus-canon memory with cinematic prose. **CEO direction (to confirm).** The onboarding looks new in form but isn't defensible. The memory part speaks to the most common complaint in story products, and rivals charge for memory, so it is a real reason to switch, *if players can see it*. Today that is a hypothesis. Verdict: **unclear, leaning hit**, with the proof of concept as the deciding test. Its pass rules, as accepted by the Tech Lead: a held-out script; no worse than a cached whole transcript at 100 turns; and it must beat at least one rival's transcript and win the blind read (log, 14:21 to 14:22).

**Criterion 2 (price floor).** Not hit, strong. The UK has established £9.99 to £14.99 entry tiers from two of the biggest rivals, plus several US price pages (session 1). Sub-£5 tiers exist (c.ai Lite) but sit alongside higher ones. Caveat: only about 1% of players pay (estimate).

**Criterion 4 (online safety).** As in session 1, Narra as designed (single player, no sharing, no web search, no sexual content) is outside the Act today. New since session 1: the July 2026 government response. It confirms illegal-content duties for all chatbots are coming. It bans sexual role-play for under-18s and requires breaks for under-18s, and it leaves the scope "to regulations in due course". I found no regulations made or laid as of 4 Dec 2026; a report to Parliament is reported to be due by 31 Dec 2026 (Commons Library briefing, blocked to my fetch, so **unverified**). For an **adults-only** Narra, the likely 2027 cost is a risk assessment, terms, a reporting tool and a named person. That fits a small team. If Narra **admits under-18s** (the CEO's "a 14 year old" readability note points that way; **CEO direction, to confirm**), it takes on age checks, a hard block on sexual content, and required breaks, and the Character.AI precedent of lawsuits applies. That would push this criterion towards a hit. It is a gate 2 choice for the CEO. Not legal advice; Security and a qualified adviser should check before the MVP.

## What we don't know yet

1. **Whether a budget narrator can keep a whole novel-length story coherent**, reading like the same thriller from the first chapter to the last, with a good story record. This decides criteria 1 and 3. It is for the proof of concept, with AI spend for the CEO to approve at gate 2 (now expected at about £36 to £42, with a £100 ceiling and a £25 first tranche, per the Architect's "Revision for the CEO's brief").
2. **Whether readers notice the difference** (the blind read against a rival, ideally PLOT, in the proof of concept).
3. **Real reading pace and story size:** how many scenes make a novel that feels like 300 pages, and how many novels a reader finishes a month. These are our assumptions until the proof of concept measures them (per-novel cost: Architect's note).
4. **How many adults want to steer a novel** rather than simply read one. No survey, search data or reviews found; there is no reader-based market estimate yet.
5. *(Game-era; not relevant to reading rivals, kept for the record.)* **NovelAI and Friends & Fables user numbers.** None found from a source I could open. A 2021 CoreWeave case study is cited in search results (10K+ subscribers, 40K users) but both links return 404, so I haven't counted it.
6. *(Game-era; the reading rivals have no reviews either way.)* **Complaint counts at scale.** Reddit, Google Play and AI Dungeon's Steam reviews couldn't be read by fetch. A browser-based count would firm up the "memory is the top complaint" signal.
7. **Online safety:** the content of the chatbot regulations, and whether children's duties apply to chatbots. Expected in 2027.
8. *(Game-era; Character.AI is not a reading rival, kept for the record.)* **Character.AI under its new owner:** whether the court approves the sale (7 to 8 Dec) and what the new owner does with pricing and safety.
9. **Whether to sell through app stores or the web.** The store cut moves the heavy-play cap by about 15%.

## Process notes (for the improvement log)

- `work/P-002/brief.md` still doesn't exist; the kill criteria were taken from decision 0037.
- The role file's template path (`templates/opportunity.md`) is wrong; the real path is `departments/product-engineering/templates/opportunity.md`.
- Several key sources can't be read by a plain fetch: Reddit, Google Play reviews, AI Dungeon Steam reviews (content gate), Friends & Fables help, the Commons Library and Hansard (403). Research roles need a sanctioned browser route, or should record these as "not reachable" instead of guessing.
- The Tech Lead's suggestion stands: a single shared cost-per-turn table owned by the Analyst. The table in "Kill criterion 3" above can be that table.

---

## Revision 2: reading-product rivals (2026-12-04)

**Why this revision.** The CEO describes Narra StoryTree as "a reading experience where you direct the story but never write it". It grows into something that has "to feel like reading a 300 page novel", "like a proper airport thriller, in your taste, about your character" (`brief.md`, CEO's words, 2026-12-04). He rejected the RPG and role-play rival set, and the earlier competitor table is superseded. This revision covers only the rival set, kill criterion 1 and kill criterion 2. The cost section above is untouched (the Architect is re-checking cost shape).

**The reader's need, as I've framed it (interpretation):** *"I want a gripping novel in exactly my taste, with me steering where it goes, without having to write a word."* A reader with that need today uses one of six kinds of product. I chose these categories myself; none was given in the brief.

### The rival set

| Category | Rival | What it is (one plain line) | Price (UK unless stated) | Scale | Adopt / adapt / avoid | Source (opened) |
| --- | --- | --- | --- | --- | --- | --- |
| **1. The book itself** | Airport thrillers (e.g. Freida McFadden, Richard Osman) | An ordinary printed or e-book thriller, written by an author, the same for every reader | Average paperback list price £10.38 (2022, up from £9.54 in 2019); average price paid for a printed book £8.66 (2022) | Freida McFadden was the UK's top-selling fiction author in 2025. Crime, thriller and adventure had its second-highest UK sales value on record. Fiction sales value was up 5% | **Adopt** the bar: chapter pacing, cliffhangers, a proper ending. This is what Narra must "feel like". **Avoid** pricing above a paperback for one story | [Publishers Weekly, 2023](https://publishersweekly.com/pw/by-topic/international/london-book-fair/article/92012-london-book-fair-2023-recommended-retail-prices-are-rising-but-books-have-never-been-cheaper.html); [NielsenIQ, 2025 review](https://nielseniq.com/global/en/insights/commentary/2026/bestsellers-and-trends-uk-and-ireland-2025/) |
| **2. Reading subscriptions** | Kindle+ (formerly Kindle Unlimited, renamed 22 Oct 2026) | Amazon's e-book subscription: all you can read from its catalogue (up to 20 titles held at a time) | **£9.49 a month** | "Millions of eBooks", plus thousands of audiobooks | **Adapt** the monthly habit, but note the anchor: £9.49 buys all you can read from a catalogue of millions. **Avoid** looking like "a worse library" | [About Amazon UK, updated 22 Oct 2026](https://www.aboutamazon.co.uk/news/entertainment/kindle-unlimited-subscription-faqs) |
| | Audible | Amazon's audiobook subscription | Standard £5.99; Premium £8.99 a month (1 credit, roll over up to 6) | Not stated on page | **Adopt later**: listening is how many people "read" thrillers; narration is a natural add-on. **Adapt** credits (one "book" credit a month) | [Audible UK](https://www.audible.co.uk/ep/memberbenefits) |
| **3. Authored choice stories** | Choices: Stories You Play (Pixelberry) | A phone app of illustrated stories read chapter by chapter, where the reader makes choices; premium choices cost "diamonds" | Free; VIP £14.49 a month; diamonds £1.99 to £99.99; keys £1.99 and £9.99 | UK App Store 4.4 from 24k ratings; 16+ | **Adopt** the chapter-end choice and the "read a chapter a day" rhythm. **Avoid** pay-per-choice gems: they make the reader pay at the exact moment of immersion | [UK App Store](https://apps.apple.com/gb/app/id1071310449?l=en-gb) |
| | Choice of Games | A publisher of text-only "interactive novels": hundreds of thousands of words and hundreds of choices, no pictures | Not shown on its about page | "More than 150 interactive novels" since 2010; "more than a dozen games a year". A reader sees "around 20%" of the words in one play-through | **Adopt** the proof that text-only, novel-length choice fiction sells to adults. **Adapt** its craft (stats tracked behind the prose). Its limit is Narra's opening: every branch is pre-written, so it can't be "in your taste, about your character" | [Choice of Games, about](https://www.choiceofgames.com/about-us/) |
| **4. Serial fiction apps** | Wattpad | A free app of serialised stories by amateur and professional writers, read chapter by chapter | Premium £4.99 a month; Premium+ £9.99; coins £2.99 to £7.99 to unlock paid chapters | UK App Store 4.6 from 85k ratings | **Adopt** the serial habit and coin-per-chapter as a pricing model to test. **Avoid** the writing community side (Narra's reader never writes) | [UK App Store](https://apps.apple.com/gb/app/wattpad-read-write-stories/id306310789) |
| **5. AI-written stories for readers (direct rivals)** | **PLOT** (MirrorLab, Korea) | The closest rival found. An AI writes a story page by page; at each page the reader picks A or B, or types a line; the reader can end it at "turn 3 or turn 300" and the AI writes the ending | **Sold by pages, no subscription:** 33 pages $1.29; 130 for $3.89; 270 for $6.49; 600 for $12.99 (US store) | Tiny: 1 rating on the US App Store. Very active: about 25 releases between mid-July and 24 Nov 2026. Web, iOS, Android, 40 languages, 18 genres including Thriller | **Adapt** pricing by pages: a "novel" becomes a thing you can price like a book. **Avoid** its open-ended "stop whenever" shape: Narra's promise is a book-shaped arc with a real climax. Its tagline, "Never lose the plot", shows memory is the claim rivals lead on here too | [plotai.app](https://plotai.app/); [US App Store](https://apps.apple.com/us/app/plot-ai-interactive-fiction/id6760941484) |
| | StoryLoom | A web app: pick 1 of 9 genres, add a detail, and an AI writes an original story that stops "at each critical moment" for the reader to decide | Subscription plus single "spools" (amounts on a separate page, not opened); trying an opening is free | No figures; apps "coming soon" | **Adopt** the free first chapters (it counts a story only after chapter 2). **Avoid** genre-menu starts: Narra's start from the books and films you love is richer | [storyloomai.app](https://storyloomai.app/) |
| | Immersive Novels | An app where the reader picks an option at the end of each chapter and the AI writes the next chapter | $5.99 a month; first 4 chapters free | Too few ratings to show | **Adopt** free first chapters. Same shape as Narra's scene-by-scene loop, so it is a sign the simple version is easy to build | [US App Store](https://apps.apple.com/us/app/-/id6753905068) |
| **6. Do it yourself** | General chatbots (ChatGPT, Gemini, Claude and others) | Ask a general AI assistant to write you a story and steer it turn by turn. This is how the CEO ran his own trials | Free, or around £20 a month for paid plans (not re-checked today) | 64% of UK adults used an AI chatbot in the last 6 months (Ofcom, Nov 2026) | **Avoid** the failure the CEO hit: story falls apart, runs out of room, and the reader has to manage it. **CEO direction (to confirm).** This is the "good enough and free" rival every reader already has | [Ofcom, 24 Nov 2026](https://www.ofcom.org.uk/online-safety/protecting-children/eight-in-10-uk-children-now-using-ai-chatbots-vs.-two-thirds-of-adults) |

*Also seen, not researched (no page opened):* LoreBrain, Interbooks (Google Play page would not load), My AI Novel (human-outlined stories with reader votes at chapters 7 and 14; the about page returned 404). Character.AI Stories and Endless Library (old table) also sit at the edge of category 5.

**What Narra does that none of these was found to do** (from listings and pages; I didn't try the apps, so this is **weak** evidence):

| Narra feature (CEO's description) | Nearest found |
| --- | --- |
| Starts from the *books and films you love*, builds a world, then a protagonist (name, how people see them, what haunts them) and a jacket blurb | StoryLoom and PLOT start from a genre or one line; Endless Library from "interests, favorite genres" |
| Three options plus "say your own" at each scene end | PLOT: two options plus your own line; Immersive Novels and StoryLoom: options at chapter ends |
| **Preview where a branch leads before committing; lock it as canon ("trunk")** | Not found anywhere |
| **Look back down the tree, never forward** | Not found (authored choice apps show no tree; Choice of Games hides 80% of its words) |
| Grows into a finished, novel-length thriller-shaped book | PLOT ends "whenever you call it" (up to "turn 300"); nobody found promises a book-shaped arc |

### Kill criterion 1, re-judged: no clear reason to choose Narra over the 5 biggest rivals

**The 5 biggest in the new set** (by reach): Kindle+ (and books generally), Audible, Wattpad, Choices, and general chatbots used do-it-yourself. PLOT is the closest direct rival but is tiny.

**Verdict (restated after the Auditor check, change 1): Unclear, leaning hit. Evidence strength: weak.** This replaces the earlier "no longer leaning hit". That earlier verdict rested on comparing Narra with big reading products that aren't real substitutes. Judged against the closest rival, the evidence leans towards a hit.

**Against PLOT, the closest rival.** PLOT already sells Narra's core promise, in almost the same words. Its home page (plotai.app, opened 2026-12-04) says:
- "You're not the author — you're the reader." (The CEO's brief: "You're not the author and you're not the reader.")
- "The AI novel you don't write — you read."
- "Never lose the plot."
- "this personal daydream engine writes exactly the story you wanted to read."
- "Pick, or write what happens next." (A/B choices or your own line; Narra offers three choices plus your own.)

It is live on web, iOS and Android in 40 languages, with a Thriller genre. It sells by the page (270 pages for $6.49) and released about 25 versions between mid-July and 24 Nov 2026.

**Narra's only differences found:**
1. **Preview a branch before locking it as canon.** Not mentioned on PLOT's site.
2. **A look-back tree** (see everything behind you, nothing ahead). Not mentioned.
3. **A story shaped like a whole thriller novel.** PLOT ends "whenever you call it", at "turn 3 or turn 300".
4. Smaller: a start from the books and films you love, rather than "your one line".

All four come from PLOT's site and listing, not from using it. "Not mentioned" doesn't mean absent. All four are features a fast-moving rival could add.

**Why "leaning hit", on the evidence:**
- A live rival already occupies the reader-not-writer position.
- Narra's differences aren't shown to matter to readers: no reviews, surveys or search data were found for this category.
- PLOT ships fast enough to copy them.

**Why not "hit":**
- PLOT is tiny (1 rating on the US App Store), so nobody has yet shown they can win this position.
- The book-shaped arc is a real difference of promise, not just a feature, *if* Narra can deliver a whole book that reads like a thriller. That is unproven.

**The big reading products (Kindle+, Audible, Wattpad, Choices, general chatbots)** serve the same evening and the same money, but not the same need. They don't settle this criterion either way.

**What would flip it to "not hit":**
- The proof of concept produces a whole story that reads like a thriller, and wins a blind read against a PLOT transcript (from its free pages; £0; QA to check PLOT's terms first).
- A hands-on look at PLOT confirms it has no preview, no tree and no book-shaped arc.

### Kill criterion 2, re-checked: does reading-world pricing change it?

**Verdict: still not hit. Evidence strength: strong** (several primary UK price pages agree). **But the price anchor moves down and changes shape.**

| Reading price point (UK) | Amount | Source |
| --- | --- | --- |
| Kindle+ (all you can read from its catalogue) | £9.49 a month | About Amazon UK |
| Audible | £5.99 or £8.99 a month | Audible UK |
| Wattpad | Premium £4.99; Premium+ £9.99 a month | UK App Store |
| Choices VIP | £14.49 a month | UK App Store |
| A paperback | £8.66 paid on average for a printed book, £10.38 average paperback list price (2022) | Publishers Weekly |
| PLOT (AI, by the page) | 270 pages $6.49; 600 pages $12.99 (US) | US App Store |

- **As worded, the criterion is not hit.** Sub-£5 plans exist (Wattpad Premium £4.99), but readers also pay £9.49 to £14.49 a month in this world (Kindle+, Wattpad Premium+, Choices VIP).
- **What changes (interpretation):** readers will compare Narra with *a book* (about £9 once) or *all you can read from a catalogue* (Kindle+, £9.49 a month), not with a game. So:
  - **£9.99 a month is about the ceiling** that feels natural. The £14.99 tier floated in the cost section is harder to justify in a reading frame, except as a "heavy reader" plan.
  - **Pricing per book is a real alternative.** PLOT already sells by the page, and 270 pages for $6.49 (about £5) is roughly a novel's length. A "your novel for about £5 to £9" offer would match how readers already think about books.
  - **Free first chapters are normal** (StoryLoom, Immersive Novels, Choices), so a free trial is expected.
- **Flag for the Architect's cost re-check (not changed here):** if a "book" is the unit, cost per *finished novel* matters more than cost per month. As a rough guide only, 300 pages is around 75,000 to 90,000 words, so the number of scenes per book depends on scene length. Pricing is the CEO's decision; these are options for the gate 2 pack.

### Process note

- The original brief named RPG and role-play rivals, and the rework cost a research pass. Suggest the stage 2 brief template asks the CEO for "what is this like, and what is it *not* like" before rival research starts.
