# Handoffs: how agents pass work (v1)

Agents don't remember each other and can't hand work to each other. They pass work through files in a **work folder**, and the **Chief of Staff runs the loop**. Adapted from BMAD's story files and Spec Kit's spec, plan and tasks flow.

## The work folder

Kept in SaaSFactory until the product repo exists, then in the product repo. Build-crew work lives in the client business's own repo (constitution standard 10).

```
work/<pipeline-id>/            e.g. work/P-001/
  brief.md                     Stage 1: the idea (Chief of Staff)
  log.md                       Stages 1-3: running log before stories exist
  opportunity.md               Stage 2: evidence (Opportunity Analyst)
  business-case.md             Stage 2: go/kill case (Business Case Analyst, or Architect's reuse case)
  spec.md                      What and why (Product Manager), with a change log
  plan.md                      How: design, data, risks (Architect)
  design/                      Flows, screens, prototype, copy, design system (Product Designer)
  tasks.md                     Ordered tasks with maker and checkers (Tech Lead)
  stories/NNN-<name>.md        One per task: the handoff note
  reviews/                     Reviewer, Security and QA reports
  gate-packs/gate-N.md         What the CEO sees at each gate
  retro.md                     After gate 4 and after the project (Tech Lead)
work/quick/Q-NNN.md            Quick-lane stories
```

Templates for every file are in `templates/`.

## The loop (run by the Chief of Staff)

1. Send each story in `tasks.md` to its maker, with its story file.
2. Then to its checkers: QA, Reviewer, the Product Designer where it changes a screen, and Security where it touches accounts, payments or data.
3. After each step, update the story's `Status` line.
4. Call the Tech Lead to plan, to unblock work, and to mark stories done against the Definition of Done.

## Rules

1. **Read before you start.** Read `brief.md` and `log.md` (stages 1 to 3), or `spec.md`, `plan.md` and your story (stage 4 on).
2. **Write before you stop.** Add a dated entry to the story (or `log.md` before stories exist): what you did, the evidence (commands run and their results), and what the next role needs. Agents without write tools return their entry; the Chief of Staff files it word for word, marked "filed by Chief of Staff".
3. **One owner per story at a time,** shown on its `Status` line.
4. **Checkers report, makers fix.** Reviewer, Security, QA and Auditor never edit the code they check.
5. **Evidence, not claims.** Paste the command and its result.
6. **Story files live on the main branch only.** The Chief of Staff edits them; worktrees and branches hold code only.
7. **QA works in parallel.** As soon as a story exists, QA writes acceptance tests from the spec on its own branch while the Builder builds. The change can't merge until QA's tests pass against it.
8. **The approved design is the reference for what users see.** The spec decides behaviour; the prototype approved at gate 3 decides layout, look and wording. If they conflict, the spec wins and the Product Manager rules. The Builder asks the Product Designer instead of guessing at a screen.

## Design before build

- After gate 2, the Product Designer works alongside the Product Manager: flows from the draft stories, then screens, then the prototype. The prototype is ready for gate 3 whether or not stage 3 is skipped.
- The Product Designer writes the files in `work/<pipeline-id>/design/`; prototypes are self-contained HTML pages in `design/prototype/`. No outside design service (Figma or any other) is connected; they are blocked in project settings.
- **The Chief of Staff publishes them** as private claude.ai Artifacts on the CEO's account: the prototype as a private page, screens on the Design canvas, the design system as a Design System page. Every publish is confirmed. Rules (decision 0023):
  - Private only. Making anything public is a CEO decision, each time.
  - Made-up data only: no real person's details, no client business's material, no secrets.
  - The source stays in the work folder and the link is logged in `log.md` or the story log.
  - Links are deleted once their gate is decided, or after 90 days at most.
- Every build story that changes a screen links its handoff note in "Context the maker needs".

## Changing the spec after sign-off

- Clarifications that don't change what a user sees or can do: the Product Manager and Tech Lead agree, and record it in the spec's change log.
- Design changes: small visual refinements inside the design system are agreed by the Product Designer and Product Manager and logged; anything that changes a flow, adds or removes a screen, or changes wording customers see goes back to the CEO.
- Anything else goes back to the CEO in the decision format.
- New ideas mid-build go to `brain/backlog.md`.

## Quick lane (small changes)

For a bug fix or a small change to something already live (no new feature, no new data, no change to how people sign in or pay):

- The Tech Lead writes one story, `work/quick/Q-NNN.md`, with acceptance criteria
- Builder fixes it test-first; Reviewer checks it; automated checks must pass
- If the change alters a screen, the Product Designer confirms it uses the design system and approved wording
- Quick-lane Definition of Done applies; no spec, plan or CEO gate
- Doesn't count toward the one-item build limit. Listed in the Friday wrap.

Anything bigger, or anything touching accounts, payments or customer data, takes the full route.
