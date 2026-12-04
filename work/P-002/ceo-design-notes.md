# P-002: CEO design notes (summary, directional)

- **Source:** `C:\projects\Narra Tree\Narra User Onboarding Chat.txt` (the CEO's ChatGPT design chat; file dated 2026-05-04; content timestamps suggest Nov 2025). Read in full (2,477 lines) by the Chief of Staff, 2026-12-04 14:46-14:50.
- **Status:** directional, not canon (CEO, 2026-12-04). The current description is `brief.md`. Where the two differ, `brief.md` wins and the difference goes to the CEO.
- **Why this file exists:** this chat holds the CEO's design reasoning. Stage 2 research ran without it, because the Chief of Staff's searches did not cover `C:\projects\`.

## The CEO's own words on what it is

- "goal is for a user to enjoy agency in shaping the story whilst its read. Its a game not a tool for wannabe authors. Tho that is a key demographic of potential customer"
- Restated and accepted: "It feels like reading a great story that reacts to you — not like writing one."
- On labelled hooks: "feels too writery and not readery enough". Choices are moments to enter, not tropes to pick.

## Onboarding the CEO agreed (the "golden onboarding loop")

1. **Welcome:** "Every story starts somewhere. Tell me what kind of stories you love — books, films, or characters." One open field, not a questionnaire ("too many questions, it should feel like a conversation").
2. **Infer** genre, tone and narrative style from the references (e.g. Reacher/Ryan suggests espionage, realistic, procedural). Keep the seed light: "risks telling the narrative agent too much which will over engineer things limited player agency".
3. **Conversational hero creation:** who we follow, their name, how others see them, and what drives them. The **driver** is an emotional engine, **not the goal**: the CEO warned the narrator would otherwise "make every story about her dad".
4. **Jacket blurb**, about 120 words: the ownership payoff. The reader can accept it or ask for it darker, lighter or more grounded.
5. **"So… how do we find them tonight?"**, then three **unlabelled** cinematic hooks.
6. **Opening paragraph**, 180-220 words, a **scene in motion** (not mid-explosion). It sets the scene, hints at the past through behaviour, delivers the hook, shows agency, and ends on a "your move" beat. **The opening is the conversion event**, so "Regenerate opening" is allowed.
7. Hand-off to live play.

## Quality bar

- The CEO scores openings out of 10: one scored 6/10 ("we'll need 8 min"), and the Arthur Fenkle opening scored 9/10. **Target is 8/10 or better.**
- Tested across very different genres (espionage thriller; power and corruption drama, from Flashman, The Wolf of Wall Street, The Big Short and Succession) with the same structure.

## Memory design rules the CEO preferred

- Canon (enduring truths) and recap (the current scene) are separate. Recap wins on scene facts; canon wins on world truths.
- **Recap: observable facts only.** No invented proper nouns ("Stone Barn" was rejected as a guess), no content creep, about 40-60 words, 4 fixed keys.
- Canon brevity: summary 200 words or fewer; other fields 50 words or fewer.
- The narrator writes prose only; structure is handled by separate agents.
- Onboarding is a staging area; nothing becomes canon until the opening is approved.

## Cost sensitivity

The CEO repeatedly asked for lighter prompts ("That looks tkn heavy"; "Tkn use estimate?").

## What this adds to stage 2 (Chief of Staff's reading, for the team)

1. **Opening quality is the conversion event.** The proof of concept should score the opening (blind reader, target 8/10), not only long-run coherence.
2. **"Driver ≠ goal" is a coherence failure mode the CEO already identified:** a narrator that loops every scene back to the driver. The coherence test should check for it.
3. **"Readery, not writery"** is a design principle for every screen and every piece of wording.
4. **Secondary market:** "wannabe authors" are a key potential customer, though not the focus.
5. The prototype stack in the chat (Bubble, Supabase, OpenAI) is directional only. The default stack (0001) applies.
