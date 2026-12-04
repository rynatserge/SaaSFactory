# Story Tree: SaaS Factory Brief (proposed P-002)

4 December 2026 · Ryn (CEO)

> **Status: CEO-supplied input, not yet in the pipeline.** The Chief of Staff logs it at the next lead session. P-001 is the Foundation Kit. This brief was drafted with Claude outside the factory: treat it as source material to challenge, not as an agreed spec.
> Live version (with the journey diagram): https://claude.ai/artifact/4qvfovQ7wEjibsQWWC2sto

## What Story Tree is

Story Tree is a reading experience where you direct the story but never write it. It is a genuine passion project for Ryn and his kids, and a real product for the SaaS Factory team to build. There is no revenue target.

In Ryn's words: you start by naming the books and films you love. The system builds a world, asks who you follow (a name, how people see them, what haunts them), writes a jacket blurb, then puts you in the opening scene. Each scene ends with three ways the story could go, plus your own. You can preview where a branch leads before you commit. Once you lock it, it's canon: it becomes trunk. You can look back down the tree, never forward, because the branches don't exist until you reach them.

**The win is watching an AI ghostwriter craft prose you couldn't write, shaped by choices you made.** You're not the author and not the reader; you choose which way the story grows.

**Why build it through the factory**

- Small but real: it exercises spec, architecture, build, QA, security and deploy.
- Real users on day one (Ryn and his kids), so feedback is immediate.
- It tests the factory's weakest point: judging AI output that varies every run.
- Low stakes: if it fails, the lesson is about the factory, not a market.

**How it's reviewed**

Story Tree goes through the pipeline like any other idea, proposed as P-002. The team should challenge this brief, not adopt it. It isn't a commercial venture, so stage 2 should judge it against the kill criteria below, not market size or revenue. The CEO reserves the right to go ahead whatever the review concludes.

Story Tree needs accounts, so it can also be the Foundation Kit's first real user.

## MVP scope

The MVP proves one thing: a player can direct a story scene by scene and the prose holds an 8/10 bar throughout.

| In the MVP | Out (later, or never) |
| --- | --- |
| Conversational onboarding: tastes, hero, blurb, three hooks | A full 300-page novel as the goal (length is not the point) |
| Scene loop: scene, three options plus your own, preview, lock | Billing, subscriptions, multi-customer setup |
| Trunk view: read back everything locked so far | Sharing, publishing, a public library of stories |
| Save and resume a story | Multiplayer or co-op stories |
| Accounts for a handful of family users | Native mobile apps |
| An age setting so kids get age-appropriate stories | Story editor or authoring tools |
| Cost tracking per scene | Audio narration, images |

## Player journey

Onboarding happens once and feels like a conversation, not a form. After the opening scene, every turn runs the same loop, and only a locked branch becomes part of the story. The player can read back down the trunk at any time, never forward.

1. **Tastes:** one open question, "Tell me what kind of stories you love." The agent infers genre, tone and style.
2. **Hero:** a short chat for a name, how people see them, and what haunts them (the driver, not a mission).
3. **Jacket blurb:** about 120 words. The player confirms or asks for darker, lighter, more grounded.
4. **Three hooks:** "So… how do we find them tonight?" Three unlabelled one-to-two sentence openings.
5. **Opening scene:** 180–220 words; the onboarding moment that decides whether they stay. Regenerate is allowed.
6. **Scene loop:** three options plus your own, preview a branch, lock it. Locking writes Recap and Canon; the next scene follows. Repeat.

## Architecture, data and agents

The existing Narra design carries over: Canon holds what's locked (the trunk), Recap holds the current scene, and each agent has one job. Branches and preview are new.

**Agents**

| Agent | Takes | Produces | Writes to |
| --- | --- | --- | --- |
| Onboarding | Player's tastes, hero chat | Story brief (blurb), character seed, three hooks | onboarding |
| Opening | Story brief + chosen hook | Opening scene, 180–220 words, scene in motion | interactions (turn 1) |
| Narrator | Recap every turn, Canon only when changed, chosen branch | Next scene + three branch options | branches (draft) |
| Recap | Locked scene text | Recap JSON: location, characters, situation, last action | state.recap |
| Canon | Story brief, character seed, locked scenes | Canon JSON (world truths, characters, style) | canon |

**Tables**

| Table | Holds | Status |
| --- | --- | --- |
| onboarding | Inspiration, character seed, story brief, hook options, hook choice, stage status | Designed (onboarding chat) |
| canon | summary, world, locations, characters, objects, style, threads, labels | Built in Narra (Bubble version, being retired) |
| state | recap, turn_index, canon_dirty | Built in Narra (Bubble version, being retired) |
| interactions | Every locked scene and player choice, in order | Built in Narra (Bubble version, being retired) |
| branches | Previewed options per scene; one marked locked, the rest discarded | New |

**Rules carried over**

- Recap wins for scene facts; Canon wins for world truths.
- Character has a driver (what haunts them) separate from a current goal, so the narrator doesn't make every scene about the driver.
- Recap records only what's observable: no invented place names, no guessed motives, 40–60 words.
- Narrator output is prose only; JSON is the Recap and Canon agents' job.
- Locking a branch is the only thing that writes to Canon and Recap.

## Quality bar and acceptance tests

The bar is 8/10 on every scene, not just the opening; variability is the main risk. In testing, a Helena opener scored 6/10 and needed a rewrite to reach 8; the Arthur Fenkle opener scored 9/10 first time.

**What every scene must do** (from the opening rules, extended to all scenes)

- Open with the scene in motion: the world and protagonist already active.
- Reveal character through behaviour, not backstory.
- Use grounded sensory detail.
- Visibly carry the choice the player locked.
- End on an open beat that invites the next choice.

**Acceptance tests**

- [ ] Onboarding: two very different taste inputs (e.g. Reacher/Ryan and Flashman/Succession) each produce a blurb and hooks Ryn rates 8+.
- [ ] Ten-scene run: Ryn scores each scene; at least 9 of 10 score 8 or more.
- [ ] Choice carry-through: in each of the 10 scenes, the locked choice is visible in the prose.
- [ ] Preview fidelity: the locked scene matches what the preview promised.
- [ ] Kids setting: a story started under the kids' age setting stays age-appropriate across 10 scenes.
- [ ] Cost: cost per scene (including previews) is measured and reported.
- [ ] Security: no API key appears in code, docs or the repo.

## Decisions and open questions

The three blocking decisions are made by the CEO; the open questions can be settled during the build.

**Decisions (made 4 December 2026)**

- **Stack:** rebuild in code; keep Supabase. Bubble is retired.
- **Kill criteria:** stop if any of these can't be met.
  - **Memory and canon:** the story stays consistent with what's been locked. Measured by checking a 20-scene run for contradictions with Canon and Recap.
  - **Story direction:** the story doesn't drift to underwhelming places. Measured by the 8/10 scene scores and a "still going somewhere" judgement after each run.
  - **Player agency:** choices genuinely shape the story. Measured by the choice carry-through test.
- **AI model:** chosen by a side-by-side test. Run the same onboarding and opening prompts on two models, score with the 8/10 bar, pick the winner.

**Constraints**

- Secrets: the old Narra keys have been revoked and the old Supabase project is paused. The Narra "WIP" Google Doc must never be copied into any repo.
- Kids will play: content must respect an age setting from the first story.
- Hobby budget: cost per scene must be visible from day one, and AI or hosting spend needs CEO approval first (the agent spend limit is £0).

**Open questions (settle during build)**

- Does a locked scene reuse the preview text exactly, or regenerate? Reusing avoids a broken promise and saves cost.
- How much of each option does the preview show: a line, a paragraph, the whole scene?
- Does a story need a hidden arc (a rough shape the player never sees) to feel like it's going somewhere?
- Is a "rewrite if under 8/10" step needed, and who or what judges it?
- Roughly how many scenes make a satisfying story?

## Source material

Read in this order; the onboarding chat is the most current design.

| Source | What it holds | Notes |
| --- | --- | --- |
| [narra-onboarding-chat.txt](narra-onboarding-chat.txt) | Agreed onboarding flow, onboarding table, Canon/Recap schemas, agent prompts, recap rules, test runs (Helena, Arthur Fenkle) | In this folder |
| [NARRA MVP – Master Project Plan (v3)](https://docs.google.com/document/d/1wruPWzcGAmpE96a4t-ojCQzAhGPHFPqywRUVHnYIoLE/edit) | Purpose, system overview, Canon and Narrator agents, 100–200 turn target | Nov 2025, Google Drive |
| [Narra Story Tree plan](https://docs.google.com/document/d/1EqMJYowvsDa8pfpYu0saL-1QEE6W6tJvJqCtqs-alJs/edit) | Master build view v2: one onboarding agent, Canon + Recap memory, what already works | Nov 2025, Google Drive |
| [Narrative AI](https://docs.google.com/document/d/1xZgoriG8Irc_qU09RK9LEM-IUfmq9J9GbbGMySbzKzk/edit) | Step-by-step Bubble + Supabase + OpenAI build in four layers | Oct 2025, Google Drive |
| [Narrative AI folder](https://drive.google.com/drive/folders/1qmHC_QXyrTmr0WyPDI8LWtG8zC92v--l) | All of the above, plus the WIP doc | Do not copy the WIP doc anywhere |
