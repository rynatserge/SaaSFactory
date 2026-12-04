# P-002 Narra StoryTree: design outlook (gate 2 input)

- **By:** Product Designer, 2026-12-04. Estimate and plan only; nothing designed yet.
- **Yardstick:** `brief.md` (CEO's words). `ceo-design-notes.md` is directional. Rule for every screen and line: **"readery, not writery"**.

## Does it have screens? Yes, about 8 screens (around 30 screen states in total)

1. **Welcome and taste conversation:** one open question ("tell me what kind of stories you love"), not a form. Then a short chat about who you follow: name, how others see them, what haunts them.
2. **Jacket blurb:** about 120 words, laid out like the back of a book. "Keep it", or ask for darker, lighter or more grounded.
3. **Hooks:** "So... how do we find them tonight?" with three unlabelled scene openings, shown as moments to step into rather than tropes to choose.
4. **Opening scene:** reads like the first page of a book. "Regenerate opening" is allowed here only.
5. **Reading screen (the core):** comfortable long-form text. At the end of each scene come the three ways forward plus "Say your own". You can **preview** where a branch leads, back out, and **lock** it, after which it becomes canon.
6. **Tree view (looking back):** the trunk of locked choices and the branches you passed. You can jump back to reread. **Nothing ahead is shown.**
7. **Library and the finished book:** your stories, progress through the book, the ending.
8. **Account and plan:** sign in, reading settings, plan and usage. Prices are placeholders marked [needs CEO].

Every screen also needs its states: empty, "writing the next scene" (loading), error, success and no permission.

**Open question for the CEO (to ask through the Product Manager, not a blocker now):** how much does a preview show (a line, a paragraph, a whole scene)? And once you lock one branch, do the previews of the other branches disappear? This sits between "preview before you commit" and "you can never see forward".

## What stage 3 needs from design

**Almost nothing.** The proof of concept is a test harness for story quality and memory, so plain screens with no design are fine. One small piece of work: a one-page "reading view" template (typeface, line length, text size) so that blind readers score the opening as a page of a book rather than as a chat log. That is about half a session.

## When the gate 3 prototype could be ready, and the effort

- **Effort:** about 4 to 6 Designer sessions. That covers flows, about 8 screens with their states, `copy.md`, a neutral design system and tokens, a clickable HTML prototype that works at 320px, and our own accessibility pass. After that, Product Manager and QA checks, plus one round of fixes.
- **Timing:** it starts when the Product Manager has a draft spec with user stories. The prototype is ready **about 5 working days after that draft**. If the spec is drafted during stage 3, design runs alongside the proof of concept and is ready when it finishes. **Target: no later than 10 working days after gate 2.**
- Story text in the prototype is made-up sample prose; no live AI is used.

## WCAG 2.2 AA points to plan for early

- **Long reading:** text size, line spacing and light/dark settings that the reader controls. Text stays readable at 200% zoom and 320px with no sideways scrolling. Lines are kept to a comfortable length and contrast to 4.5:1 or better. The reader's place is kept if they leave.
- **The tree view:** it must not depend on dragging, pinching or a picture alone. It also needs a plain list version ("Chapter 3: you chose...") that works with a keyboard and a screen reader. Locked and passed branches are shown by words or icons, not by colour alone.
- **Choices:** each option is a full-width button at least 44px tall, and the hook's own text is its accessible name. Preview and lock are separate, clearly named actions. Locking asks you to confirm, because it can't be undone. There is no timer on any choice. When a new scene is being written, a screen reader is told so politely, and focus moves to the new scene's start.
- **Sign-in:** no memory or puzzle tests (3.3.8). Help sits in the same place on every screen (3.2.6).

## 3 things for the CEO to try on his phone at gate 3

1. **Phone:** Start a new story. Name two books or films you love, meet your character, read the blurb and pick a hook. Does it feel like a conversation, not a form?
2. **Phone:** At the end of a scene, preview one branch, back out, then lock a different one. Is it clear what's canon now?
3. **Phone:** Open the tree. Look back at the trunk and reread an earlier scene. Check that nothing ahead is visible, then return to where you were.
