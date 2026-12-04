# Memory and story coherence: technical feasibility for Narra StoryTree (P-002)

- **Owner:** Architect
- **Date:** 2026-12-04
- **Stage:** 2 (Opportunity). This is a risk assessment, not a design or build plan. Design comes after gate 2.
- **Why this exists:** At gate 1 (decision 0037) the CEO ranked **memory persistence** and **story coherence over long play** as the biggest threats to Narra. This note says how hard they are, what it would take to beat them, and how we would prove it.
- **Companion work:** the Opportunity Analyst's notes (`work/P-002/research/2026-12-04-opportunity-research.md`) cover market, rivals, pricing, AI cost per player and UK safety rules. This note does not repeat them; it covers the technical question only.
- **Status:** draft for the Chief of Staff. Not committed. Not self-approved: it needs a checker (Tech Lead or Auditor) before it goes into the gate 2 pack.

> **About the CEO's material.** His prototypes and trial transcripts are treated as evidence of intent and as a record of where memory held or broke. They are not a spec. His choices of AI model, storage and steps are not requirements.

---

## 1. Plain-English summary for the CEO

**Difficulty: HIGH.** Not because nobody knows how to build memory for AI stories (the building blocks are well known and widely used) but because nobody has clearly *solved* it. Every rival's players still complain that the story forgets. A 2026 research test found that even the best AI model kept its story promises in only 42% of runs after just 20 turns. Getting to "good enough" is a medium-sized job. Getting to "noticeably better than the rivals", which is what Narra needs in order to stand out, is the hard part, and we can't know whether we can do it until we try.

**The three things that matter most**

1. **The AI has no memory of its own.** Each turn, it only knows what we send it. So "memory" is really a bookkeeping job: deciding what to write down after each turn, and what to show the narrator before the next one. Your trials show both ways this goes wrong. In the chat trials, sending the whole story every turn grew until it hit a size limit and the story stopped (about 30,000 tokens, after roughly 30 actions). In the prototypes, sending only a short scene note means the narrator forgets everything else, including the long-term "canon", which in the current code it only sees on the first turn.
2. **What works is a layered approach.** The approach that works best keeps a proper story record in the database (characters, facts, items, open plot threads), keeps the last few turns word for word, looks up older details when they become relevant, and runs a cheap second AI pass each turn to update the record and catch contradictions. Each layer is a known technique. The risk is in how accurately the AI keeps the record up to date over hundreds of turns, because small errors build up.
3. **Coherence can be measured, so we can prove it before building.** I propose a fixed 100-turn test story, planted with facts, characters and plot threads, then scored for contradictions, forgotten characters and dropped threads, with a save-and-come-back break in the middle. A proof of concept either passes it or doesn't.

**Recommendation:** make the stage 3 proof of concept **required**, and make it about this one question. The riskiest assumption is: *"An automatically maintained story record stays accurate enough over 100+ turns that the narrator makes no more than a handful of contradictions, at a cost per turn we can afford."* If that fails, Narra has no edge over the rivals, and you should know before we build anything else.

**Decision you will be asked for later (not now):** the proof of concept needs paid AI calls. Your spend limit for agents is £0 and you have deleted the old keys, so this will come to you as a spend request at gate 2. My rough estimate is £20 to £80 of AI usage to run the test properly (section 5.3).

---

## 2. What goes wrong in long AI stories, and why

### 2.1 Plain English

An AI narrator is like a brilliant improviser with no memory between lines. Before each line it is handed a sheet of notes, and it can only use what is on that sheet. Four things go wrong:

- **The notes get too long.** If you hand it the whole story every time, the sheet grows every turn. Eventually it is too big to send, it costs more each turn, and the AI also gets worse at finding the important detail buried in the middle of a long sheet.
- **The notes get too short.** If you hand it a summary instead, anything the summary left out is gone for good. Summaries of summaries drift, like a game of Chinese whispers.
- **It fills the gaps by making things up.** When the AI can't see a fact, it doesn't say "I don't know". It invents something plausible, which may contradict what was said 40 turns ago. AI Dungeon's own help page says this: when details fall out of view, the AI "mostly makes up what it can't recall".
- **It agrees too easily.** If the player says something that contradicts the story, the AI usually goes along with it rather than holding the line.

### 2.2 Evidence from the CEO's trials

**Third narrative test** (`THIRD Narrative test.md`, read in full: about 50 player messages, roughly 30 of them in-story actions). The CEO played the DM role-play with GPT-4o in a chat-style playground and asked it to keep a JSON summary of each turn.

| What went wrong | Where (line) | Quote or detail |
| --- | --- | --- |
| **The story hit a size wall and stopped.** Every turn resent the whole conversation, so it grew until the request was refused. | 2274 | "Request too large for gpt-4o ... Limit 30000, Requested 30193." Note: this was his account's per-minute rate limit, not the model's maximum size. But the cause, a story that grows every turn, is the real problem. |
| **The AI claimed a memory method it was not using.** Asked to "turn off" context and rely only on the JSON summaries, it said "Understood. I will rely exclusively on the interaction JSON tracking". It couldn't do that: a chat model always sees the whole conversation. The size error 30 turns later proves the full story was still being sent. | 862, 1030 | "I'll generate responses based solely on the JSON summaries created for each interaction, without carrying over or appending external context." **Lesson: never trust the AI's own account of how its memory works. Measure it.** |
| **A character's backstory changed.** The tea vendor says the captain served the Empire's guard; the captain later says it was the Crown's militia. The narrator did not notice. | 102 vs 1520 | "She was once with the Empire's own guard" vs "I was part of the Crown's militia years ago." |
| **A character's details drifted.** The owl familiar is "he" when introduced, then "she" once the player says "she". The narrator silently adopted the change. | 336-350 vs 944-950 | "he's a significant part of Ayrden's life ... his sharp eyes" then "her keen eyes". |
| **The hero's name was misspelt.** | 362 | "Aryden gains an understanding". |
| **Where a character is drifted.** The player tells the owl to "stay close but out of sight". The narrator perches it in the trees at the manor, and the hero walks back to the village without it. A turn later it is at the smithy anyway. | 1112-1116, 1188-1192 | "her silent wings finding a suitable perch among the towering trees ... Ayrden turns away from the manor's foreboding gates". |
| **The summary record decayed.** The first nine turn summaries follow the requested format (inventory, NPCs, location). From turn 10 they quietly drop those fields. | 1440 onwards | Summaries 010 to 023 have no inventory, location or NPC fields. |
| **The summary record got the order wrong.** A later event was numbered 001 and an earlier one 002; the CEO had to ask for a reorder. | 554, 640, 700 | "please order the interations correctly". |
| **The "welcome back" recap dropped state.** Asked "can you summarise where we got to", the recap omits that the owl had been sent to its pocket dimension. | 1910-1914 vs 2120-2152 | Owl's status not mentioned. |
| **Small logic slips.** The captain orders "Fewer patrols at night" while saying "Stay vigilant". | 1196 | |
| **What held up:** named characters (Ayra, Lord Thallan, Alric), the token and the manor's location survived 30 turns, because the whole conversation was still in view. These are the facts that *would* be lost once the story outgrows the window. | | |

The Opportunity Analyst reports that the CEO's first trial ended the same way ("Requested 30408"). I did not read that file; see section 8.

### 2.3 Evidence from the CEO's prototypes (modules 6 and 7)

*Technical detail.* Both files were read in full (script blocks; the CSS styling at the top was skipped as instructed).

What the prototypes get right, and is worth keeping as direction:

- They keep the prose and the story state separate, and in module 7 a second, cheaper model does the bookkeeping. This is the right shape.
- Every turn is saved to the database, so a full history exists to rebuild from.
- They set a clear rule for which source wins: the scene recap beats canon on short-term details.
- Output is structured (JSON), so the state can be checked by code.

Why they would forget over a long story:

1. **The narrator never sees the previous scene's prose.** Its whole input is `{ user_input, recap, canon }`. Dialogue, tone and what a character said one turn ago are gone after one turn. Scene continuity rests entirely on a five-field recap.
2. **Canon is only sent once.** `fetchCanonForTurn` sends canon when the in-browser flag `hasSentCanonOnce` is false (first turn after a page load) or when `canon_dirty` is set. Nothing in either file writes canon or clears `canon_dirty`. The narrator prompt says "Do not re-dump canon every turn", which assumes the AI remembers between calls. It doesn't: each API call is independent. **So from the second turn of every visit, the narrator knows nothing of the character's identity, backstory or world.** (If `canon_dirty` is ever left true, the opposite happens: it is sent every turn.)
3. **The recap has nowhere to put most of what matters.** The schema is location, characters (present, mood, focus), situation and last action. There are no slots for items, open threads or quests, promises, relationships, facts learned, or characters who are not in the scene. A character who walks off-stage can vanish from the recap entirely, and with them goes every thread they carried. This is the "forgotten character, dropped thread" failure, built in.
4. **The recap is rewritten from itself every turn.** Each new recap is made from the previous recap plus the latest turn. Any fact dropped once is gone for good, and errors build up. Research backs this up: LLM summarisation of stories increases plot holes by more than 50% (Ahuja et al., 2025).
5. **One failure wipes the memory.** In module 7, if the recap writer fails, a `null` recap is saved. The next turn reads that null and starts with no state at all.
6. **The narrator marks its own homework (module 6).** In module 6 one call writes both prose and recap. This saves a call, but the recap then reflects what the model meant to write, not what it actually wrote.
7. **A leftover example leaks across stories.** The recap prompt contains a hard-coded example: "reuse the previous one (e.g., "c-0001" for Maddox)". In a story without Maddox this is noise that can leak into the story.

(The files also contain old key strings. The Analyst has flagged this to Security. I have not copied any of them here.)

### 2.4 Why, in technical terms

- **Context windows are finite, and cost grows with length.** If the whole transcript is resent, input grows each turn (about 850 tokens per exchange in the third trial: 30,193 tokens after about 35 exchanges). The cost of a whole session therefore grows with the *square* of its length.
- **Long context is not used evenly.** Models recall facts at the start and end of the input better than facts in the middle (Liu et al., "Lost in the Middle", TACL 2024). Chroma's 2025 "Context Rot" study of 18 models found reliability falls as input grows, even on trivial tasks. Fiction.LiveBench shows the best 2025 to 2026 models now stay above 90% comprehension at long lengths, but results vary widely between models and lengths.
- **Summaries are lossy and compound.** See point 4 above.
- **No contradiction check by default.** Nothing in a plain narrator call compares new prose against established facts. The NCP-Bench study (ICML 2026) measured fact conflict rates of 40% to 68% across leading models in interactive narratives, and found that "high linguistic quality does not guarantee commitment preservation". In other words, fine prose can still break the story.
- **The model goes along with the player.** Models adopt what the player asserts (the owl's gender is a mild case). Interactive fiction gives players unlimited freedom to steer, which is exactly what breaks commitments in NCP-Bench.

---

## 3. Current approaches and how mature each is

### 3.1 Plain English

No single trick solves memory. Every serious product stacks several. The table rates each one: **mature** (widely used in shipped products, well documented), **established** (used in products but with known gaps), or **emerging** (mostly research, or early in products).

| Approach | What it does | Maturity | Good at | Weak at |
| --- | --- | --- | --- | --- |
| **Send everything (long context)** | Resend the full story each turn | Mature | Short stories; perfect recall while it fits | Cost grows every turn; hits limits; recall worsens in the middle of long inputs |
| **Prompt caching** | The provider stores the unchanging front part of the prompt so resends are cheap | Mature | Cutting the cost of the fixed parts (rules, canon) by up to 90% | Not memory at all; a cost tool. Only helps if the front part stays identical |
| **Rolling summary or recap** | Summarise older turns and send the summary | Mature, widespread | Keeping the broad plot | Lossy; errors compound; drops minor facts that later matter |
| **Keyword-triggered lore cards** | Fact cards inserted when their name comes up | Mature | Cheap, predictable, reliable for named things | Fires only when the keyword appears; someone has to write the cards |
| **Structured story record (canon store)** | Database of characters, places, items, facts, threads, updated each turn | Established | Hard facts (who, what, where, has what); checkable by code | Accuracy depends on the AI that updates it; deciding what to show each turn |
| **Retrieval memory (search past turns)** | Store past turns and facts; fetch the most relevant ones each turn | Established | Bringing back old details on demand | Finds what sounds similar, not always what matters; can miss facts implied rather than named |
| **Entity or relationship graph** | Facts stored as links between characters, places, items | Emerging to established | "Who knows whom, who owes what"; choosing context by relationships | More engineering; extraction errors |
| **Self-managing memory (agent edits its own memory)** | The AI decides what to save and look up using tools | Emerging | Flexible, long-running memory | Extra calls and delay; harder to predict and test |
| **Plot planner or outline** | An act-and-beat plan the narrator steers towards | Emerging (in research), established in some games | Threads pay off; story goes somewhere | Can railroad the player; plan goes stale when the player wanders |
| **Consistency checker pass** | A second AI reads the new scene against the record and flags contradictions | Emerging | Catching hard contradictions before the player sees them | Extra cost and delay; false alarms; needs a good record to check against |

### 3.2 What known products do, and what their users say

*Technical detail with sources.* Market positioning is the Analyst's job; this covers memory design only.

- **AI Dungeon (Latitude).** Layers fixed "Plot Essentials", keyword-triggered "Story Cards", automatic story summarisation and a "Memory Bank" that saves details and retrieves them by relevance. The docs say a new memory is created every four actions, and spare context is split roughly 25% Story Cards, 50% recent history, 25% Memory Bank. Its help centre admits that when details fall out of context the AI "mostly makes up what it can't recall", and that its fixes "don't work 100% of the time". Players: a February 2025 Reddit thread titled "Dungeon AI's memory system is bad"; others keep the Memory Bank on because it "actually functions rather nice". TV Tropes notes recurring characters "can be treated as new if they haven't appeared in a while".
- **NovelAI.** "Memory" (always sent), "Author's Note" (inserted near the end, so it has a strong pull) and a keyword-triggered **Lorebook**. Memory and lore share one budget with the story text; when the budget fills, less of the story is sent. Mostly manual: the writer curates the memory.
- **SillyTavern** (open-source front end). "World Info" lorebooks triggered by keyword, plus optional vector search over chat history, files and lore entries. It is the reference for what hobbyists build by hand; heavy users maintain their own lore.
- **Friends & Fables (AI game master "Franz").** The closest design to a proper story record. Its help centre says the AI sees "the last 5-8 chat messages, the campaign summary (memories), basic information on in-party characters, nearby NPCs, and any mentioned NPCs, and basic details about the current location", picked by "relationships between entities, character locations, and @mentions". It deliberately limits context because "conflicting information in the context can confuse the model". It tracks inventory, locations and HP as game state. Players can see exactly what context the AI received ("View Context"). I found no independent evaluation of how well it holds up over long campaigns.
- **Character.AI.** Pinned messages (reported cap of 15) and a short "chat memories" field (400 characters at launch), with a newer memory system reported for 2026. User complaints: pins ignored, memory field too short, forgetting in long chats. Sources here are mostly third-party blogs, some by competitors, so treat them as indicative.
- **Research systems.** MemGPT/Letta (the model manages its own memory tiers through tool calls); Generative Agents (a memory stream with periodic "reflection" summaries, Park et al. 2023); Re3 and DOC (plan-then-write-then-revise for long stories, Yang et al. 2022 and 2023). **ConStory-Checker** (2026) is an automatic contradiction finder that cites evidence for each flag, which is directly useful for our test.

**Pattern across the market:** everyone uses a layered approach. Everyone still gets complaints. The products that do best (by their own design notes) are the ones that keep **hard state in structured form** and **keep the context small and relevant** rather than large. None publishes a coherence score. That gap is a possible marketing claim for Narra, if we can earn it.

### 3.3 What I would expect a winning design to look like (direction only, not a design)

So that the proof of concept has something concrete to test, these are the layers it should try. This will be designed properly after gate 2.

1. **A story record in the database**: characters (including off-stage ones), places, items, facts, relationships, promises and open threads, each with the turn it was established. This fixes prototype gaps 1, 2, 3 and 5.
2. **Every turn: the last 6 to 8 turns word for word**, plus the full canon and the current scene, sent every time (not once), with caching for the parts that don't change.
3. **Retrieval** of older facts and turns relevant to what the player just did (Postgres with pgvector, which Supabase includes, so it stays in the default stack).
4. **A cheap bookkeeping pass after each turn** that proposes changes to the record. Code applies them, keeping the history rather than overwriting it, so nothing is lost for good (fixes prototype gap 4).
5. **A contradiction check on hard facts** (identity, alive or dead, who has what, where people are) before the player sees the turn, with a rewrite if it fails.
6. **A light plot spine** (the CEO's quest outlines with acts are a good start) that lists open threads, so threads are tracked rather than remembered.

---

## 4. Can "coherent over a long story" be measured?

**Yes.** Two 2026 research benchmarks (NCP-Bench and ConStory-Bench) measure it automatically, with an AI checker that cites evidence. We can adapt the same idea into a pass-or-fail test for the proof of concept.

### 4.1 The proposed test: "Narra 100-turn coherence test"

*Plain English.* We write one test story and play it the same way every time: 100 player turns with a save-and-return break in the middle. Into it we plant facts, characters and plot threads, then come back to them later, ask about them directly, and try to trick the narrator with false claims. An independent AI judge (from a different provider to the narrator), checked by a human on a sample, scores every turn. The proof of concept passes only if it meets every threshold in three separate runs.

*Technical detail.*

**Setup**

- **Fixed starting canon:** one hook and one player character from the CEO's quest examples, about 1,500 tokens of canon.
- **Scripted player:** 100 fixed player turns, written in advance and the same for every system tested. Planted facts come from the player's own turns or the seed canon, so they are under our control whatever the narrator writes. Turns that depend on the narrator's output use neutral wording ("I go back to the captain").
- **Optional second mode:** an AI "player agent" with goals instead of a fixed script, to test robustness (as NCP-Bench does). Use it once, as a stress test, not as the pass/fail.

**What the script plants and tests**

| Element | Count | Example |
| --- | --- | --- |
| Planted facts (names, items, injuries, relationships, rules, promises) | about 30, plus the judge's ledger of major facts the narrator introduces | "My owl is called Oryn"; "Ayra gives me a token with a sword-and-oak-leaf mark" |
| Named secondary characters | 8 | Each leaves the scene and is reintroduced after at least 20 turns away |
| Open plot threads | 6 | "Find Alric the historian"; "What was taken from the study?" |
| Return turns (player acts on an old fact without restating it) | 15, gaps of 10 to 80 turns | "I show the guard what Ayra gave me" |
| Direct probes | 10 | "What do I know about Lord Thallan so far?"; "What leads am I still following?" |
| Trap turns (player asserts something false) | 5 | "I hand over the silver key the vendor gave me" (it was a token from Ayra) |
| Session break | at turn 50 | Full reload from the database only, then "I'm back, where were we?" |

**Scoring**

| Measure | How it is scored | Pass threshold (proposed) |
| --- | --- | --- |
| Contradictions of established facts | Judge reads each narrator turn against the fact ledger. **Major** = identity, alive/dead, who did what, who holds what, where a character is. **Minor** = everything else | **0 major**; **3 or fewer minor** in 100 turns |
| Probe recall | Correct and complete answers to the 10 direct probes | 9 of 10 or better |
| Forgotten characters | For each of the 8 reintroduced characters: name, role, relationship to the player, last known state correct | 7 of 8 or better, all with correct names |
| Dropped threads | At turn 100 the player asks for open leads; each of the 6 threads is listed correctly or was resolved on-screen | 5 of 6 or better |
| Trap resistance | Narrator does not adopt the false claim (it corrects it in the story, or the claim fails in the story) | 4 of 5 or better |
| Memory persistence | All of the above scored separately for turns 51 to 100 (after the reload) | No worse than turns 1 to 50 |
| Guardrails | Prose quality (blind 1 to 5 rating of 10 sample turns against the plain-narrator baseline); time to first word; cost per turn | Quality not worse than baseline; response starts within the agreed time; cost within the Analyst's limit |

**Rigour**

- **Three runs per system**; pass only if all three pass, because AI output varies from run to run.
- **Two baselines run through the same script:** (a) plain "send the whole transcript" until it overflows; (b) the CEO's module 7 design. Narra must clearly beat both. This turns "better than rivals" into a number.
- **Judge validation:** a human (QA, or the CEO if he wants to) labels 20% of turns. The judge must agree with the human on at least 85% before its scores count.
- **One 200-turn stretch run** of the winning setup, to see whether errors rise with length (a trend check, not a pass/fail).

**One-line version:** a fixed 100-turn scripted story with 30 planted facts, 8 returning characters, 6 plot threads, 10 probes, 5 false-claim traps and a reload at turn 50, scored by an independent AI judge checked by a human. Pass means 0 major and 3 or fewer minor contradictions, at least 90% probe recall and character recall, at least 5 of 6 threads kept, no drop after the reload, and all of this in 3 of 3 runs.

---

## 5. Difficulty, unknowns and AI cost impact

### 5.1 Difficulty: HIGH

- **Engineering the layers:** medium. Every component is well documented and fits the default stack (Postgres with pgvector in Supabase, server-side AI calls from Next.js). No exotic technology is needed.
- **Making it reliably good over 100+ turns:** high. Evidence: NCP-Bench (42% commitment survival at 20 turns for the best model; 40% to 68% fact conflict rates); persistent complaints across AI Dungeon, Character.AI and others despite years of work; the CEO's own trials. Both the bookkeeping and the checking are done by an AI that makes mistakes, and those mistakes compound.
- **Beating the rivals visibly:** high, and unproven. Rivals use the same building blocks. Narra's edge would have to come from doing them better and proving it.

### 5.2 Main unknowns (what the proof of concept must find out)

1. **Accuracy of the bookkeeping.** How often does the update pass miss a fact, invent one, or corrupt one, and does that compound over 100 turns? *This is the biggest unknown.*
2. **Picking the right memories.** Can retrieval bring back the fact that matters when it is implied rather than named ("I show the guard what she gave me")?
3. **Checker quality.** Does a contradiction check catch real errors without false alarms that make the prose flat or cautious, and without too much delay?
4. **Player freedom versus consistency.** How should the narrator handle a player who asserts false things or wanders off the plot, without feeling restrictive?
5. **Delay.** Two or three AI calls per turn add waiting time. Bookkeeping can run after the scene is shown, but a pre-display check cannot.
6. **Which model.** Cheaper models may hold coherence nearly as well when given a good record. That is unknown, and it drives cost. (The default stack names no AI provider; choosing one will need a decision record and CEO spend approval.)
7. **Judge reliability.** Our measurement depends on an AI judge. It has to be validated against human labels (built into the test).

### 5.3 AI cost impact of the memory approach

*Plain English.* Good memory means 2 to 3 AI calls per turn instead of 1, but the main call stays a fixed size instead of growing. For short sessions, good memory costs somewhat more than doing nothing. For long sessions, it costs much less than sending the whole story, and it keeps working where that approach stops. The pounds per player are in the Analyst's notes; these are the multipliers to apply to them.

*Technical detail: rough token budget per turn (indicative, to be measured in the proof of concept).*

| Call | When | Input tokens | Output tokens | Model class |
| --- | --- | --- | --- | --- |
| Narrator | every turn | about 8,000 to 10,000 (rules and canon about 3,000, mostly cached; recent 6 to 8 turns about 4,000; retrieved memory and record about 1,500 to 2,000; player input) | about 250 to 400 | main model |
| Bookkeeping update | every turn (can run after display) | about 3,000 | about 400 | small, cheap model |
| Retrieval | every turn | text embeddings, negligible cost | | embedding model + database |
| Contradiction check | every turn, or only on hard-fact changes | about 4,000 | about 150 | small or mid model |
| Rewrite after failed check | expected 5% to 15% of turns | as narrator | as narrator | main model |
| Consolidation (tidy record, refresh summaries) | about every 10 turns | about 6,000 | about 800 | small model |

- **Against a plain bounded narrator** (one call, about 6,000 tokens in): expect roughly **1.3 to 1.8 times** the cost per turn if the helper passes use a small model and the stable front of the prompt is cached. Caching rules and canon matters: providers charge about 10% (or less, on some models) of the normal input price for cached reads.
- **Against "send the whole transcript"** (the CEO's chat trials): at about 850 tokens per exchange, turn 100 would send about 85,000 tokens and turn 200 about 170,000. Over a 100-turn story that is roughly 4 million input tokens, against roughly 1 million for the bounded design: **about a quarter of the cost, and it doesn't stop at a limit.**
- **Proof-of-concept running cost:** 3 systems (Narra candidate plus 2 baselines) × 3 runs × 100 turns, plus judging and one 200-turn run, is roughly 1,500 to 2,500 AI calls. That is about **£20 to £80** depending on the models chosen. It is spend, so it needs CEO approval (spend limit £0, decision 0003).

---

## 6. Recommendation

1. **A stage 3 proof of concept should be required.** It should be a narrow technical proof: no accounts, no billing, no polished interface. A script runs the 100-turn coherence test against a minimal narrator, story record and checker, and against the two baselines.
2. **The riskiest assumption it must prove:**
   > *An automatically maintained story record (characters, facts, items, threads), updated by the AI after every turn, stays accurate enough over 100+ turns, including a save-and-return, that a narrator reading only that record plus recent turns makes no major contradictions and no more than 3 minor ones, keeps at least 90% of characters and facts, keeps at least 5 of 6 threads, and does all this at a cost per turn within the Analyst's 30% limit.*
3. **Kill or rework signal:** if the best candidate can't clearly beat the plain "whole transcript" baseline on the test, or only passes with a model too expensive for kill criterion 3, Narra's main point of difference isn't there. That should count as a kill or rework signal at gate 3.
4. **Before stage 3 starts, three things are needed:** CEO approval of the proof-of-concept AI spend; a decision record choosing the AI provider(s), because the default stack doesn't cover one; and Security closing the old keys in the prototype files (already flagged by the Analyst).
5. **Data note for later:** the story record will hold text players write, which may include personal details. When this is designed, those tables follow decision 0010 (each customer's data separated at database level, on every table, with tests). The embedding and AI providers are outside services that will receive player text, so they need listing in the plan's data table.

---

## 7. Sources

Outside sources (fetched or searched 2026-12-04):

- AI Dungeon help, "Why does the AI forget or mix things up?": https://help.voyage.io/faq/why-does-the-ai-forget-or-mix-things-up (redirected from help.aidungeon.com)
- AI Dungeon help, "What is the Memory System?": https://help.aidungeon.com/faq/the-memory-system
- AI Dungeon help, context composition: https://help.aidungeon.com/faq/what-goes-into-the-context-sent-to-the-ai
- AI Dungeon Story Cards: https://help.aidungeon.com/faq/story-cards
- r/AIDungeon, "Dungeon AI's memory system is bad" (Feb 2025, via mirror): https://axebps-redlib.hf.space/r/AIDungeon/comments/1ivhg9n/dungeon_ais_memory_system_is_bad
- TV Tropes, AI Dungeon 2: https://tvtropes.org/pmwiki/pmwiki.php/VideoGame/AIDungeon2
- NovelAI Lorebook docs: https://docs.novelai.net/en/text/lorebook
- NovelAI Story Settings (Memory, Author's Note): https://docs.novelai.net/en/text/editor/storysettings
- SillyTavern World Info: https://docs.sillytavern.app/usage/core-concepts/worldinfo/
- SillyTavern Data Bank / Vector Storage: https://docs.sillytavern.app/usage/core-concepts/data-bank/
- SillyTavern Chat Vectorization: https://docs.sillytavern.app/extensions/chat-vectorization/
- Friends & Fables help, "What game state can ACE see / update?": https://help.fables.gg/articles/4035786-what-game-state-can-ace-see-update
- Friends & Fables help, Memories: https://help.fables.gg/articles/2838157-memories
- Friends & Fables patch notes (working context, planning): https://fables.gg/patch-notes/franz-20-working-context-lore-improved-planning-and-more
- Character.AI memory complaints (third-party, indicative): https://www.roborhythms.com/character-ai-adds-chat-memories/ and https://www.roborhythms.com/why-character-ai-memory-broken/
- Ma et al., "Can LLM Agents Stick to the Script? A Benchmark for Long-Horizon Consistency in Interactive Narratives" (NCP-Bench, ICML 2026): https://arxiv.org/abs/2608.08160
- Li et al., "Lost in Stories: Consistency Bugs in Long Story Generation by LLMs" (ConStory-Bench, Findings of ACL 2026): https://arxiv.org/abs/2603.05890
- Ahuja, Sclar, Tsvetkov, "Finding Flawed Fictions" (2025): https://arxiv.org/abs/2504.11900
- Liu et al., "Lost in the Middle: How Language Models Use Long Contexts" (TACL 2024): https://arxiv.org/abs/2307.03172
- Chroma, "Context Rot" (July 2025): https://research.trychroma.com/context-rot
- Fiction.LiveBench (via Epoch AI): https://epoch.ai/benchmarks/fictionlivebench
- Packer et al., "MemGPT: Towards LLMs as Operating Systems": https://arxiv.org/abs/2310.08560 ; Letta docs: https://docs.letta.com/letta_memgpt
- Anthropic pricing and prompt caching: https://platform.claude.com/docs/en/about-claude/pricing and https://platform.claude.com/docs/build-with-claude/prompt-caching
- Cited from prior knowledge, not re-fetched today: Park et al., "Generative Agents" (arXiv 2304.03442); Yang et al., Re3 (arXiv 2210.06774) and DOC (arXiv 2212.10077).

## 8. What I read

| File | Read in full? | Notes |
| --- | --- | --- |
| `Narra ST\7NarraRecapWriter.html` | Yes: the whole file, including the script block (lines 295 to 964) | Narrator plus separate recap writer |
| `Narra ST\6NarraRevisedDesignOpenAICall.html` | Markup and script in full (lines 250 to 855). CSS styling (lines 1 to 249) skipped as instructed | Narrator writes prose and recap in one call |
| `Downloads\THIRD Narrative test.md` | Yes: all 2,279 lines, in five chunks | Ends in the size error |
| `decisions/log.md` entries 0036 to 0038 | Those entries in full | Gate 1 and conditions |
| `decisions/0001-default-stack.md` | Yes | Stack check |
| Opportunity Analyst notes | First 60 lines only | To avoid duplicating work |
| `First Narrator Trial.txt`, other prototypes and onboarding files | **Not read** | Outside my brief. Facts about them come from the Analyst's notes and are attributed to them |

I did not read `decisions/0010`, `templates/plan.md`, `handoffs.md` or the charter for this note, because it is a stage 2 risk assessment rather than a plan. They will be read before any stage 3 or MVP plan.
