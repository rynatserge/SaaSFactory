# Opportunity research, session 1 of 2: Narra StoryTree (P-002)

- **Owner:** Opportunity Analyst
- **Date:** 2026-12-04 (session 1; session 2 due by 2026-12-18)
- **Route:** New venture
- **Kill criteria tested:** the four approved at gate 1 (decision 0037), unchanged
- **Overall evidence strength so far:** mixed (definitions in `departments/product-engineering/pipeline.md`)
- **Status:** working notes. Session 2 turns this into `work/P-002/opportunity.md` from the template.

> **How to read this.** Facts and interpretation are kept in separate sections. Anything taken from the CEO's own Narra files is labelled **CEO direction (to confirm)**. Under the CEO's instruction of 2026-12-04, those files are half-baked and show direction only. They are evidence of what he wants and what he likes, and of where memory and coherence held or broke. They are not a spec. None of his choices (the AI model, the stack, the onboarding steps) is treated as a requirement.

---

## 1. Summary for the Chief of Staff

| Kill criterion (0037) | Verdict | Evidence strength |
| --- | --- | --- |
| 1. No clear reason to choose Narra over the 5 biggest rivals | **Unclear, leaning hit** | Mixed |
| 2. Paid rivals charge under £5 a month with no sign players would pay more | **Not hit** | Strong |
| 3. AI cost per active player above 30% of a realistic monthly price | **Not hit, on conditions** (smaller models plus usage limits). Hit if we use a top-end narrator with unlimited play. | Mixed |
| 4. UK online-safety duties cost more than a small team can carry | **Not hit today; unclear for 2027.** The law is moving. | Mixed |

**Top three findings**

1. **Players of every rival still complain about forgetting, and rivals charge for memory.** AI Dungeon sells memory size by tier and extra context on top. NovelAI and c.ai+ advertise memory. Yet AI Dungeon's low-star reviews, Friends & Fables' own patch notes and reviews of Hidden Door all report memory or coherence problems. A 2026 research benchmark found the best model kept its story commitments in only 42% of runs after 20 turns. So this is Narra's biggest risk, as the CEO says, and its only obvious opening, but only if players can see the difference. Technical feasibility is with the Architect.
2. **The biggest rival, Character.AI, filed for bankruptcy in October 2026.** It had about 20 million monthly users but reported only $23.6M revenue for 2025. TechCrunch put it down to lawsuits over child safety and the fact that "consumer-facing AI products are really hard to scale and monetize". Players will pay $10 to $50 a month, but only a small share of them do, and every turn played costs the provider money.
3. **The CEO's trials hit a hard memory wall.** Both chat-style trials ended mid-story with "Request too large … Requested 30408" (first trial) and "Requested 30193" (third trial). This happened because the whole story was sent to the AI on every turn. His later prototypes (modules 4 to 7) move to a short scene recap plus long-term "canon". From reading the code, no part of them writes the canon yet, and the narrator never sees the previous scene's prose. Whether this approach works is for the Architect's feasibility note. **CEO direction (to confirm).**

**Security flag (urgent, not research).** The 13 prototype HTML files that contain code (all except two layout-only files) still contain key strings in plain text, in a OneDrive-synced folder. 9 of them hold an OpenAI project key, and all 13 hold the Supabase project address and anonymous key. The CEO has revoked the OpenAI and Anthropic keys (0037). The Supabase anonymous key was not mentioned as revoked. If that database has no row-level security, anyone with the file can read or write it. I have not copied any key into this file. Recommend: Security confirms the Supabase key is rotated or the project is deleted, and the strings are removed from the files.

---

## 2. Step 1: the CEO's own material

### 2.1 What was read, and how fully

| File | Read in full? | Notes |
| --- | --- | --- |
| `Narra ST\1NarraPageDesign.html` | Yes, whole file | Layout only. One script line clears the input. |
| `Narra ST\2NarraSupabasepiping.html` | Markup and script in full (lines 179 to 371). Style block skipped (lines 1 to 178) | Reads stored turns from the database; input does nothing yet |
| `Narra ST\3NarraInputcapture.html` | Markup and script in full (192 to 438). Style skipped | Saves the player's input; no AI yet |
| `Narra ST\4NarraAiNarratorcall.html` | Markup and script in full (186 to 741). Style skipped | First narrator prompt; narrator also writes the recap |
| `Narra ST\5NarraOpenAICallEnhanced.html` | Markup and script in full (212 to 794). Style skipped | Same prompts; new summary panel |
| `Narra ST\6NarraRevisedDesignOpenAICall.html` | Markup and script in full (249 to 855). Style skipped | Same prompts; token counter |
| `Narra ST\7NarraRecapWriter.html` | Markup and script in full (249 to 968). Style skipped | Narrator and a separate recap writer |
| `Narra ST\Archive\NarraSTIndexPage.html` | Markup and script in full (57 to 222). Style skipped | Earliest loop: canon only when "dirty" |
| `Narra ST\Onboarding P1\NarraOnboarding.html` | Whole file | Creates a new story session |
| `Narra ST\Onboarding P1\Onboarding2.html` | Markup and script in full (78 to 200). Style skipped | Saves "stories you love"; canned reply |
| `Narra ST\Onboarding P1\Onboarding3.html` | Markup and script in full (213 to 488). Style skipped | First AI onboarding prompt |
| `Narra ST\Onboarding P1\Onboarding5.html` | Markup and script in full (171 to 435). Style skipped | Onboarding prompt returning structured updates |
| `Narra ST\Onboarding P1\1OnboardingDesign.html` | Markup in full (166 to 214); no script. Style skipped | Layout only |
| `Narra ST\Onboarding P1\2OnboardingStorySetting.html` | Markup and script in full (167 to 383). Style skipped | Stage-by-stage onboarding prompt |
| `Narra ST\Onboarding P1\3OnboardingNewTest.html` | Markup and script in full (374 to 918). Style skipped | Most complete onboarding prompt |
| `Downloads\First Narrator Trial.txt` | Yes, all 933 lines | ~45-turn wizard adventure, ends in a size error |
| `Downloads\OPENAI_ Quest Examples for Narrator Tool.txt` | Yes, all 849 lines | 7 quest outlines (6 filled in, 1 blank template) |
| `Downloads\THIRD Narrative test.md` | Yes, all 2,279 lines | ~35-turn adventure using turn-by-turn summaries, ends in a size error |

The only parts not read were the CSS style blocks at the top of each HTML file, as the brief instructed (colours, fonts, layout). Every script block, prompt and piece of flow logic was read line by line. There are 15 HTML files, not 7: seven numbered prototypes, one archive file and seven onboarding files.

### 2.2 What the prototypes show (CEO direction, to confirm)

**The play loop (modules 4 to 7, dated 2025-11-15 to 17)**

- Each turn, the page sends the AI three things: the player's input, the latest **scene recap** (location, characters present with mood and focus, situation, last action) and the **canon** ("long-term world truth and character arcs"). The narrator prompt says: "Treat CANON as long-term memory … Treat RECAP as the current scene; if recap conflicts with canon on short-term details, RECAP WINS."
- Module 7 splits the work. A narrator (GPT-4o) writes prose only, "roughly between 100 and 150 tokens (about 80–120 words)". A cheaper recap writer (GPT-4o-mini) updates the recap: "Carry forward stable details … Do not invent new locations or characters unless clearly implied".
- Style asked for: "immersive but neutral-tone, third-person cinematic prose". The on-screen layout puts the story on the left, a scene summary on the right and the player's input below.

**Gaps relevant to memory and coherence** (what the code does, as read; passed to the Architect, who owns the technical assessment):

1. **Nothing writes the canon.** The canon is read from the database but no prompt or function creates or updates it. It starts as an empty object at onboarding.
2. **Canon is sent only once per page load.** It is sent on the first turn, or again when a "dirty" flag is set, which nothing in the files sets. After that, the narrator works from the recap alone. This is meant to save tokens, but it means long-term memory is usually absent.
3. **The narrator never sees earlier prose.** Each call is stand-alone, with no previous scenes, so voice, unresolved dialogue and small details depend wholly on the short recap.
4. **The recap holds no inventory, goals, open plot threads or relationships.** These are exactly what drifted in the trials (spells, the familiar's whereabouts, quest progress).
5. **Small integrity issues.** Module 7 reads a database column called `canon`, while modules 4 to 6 read `canon_json`, so module 7 may never receive canon at all. If the recap writer fails, a null recap is saved, and the next turn starts with no scene state.
6. **Onboarding memory.** `Onboarding5` sends only the latest message to the AI, so it cannot know what was said before. `3OnboardingNewTest` fixes this by sending the saved fields each turn.

**Onboarding direction.** The player names stories they love. The agent reflects their taste and asks who the story follows. It builds a "character seed" (name, role, core driver, vibe), writes a 120 to 150 word story blurb and offers 3 numbered opening hooks. The player picks one, and then the opening scene follows. Tone: "cinematic, warm, and sharp – like a smart thriller writer talking directly to the player." (`3OnboardingNewTest.html`.)

### 2.3 Where memory and coherence held or broke in the trials (CEO direction, to confirm)

**First Narrator Trial** (fantasy, ~45 player turns, chat-style playground, whole history resent every turn)

*Held up:*
- Named details stayed consistent over ~40 turns: the boy Erris, the scroll back in the bottle and "tucked safely away in a small satchel", and the traveller's ring "on their index finger". When the player asked, the AI correctly confirmed: "the scroll was placed back into the bottle and is now tucked securely within Erris's bag."
- The game rules stayed consistent (Detect Magic lasts 10 minutes with a 30-foot range).
- A quest plan (`Echoes of the Lost Archipelago` in the quest examples file) gave the AI anchors. It brought in "the nosy gnome shopkeeper" from the plan's supporting characters.

*Broke down:*
- **A contradiction in the first scene.** The opening says the message "is unfurled, its ink eerie and damaged". The player later had to ask, "to be clear, the message is in a bottle and is yet to be read by erris?", and the AI changed its story: "its contents yet to be fully divulged".
- **Instructions forgotten.** The player objected to subheadings ("it does feel kinda jarring with the story telling immersion"). The AI agreed, then went back to bold subheadings two turns later, and the player had to repeat: "ok Dm ditch the **subheadings** pure narrative is better".
- **Story stalls.** After ~45 turns the AI said "You are still navigating the early stages of Act 1". It mostly waited for the player ("you wait, eyes open to the flicker of possibilities") and the plot did not move forward.
- **Hard stop:** "Request too large for gpt-4o … Requested 30408." The story could not continue.

**THIRD Narrative test** (fantasy, ~35 turns, CEO asks for a JSON summary of each turn)

*Held up:*
- The NPC captain's name, the manor's location ("on the hill near the north edge") and the token from the captain were all recalled correctly many turns later. On "hi i am back, can you summarise where we got to", the summary was accurate.

*Broke down:*
- **The AI made a false claim about itself.** Asked to stop adding context and "rely exclusively on the interaction JSON tracking", it replied "Understood. I will rely exclusively on the interaction JSON tracking". It cannot do that, because the playground resends everything. The session then ended at the same wall: "Requested 30193". *Lesson: memory has to be controlled by our code, not by asking the model.*
- **The summaries got thinner.** The CEO's JSON format had inventory, NPC and location fields. From summary 010 onward the AI dropped most of them. The first two summaries were also numbered in the wrong order until the CEO asked: "please order the interations correctly".
- **The character carried nothing over between stories.** The character sheet from the first trial included spells. In this test, the player noticed: "DM i just realised my character has no spells we should correct that."
- **Smaller drifts.** The owl familiar changed from "he" to "her". The owl was told to stay near the manor, then appeared at the smithy. The captain is placed at the smithy, but a guard at the manor says "She's overseeing the details" there.
- **Template text used as the story.** The quest given to the AI was the blank template. Its example text ("Shadows of the Forgotten Empire", "remote mountain village", "A powerful noble is assassinated", "Guard Captain") became the actual story.

**Quest Examples file.** It holds 7 quest outlines in a fixed structure: prologue (world, scene, inciting incident), acts 1 and 2 (3 quest seeds, 2 exploration arcs, NPCs, a minor antagonist, locations, an item, an unforeseen event), act 3 climax, and epilogue outcomes. The outlines are useful anchors, but they repeat a lot. "A dense fog descends" appears in 3 of the 6 filled-in quests, and Guard Captain, Cult Zealot, Hidden Grove and Arcane Scholar recur. That points to a sameness risk if outlines are generated without variety controls.

**CEO's taste signals (to confirm):** pure narrative prose with no headings. Dialogue in italics. A narrative "easily understood by a 14 year old". A tabletop-game feel (D&D spells, perception checks, a "DM" persona). Players can step outside the story to ask the narrator questions.

---

## 3. Step 2: desk research

### 3.1 Competitors

| Name | Price (monthly, USD) | Scale | Strengths | Gaps and complaints | Source |
| --- | --- | --- | --- | --- | --- |
| **AI Dungeon / Voyage** (Latitude) | Free; Journey $14.99; Legend $29.99; Mythic $49.99; Ultimate $99.99. One membership covers both products | Company claim: ~1.5M monthly users (undated); Android 4.0 stars from 106K reviews | Oldest brand (2019). Memory system: a summary every 15 actions plus a memory bank searched by relevance (25 to 800 memories by tier). Voyage adds a "World Engine" with "deterministic systems, challenges, progression, and persistence" | Latitude itself calls context length "a real, unavoidable constraint". A reviewer reports Latitude admits memory has been its weak spot, and that repetition and memory loss are among the most common low-star complaints. Players say the smaller models "constantly get themselves into loops" | [Voyage help: memory system](https://help.voyage.io/faq/the-memory-system); [RoboRhythms review](https://www.roborhythms.com/ai-dungeon-review/) (secondary); [RoboRhythms alternatives](https://www.roborhythms.com/ai-dungeon-alternatives/) (secondary); [TechCrunch, Voyage, 2026-04-21](https://techcrunch.com/2026/04/21/voyage-is-an-ai-rpg-platform-for-creating-custom-gaming-worlds-with-ai-generated-npc-interactions) |
| **NovelAI** (Anlatan) | Free trial (50 generations); Tablet $10; Scroll $15; Opus $25 | No reliable figure found | Writing-tool control: Lorebook entries triggered by keywords, Memory, Author's Note. Opus remembers "up to 28,672 tokens". Self-funded from subscriptions | Aimed at co-writing rather than guided play. The player has to manage continuity by hand | [NovelAI docs: subscription](https://docs.novelai.net/en/subscription) |
| **Character.AI** | Free with ads; c.ai+ $9.99 ($94.99 a year) | ~20M monthly users (Oct 2024). **Filed Chapter 11 on 2026-10-12**; Disney bid $20M for some assets | Huge reach, character chat. "Stories" (Nov 2025) offers guided interactive fiction for under-18s instead of open chat | c.ai+ "Enhanced memory" is described as "better in-conversation context retention". Under-18s banned from open-ended chat. Lawsuits. Reported $23.6M revenue for 2025 | [TechCrunch, bankruptcy, 2026-10-13](https://techcrunch.com/2026/10/13/just-5-years-in-interactive-chatbot-platform-character-ai-files-for-bankruptcy/); [Sacra](https://sacra.com/c/character-ai/) (secondary, citing sworn filing); [TechCrunch, Stories](https://techcrunch.com/2025/11/25/character-ai-will-offer-interactive-stories-to-kids-instead-of-open-ended-chat); [eesel pricing](https://www.eesel.ai/en/blog/character-ai-pricing) (secondary) |
| **Friends & Fables** ("Franz" AI game master) | Free (25 AI turns a day); Starter $19.95; Pro $29.95; Legend $39.95 | Not found | D&D-style, multiplayer. Franz 2.0 (Aug 2025) rewrites a "Plot & Plan" every turn, saves a memory every 5 messages, searches lore and shows the player a "Working Context" notepad | Its own patch notes say feedback is "primarily around memory + planning". A reviewer (a rival company) cites user reports of "memory issues for extended campaigns", and a test where "Franz started to get confused". Franz 2.0 was expected to raise their AI costs by 33 to 100% | [F&F pricing](https://fables.gg/pricing); [F&F Franz 2.0 notes](https://fables.gg/patch-notes/franz-20-working-context-lore-improved-planning-and-more); [DreamGen review](https://dreamgen.com/blog/articles/friends-and-fables-review) (competitor, treat with care) |
| **Hidden Door** | No price shown on its site | Home page showed "24 players online" | Authored worlds. "A typed, auditable model of the world's canon, characters, rules and state". Every turn "checked against canon before anyone sees them". Content ratings per world (All ages, Teen, Mature) | An independent design review (2025) found state "unstable and ungrounded": a car turns into a dusty road, and characters are labelled both friendly and rival | [Hidden Door home](https://www.hiddendoor.co/); [Ian Bicking design review](https://ianbicking.org/blog/2025/08/hidden-door-design-review-llm-driven-game) |
| *Also seen, not yet researched:* SillyTavern (free, you bring your own model), DreamGen ($7.83 to $48.30), AI Realm, Everweave, Mythmaker | | | | | [RoboRhythms alternatives](https://www.roborhythms.com/ai-dungeon-alternatives/) (secondary) |

### 3.2 Who plays, and what they pay

**Facts**

| Fact | Source (opened) |
| --- | --- |
| In AI companion apps (e.g. Character AI), 18 to 24 year olds are 65% of users, the highest share of any AI app category | [Appfigures, Jan 2025](https://appfigures.com/resources/insights/20250131/amp?f=5) |
| AI companion apps took $82M on mobile in H1 2025, projected above $120M for 2025. The top 10% of apps take 89% of revenue. Revenue per download is $1.18 | [TechCrunch, 2025-08-12](https://techcrunch.com/2025/08/12/ai-companion-apps-on-track-to-pull-in-120m-in-2025) |
| Paid tiers in this genre run from $9.99 to $99.99 a month. Entry tiers are $9.99 to $19.95 | Table above |
| Character.AI: ~20M monthly users (Oct 2024); $23.6M revenue in 2025 (sworn filing) | [TechCrunch](https://techcrunch.com/2026/10/13/just-5-years-in-interactive-chatbot-platform-character-ai-files-for-bankruptcy/); [Sacra](https://sacra.com/c/character-ai/) |
| Character.AI users averaged over two hours a day (2022) | [TechCrunch](https://techcrunch.com/2026/10/13/just-5-years-in-interactive-chatbot-platform-character-ai-files-for-bankruptcy/) |
| Voyage's average beta player made "nearly 3,000 gameplay choices" | [TechCrunch](https://techcrunch.com/2026/04/21/voyage-is-an-ai-rpg-platform-for-creating-custom-gaming-worlds-with-ai-generated-npc-interactions) |

**Estimate (labelled as such).** Character.AI's $23.6M ÷ $9.99 ÷ 12 ≈ 197,000 average paying subscribers. Against ~20M monthly users, that is **about 1% paying**. This is rough, because revenue includes other items and the user count is older. It suggests a large free audience with a small paying share.

**Not yet found:** a UK-specific player count, the share of players who want guided stories rather than open chat, and NovelAI and Friends & Fables user numbers. These are for session 2.

### 3.3 AI cost per active player per month

**Model prices used** (per million tokens, from the providers' own pages, opened 2026-12-04):

| Model | Input | Cached input | Output | Source |
| --- | --- | --- | --- | --- |
| OpenAI gpt-5-nano | $0.05 | $0.005 | $0.40 | [OpenAI pricing](https://developers.openai.com/api/docs/pricing) |
| OpenAI gpt-5-mini | $0.25 | $0.025 | $2.00 | same |
| OpenAI gpt-4o (CEO's prototype narrator) | $2.50 | $1.25 | $10.00 | same |
| Claude Haiku 5.5 (prompts up to 100k) | $0.10 | $0.01 | $0.50 | [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing) |
| Claude Sonnet 5 | $2.00 | $0.20 | $10.00 | same |
| Claude Opus 5.5 | $4.00 | $0.20 | $20.00 | same |
| Gemini 3.1 Flash-Lite | $0.25 | $0.025 | $1.50 | [Google AI pricing](https://aistudio.google.com/docs/pricing) |

**Assumptions (ours, to be tested in the proof of concept):**

- **One turn** is one player action. The narrator gets about 4,300 input tokens: instructions ~800, canon ~1,500, recap ~400, the last ~6 scenes ~1,500 and the player's input ~50. About 2,300 of these (instructions plus canon) are cached. It writes ~250 tokens (150 to 200 words).
- **Bookkeeping per turn:** the recap writer uses ~1,200 in and ~400 out. A canon update every 10 turns averages ~400 in and ~80 out per turn. This runs on a small model.
- **Safety check:** OpenAI's moderation model is free ([OpenAI](https://developers.openai.com/api/docs/models/omni-moderation-latest)).
- Claude's newer models count about 30% more tokens for the same text ([Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)), so Claude figures are multiplied by 1.3.
- **Play levels:** light is 8 sessions × 30 turns = 240 turns a month. Typical is 12 × 50 = 600. Heavy is 25 × 80 = 2,000. These are our assumptions, not data. Character.AI's two hours a day and Voyage's ~3,000 choices per beta player suggest heavy users exist.

**Cost per turn (worked, rounded):**

| Set-up | Narrator | Bookkeeping | Per turn |
| --- | --- | --- | --- |
| A. Budget: gpt-5-mini narrator, gpt-5-nano bookkeeping | 2,000 × $0.25 + 2,300 × $0.025 + 250 × $2.00, per million = $0.0011 | 1,600 × $0.05 + 480 × $0.40, per million = $0.0003 | **≈ $0.0013** |
| B. Quality: Claude Sonnet 5 narrator, Haiku 5.5 bookkeeping | (2,000 × $2 + 2,300 × $0.20 + 250 × $10) per million × 1.3 = $0.0090 | (1,600 × $0.10 + 480 × $0.50) per million × 1.3 = $0.0005 | **≈ $0.0095** |
| C. Premium: Claude Opus 5.5 narrator | (2,000 × $4 + 2,300 × $0.20 + 250 × $20) per million × 1.3 = $0.0175 | $0.0005 | **≈ $0.018** |
| D. Cautionary: CEO's trial method (whole story resent each turn, GPT-4o, ~30,000 tokens near the end) | 30,000 × $2.50 per million = $0.075 input alone | | **≈ $0.075+ late in a story** |

**Monthly AI cost per active player:**

| Set-up | Light (240 turns) | Typical (600) | Heavy (2,000) |
| --- | --- | --- | --- |
| A. Budget | $0.31 | $0.78 | $2.60 |
| B. Quality | $2.28 | $5.70 | $19.00 |
| C. Premium | $4.32 | $10.80 | $36.00 |

**Test against the kill criterion.** Take a realistic entry price of $12.99 (between NovelAI's $10 and AI Dungeon's $14.99). 30% of that is **$3.90**.
- Set-up A stays under at every play level.
- Set-up B is under for light players and over for typical and heavy players.
- Set-up C is over unless play is capped.
- In pounds (assumption: about £0.75 to the dollar, based on mid-2026 rates; not checked today), a £9.99 price including VAT is about £8.33 before VAT. 30% of that is about £2.50 (≈ $3.33). That is tighter still.

**Interpretation.** The criterion is not hit if Narra uses a mid-to-small narrator model, caches its instructions and canon, and caps or meters heavy play the way rivals do (AI Dungeon credits, Friends & Fables' daily turns). It is hit if we pick a top-end narrator and offer unlimited play. Free-tier players are pure cost and are not in these numbers. The quality gap between set-ups A and B is the open question the proof of concept must settle.

### 3.4 UK Online Safety Act: duties and cost

**Facts**

| Fact | Source (opened) |
| --- | --- |
| A chatbot is **outside** the Act only if it meets all three tests: people can only interact with the chatbot and not other users; it does not search multiple websites or databases; and it "cannot generate pornographic content" | [Ofcom explainer, 18 Dec 2025](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/ai-chatbots-and-online-regulation-what-you-need-to-know) |
| Services publishing pornographic content, including via chatbots, "must use highly effective age assurance" | same |
| AI content that users share with other users on a service counts as user-generated content, which brings the service into scope | same |
| 15-16 Feb 2026: the government said it "will move fast to shut a legal loophole and force all AI chatbot providers to abide by illegal content duties" | [GOV.UK press release](https://www.gov.uk/government/news/pm-no-platform-gets-a-free-pass-government-takes-action-to-keep-children-safe-online) |
| The Crime and Policing Act 2026 (Royal Assent 29 April 2026) gives ministers powers to extend the Act to "AI services". As of June 2026 these were powers only, and no chatbot duties were in force | [Osborne Clarke, 3 June 2026](https://www.osborneclarke.com/insights/tandem-laws-expand-uk-online-safety-regime-new-duties-criminal-liability-and-government) |
| For a small, low-risk service, Ofcom expects basic measures: clear terms, a complaints and reporting tool, quick review and removal, and a named person responsible. It says "We are not setting out to penalise small, low risk services trying to comply in good faith" | [Ofcom, helping small services](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/helping-small-services-navigate-the-online-safety-act) |
| Ofcom fees apply only to services with worldwide revenue of £250M or more | [Ofcom fees](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/online-safety-fees-and-penalties) |
| Facial age estimation: Didit lists $0.10 per check and $0.33 for a full ID check. Yoti does not publish prices | [Didit vs Yoti, Nov 2026](https://didit.me/blog/didit-vs-yoti/) (a vendor's own page) |
| OpenAI's moderation model is free | [OpenAI](https://developers.openai.com/api/docs/models/omni-moderation-latest) |

**Interpretation (not legal advice; Security and a qualified adviser should check before the MVP):**

- **As designed today** (one player, no sharing, no web search), Narra is out of scope **only if it reliably cannot produce sexual content**. A storytelling narrator that follows player prompts will be pushed towards it, so this needs a hard block that is tested, not just an instruction in the prompt.
- **Likely in 2027:** illegal-content duties for all chatbots. For a small, low-risk service that means a written risk assessment, terms, a reporting tool, a removal process and a named person. Our estimate: a few days to write, then a small ongoing effort. That fits a small team, using free moderation.
- **Things that would raise the cost:** a "share your story" feature (brings user-to-user duties now); any adult or mature mode (needs highly effective age assurance, ~$0.10 or more per check, plus a fallback); and **under-18 players**. The CEO's direction of writing for "a 14 year old" points this way, and Character.AI's experience (under-18 open chat banned, lawsuits, bankruptcy) shows the risk. An adults-only launch with no sharing keeps the duties smallest. That is a choice for the CEO at gate 2.

### 3.5 Memory and coherence from the player's side

*Scope: per the Chief of Staff's note of 2026-12-04, this section covers what players experience and how much it matters to their choice of app. How to build memory and coherence is for the Architect, in `work/P-002/research/2026-12-04-memory-coherence-feasibility.md`.*

**What players and rivals report**

| Fact | Source (opened) |
| --- | --- |
| AI Dungeon: a reviewer reports repetition and memory loss among the most common low-star Google Play complaints (after bugs, crashes and login problems). A paying player says the smaller models "constantly get themselves into loops". Latitude calls context length "a real, unavoidable constraint" | [RoboRhythms review](https://www.roborhythms.com/ai-dungeon-review/), [RoboRhythms alternatives](https://www.roborhythms.com/ai-dungeon-alternatives/) (secondary); [Voyage help](https://help.voyage.io/faq/the-memory-system) |
| AI Dungeon sells extra memory: players pay credits for more context, up to 128K, and the memory bank grows with the tier (25 to 800). One player complained of "paying for context while you already pay a subscription" | same |
| Friends & Fables: its own notes say feedback is "primarily around memory + planning". A rival's review cites user reports of "memory issues for extended campaigns" | [F&F Franz 2.0 notes](https://fables.gg/patch-notes/franz-20-working-context-lore-improved-planning-and-more); [DreamGen review](https://dreamgen.com/blog/articles/friends-and-fables-review) |
| Character.AI: c.ai+ is sold partly on "Enhanced memory". A secondary source says subscribers find the improvement "minor at best" | [eesel](https://www.eesel.ai/en/blog/character-ai-pricing) (secondary, unsourced claim) |
| Hidden Door: an independent reviewer saw a car turn into a dusty road, and objectives that "appear only as they are completed" | [Ian Bicking](https://ianbicking.org/blog/2025/08/hidden-door-design-review-llm-driven-game) |
| Research benchmark (2026): the best model kept its story commitments in only 42% of runs after 20 turns | [NCP-Bench](https://huggingface.co/papers/2608.08160) |

**How much it matters to choice (interpretation).**
- Memory is **something rivals charge for**. AI Dungeon prices its tiers partly on memory size and sells extra context. NovelAI's top tier is sold on remembering "up to 28,672 tokens". c.ai+ advertises better memory. That is a market signal that players value it enough to pay.
- It is also **a common reason for one-star reviews and quitting**, but in the sources found so far it is not the top one. Bugs, crashes, login problems and price come up as often or more often. We have no direct count yet (session 2).
- In the CEO's own trials, what broke the experience for him as a player was a mix of memory slips and a stalled plot. Both sessions ended at a hard stop. **CEO direction (to confirm).**
- **So:** good memory looks like a requirement to compete, and a possible reason to switch only if a player can see and feel the difference. Session 2 will try to count complaint themes in app store reviews.

---

## 4. Step 3: kill criteria

| # | Criterion | Verdict | Strength | Reasoning |
| --- | --- | --- | --- | --- |
| 1 | No clear reason to choose Narra over the 5 biggest rivals | **Unclear, leaning hit** | Mixed | The features in the CEO's direction (taste-based onboarding, story pitch and hooks, a recap and canon memory, cinematic prose) already exist in some form at AI Dungeon/Voyage, Friends & Fables and Hidden Door. Possible openings: (a) **demonstrably** better long-story coherence; (b) the onboarding that starts from stories you love (no rival found doing exactly this yet; session 2 to check); (c) a safe, adult-only UK product while Character.AI winds down. None is proven. It is a hit unless the proof of concept shows measurable coherence gains. |
| 2 | Paid rivals under £5 a month, with no sign players pay more | **Not hit** | Strong | Five primary price pages agree: entry tiers of $9.99 to $19.95 and top tiers of $25 to $99.99. Caveat: only about 1% of players may pay (estimate in 3.2). |
| 3 | AI cost per active player above 30% of a realistic price | **Not hit, on conditions** | Mixed | Model prices are strong (provider pages). Turn counts and token sizes are our assumptions. Within the limit with a mid-to-small model, caching and usage caps; over it with a top-end narrator and unlimited play (section 3.3). |
| 4 | UK online-safety duties cost more than a small team can carry | **Not hit today; unclear for 2027** | Mixed | Out of scope today if single-player, no sharing and no sexual content. Duties for all chatbots are expected but not in force. For a small, low-risk service they look affordable. The cost rises sharply with sharing, adult content or under-18 players. Not legal advice. |

The CEO keeps the right to overrule any hit at gate 2 (0037).

---

## 5. What we don't know yet (for session 2)

1. **Differentiation check:** has any rival built "start from stories you love, then pitch and hooks"? Look at AI Dungeon scenarios, Character.AI Stories, Voyage onboarding, Talefy and similar apps.
2. **Player complaints at source:** app store and Steam reviews for AI Dungeon and Friends & Fables, counting memory and coherence complaints against the rest. Reddit pages could not be opened this session.
3. **Who would pay for Narra specifically:** UK audience size, adults who want guided stories, and any UK pricing (VAT, app store cut).
4. **User numbers** for NovelAI and Friends & Fables, and whether Character.AI's platform is sold or wound down (sale expected to close late Nov or early Dec 2026).
5. **Online Safety Act:** any regulations made under the Crime and Policing Act 2026 after June 2026, and Ofcom's online-games guidance.
6. **Cost check:** replace our turn and token assumptions with measured numbers from a small test once the proof of concept exists. The CEO's prototype token counter is a start.
7. **Tech Lead and Architect:** the stage 3 skip call and the coherence pass mark. From the market side: players can only credit Narra for better memory if the difference is visible, so whatever the proof of concept measures should be something a player would notice.

## 6. Process notes for the improvement log

- `work/P-002/brief.md` does not exist yet. The role instructions say to read it first. The kill criteria were taken from decision 0037 instead.
- The role says to use `templates/opportunity.md`, but the template lives at `departments/product-engineering/templates/opportunity.md`. The path in the role file should be fixed.
- Several rival help pages have moved (AI Dungeon's help site now redirects to `help.voyage.io`, and some pages there return 404). Expect moved links in this market.
