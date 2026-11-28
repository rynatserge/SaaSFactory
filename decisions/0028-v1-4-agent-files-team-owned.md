# 0028: v1.4, agent instruction files are the team's; settings and hooks stay with the CEO

- **Date:** 2026-11-28
- **Decided by:** CEO (Ryn), in the lead session
- **Asked as:** D-006, after Auditor finding H4 (`decisions/reviews/2026-11-28-auditor-lead-session-changes.md`)

## The problem

The constitution pulled two ways. Section 4 says "agents and tools" are the team's to decide. The protected-files line said all of `.claude/` needs CEO approval. Today some agent-file edits went to the CEO and others didn't.

## Options put

- **A.** The team changes agent instructions, but only after a test proves the change works and the Auditor has checked it. The CEO sees every change and can veto it. Settings and hooks still need the CEO each time.
- **B.** Every change to any instruction file goes to the CEO first.

## Decision

**A**, in the CEO's words: "How about A, with all of the other changes, come to you and you give me an overview, a summary of what and why."

So:
- Agent instruction files (`.claude/agents/`) and skills: the team's. Each change is made only after a passing test and an Auditor check. The Chief of Staff then gives the CEO a short summary of what changed and why. The Chief of Staff does not approve the changes; the test and the Auditor do.
- Constitution, `.claude/settings.json` and `.claude/hooks/`: CEO approval every time, as before.
- Retrospective approval covers today's Product Manager instruction edits (92d8b1e, c594d14) and the Builder design line (1ecb147). The Auditor's findings on them (H1, M1) still have to be fixed and re-tested.

## Change

`CLAUDE.md`: the protected-files line now names settings and hooks, and the new agent-file route is added. Version goes to v1.4.
