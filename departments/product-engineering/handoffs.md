# Handoffs: how agents pass work (v0)

Agents don't remember each other. They pass work through files in a **work folder**, one per pipeline item, kept in the product's repo (or in SaaSFactory before a product repo exists). Adapted from BMAD's story files and Spec Kit's spec, plan and tasks flow.

## The work folder

```
work/<pipeline-id>/            e.g. work/P-001/
  brief.md                     Stage 1: the idea (Chief of Staff)
  opportunity.md               Stage 2: evidence (Opportunity Analyst)
  business-case.md             Stage 2: go/kill case (Business Case Analyst)
  spec.md                      Stage 3/4: what and why (Product Manager)
  plan.md                      How: design, data, risks (Architect)
  tasks.md                     Ordered tasks with owners (Tech Lead)
  stories/NNN-<name>.md        One per task: the handoff note (Tech Lead creates; others append)
  reviews/                     Reviewer, Security and QA reports
  gate-packs/gate-N.md         What the CEO sees at each gate (Chief of Staff)
  retro.md                     After the project (Tech Lead)
```

Templates for each file are in `departments/product-engineering/templates/`.

## Rules

1. **Read before you start.** Every agent reads the work folder's `spec.md`, `plan.md` and its own story before working.
2. **Write before you stop.** Every agent appends a dated entry to its story: what it did, the evidence (commands run and their results), and what the next role needs.
3. **One owner per story at a time.** The story's `Status` line says who has it.
4. **Checkers report, makers fix.** Reviewer, Security, QA and Auditor write findings; they never edit the code they check.
5. **Evidence, not claims.** "Tests pass" is not enough; paste the command and its result.

## Quick lane (small changes)

For a bug fix or a small change to a live product (no new feature, no new data, no change to how people sign in or pay):

- The Tech Lead writes a single story with acceptance criteria
- Builder fixes it test-first; Reviewer checks it; automated checks must pass
- No spec, plan or CEO gate. The Chief of Staff lists it in the Friday wrap.

Anything bigger, or anything touching accounts, payments or customer data, takes the full route.
