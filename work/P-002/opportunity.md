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
| 3 | AI cost per active player above 30% of a realistic monthly price | **Not hit, on tighter conditions.** Hit on quality or premium narrators at £9.99 | Mixed | With good memory, a budget narrator fits for light and typical players, but heavy play needs a cap of about 900 to 1,500 turns a month or a dearer tier. Quality and premium narrators go over at every level of play. |
| 4 | UK online-safety duties cost more than a small team can carry | **Not hit today; likely not hit in 2027 if adults-only, no sharing, no sexual content** | Mixed | Government plans (July 2026): illegal-content duties for all chatbots, no sexual content for under-18s, and required breaks for under-18s. No regulations found laid as of today. Cost rises sharply if Narra serves under-18s. |

**What would flip them.** Criterion 1 becomes "not hit" only if the proof of concept passes, including the blind "can a person see the difference" read against a rival. Criterion 3 becomes "hit" if the proof of concept shows that only a quality-class narrator holds the story together.

---

## Who has the problem, and how many

**The problem.** Adults who enjoy stories want to *play* one: a story that follows their choices, keeps its facts straight over weeks, and moves the plot along. Today's AI story apps forget, contradict themselves and stall (see Demand signals). The CEO hit the same wall in his own trials. **CEO direction (to confirm).**

**How many (UK, estimate, bottom-up).** Labelled as an estimate. Only the inputs are sourced.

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

- **Paying for a rival:** UK app store prices are £9.99 to £49.99 a month (AI Dungeon), £9.99 (Character.AI+), or $10 to $25 on the web (NovelAI). Friends & Fables charges $19.95 to $39.95.
- **Managing memory by hand:** players use lorebooks, author's notes, pinned memories and story cards (NovelAI, AI Dungeon, Character.AI), or they buy extra context with credits (AI Dungeon sells 375 credits for £4.99 and 800 for £9.99 on the UK App Store).
- **Do-it-yourself:** general chatbots or SillyTavern with their own model key. The CEO's trials used this route, and both runs stopped mid-story at a size limit. **CEO direction (to confirm).**
- **Cost to them:** money, plus the effort of keeping the story straight themselves, plus stories that break down and get abandoned.

## Competitors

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

**Criterion 1 (reason to choose Narra).** The direction the CEO set out has three parts: taste-led onboarding, a pitch with three hooks, and recap-plus-canon memory with cinematic prose. **CEO direction (to confirm).** The onboarding looks new in form but isn't defensible. The memory part speaks to the most common complaint in story products, and rivals charge for memory, so it is a real reason to switch, *if players can see it*. Today that is a hypothesis. Verdict: **unclear, leaning hit**, with the proof of concept as the deciding test. Its pass rules, as accepted by the Tech Lead: a held-out script; no worse than a cached whole transcript at 100 turns; and it must beat at least one rival's transcript and win the blind read (log, 14:21 to 14:22).

**Criterion 2 (price floor).** Not hit, strong. The UK has established £9.99 to £14.99 entry tiers from two of the biggest rivals, plus several US price pages (session 1). Sub-£5 tiers exist (c.ai Lite) but sit alongside higher ones. Caveat: only about 1% of players pay (estimate).

**Criterion 4 (online safety).** As in session 1, Narra as designed (single player, no sharing, no web search, no sexual content) is outside the Act today. New since session 1: the July 2026 government response. It confirms illegal-content duties for all chatbots are coming. It bans sexual role-play for under-18s and requires breaks for under-18s, and it leaves the scope "to regulations in due course". I found no regulations made or laid as of 4 Dec 2026; a report to Parliament is reported to be due by 31 Dec 2026 (Commons Library briefing, blocked to my fetch, so **unverified**). For an **adults-only** Narra, the likely 2027 cost is a risk assessment, terms, a reporting tool and a named person. That fits a small team. If Narra **admits under-18s** (the CEO's "a 14 year old" readability note points that way; **CEO direction, to confirm**), it takes on age checks, a hard block on sexual content, and required breaks, and the Character.AI precedent of lawsuits applies. That would push this criterion towards a hit. It is a gate 2 choice for the CEO. Not legal advice; Security and a qualified adviser should check before the MVP.

## What we don't know yet

1. **Whether a budget narrator can stay coherent** with a good story record over 100+ turns. This decides criteria 1 and 3. It is for the proof of concept, with AI spend for the CEO to approve at gate 2 (Architect and Tech Lead suggest a £150 cap).
2. **Whether players notice the difference** (the blind read against a rival in the proof of concept).
3. **Real turn counts and token sizes.** Light, typical and heavy are our assumptions. Character.AI's two hours a day and Voyage's ~3,000 choices per beta player suggest heavy players are common in this genre.
4. **How many adults want guided stories** rather than companion chat. The Ofcom 12% covers both. No UK split found.
5. **NovelAI and Friends & Fables user numbers.** None found from a source I could open. A 2021 CoreWeave case study is cited in search results (10K+ subscribers, 40K users) but both links return 404, so I haven't counted it.
6. **Complaint counts at scale.** Reddit, Google Play and AI Dungeon's Steam reviews couldn't be read by fetch. A browser-based count would firm up the "memory is the top complaint" signal.
7. **Online safety:** the content of the chatbot regulations, and whether children's duties apply to chatbots. Expected in 2027.
8. **Character.AI under its new owner:** whether the court approves the sale (7 to 8 Dec) and what the new owner does with pricing and safety.
9. **Whether to sell through app stores or the web.** The store cut moves the heavy-play cap by about 15%.

## Process notes (for the improvement log)

- `work/P-002/brief.md` still doesn't exist; the kill criteria were taken from decision 0037.
- The role file's template path (`templates/opportunity.md`) is wrong; the real path is `departments/product-engineering/templates/opportunity.md`.
- Several key sources can't be read by a plain fetch: Reddit, Google Play reviews, AI Dungeon Steam reviews (content gate), Friends & Fables help, the Commons Library and Hansard (403). Research roles need a sanctioned browser route, or should record these as "not reachable" instead of guessing.
- The Tech Lead's suggestion stands: a single shared cost-per-turn table owned by the Analyst. The table in "Kill criterion 3" above can be that table.
