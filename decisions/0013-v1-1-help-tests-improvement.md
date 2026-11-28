# 0013: v1.1 — help requests, agent test suite, improvement loop

- **Date:** 2026-11-28
- **Status:** accepted; amended by 0016 (process fixes are checked by the Auditor and reported to the CEO, not approved by him)
- **Decided by:** CEO

## Context

The CEO asked how we know the agents are well formed, and asked that the whole system work together and be self-proving and improving.

## Decision

- **Help requests:** agents ask other roles for help through the Chief of Staff, in a fixed format (`departments/product-engineering/help-requests.md`).
- **Agent test suite and team drills:** about 30 cases, many of them traps, plus 6 whole-team drills. Built in a fresh session by an agent that didn't write the agents; taken and graded by separate agents (`evals/README.md`). Must pass before the pilot builds; re-run after any agent change and monthly.
- **Improvement loop:** problems are logged with evidence, fixes get a failing test first, the full suite must still pass, and the CEO approves (`departments/product-engineering/improvement-loop.md`).
- Self-improving never means self-changing: agents propose; the CEO approves.

## Plain-English summary for the CEO

The team can now ask each other for help, gets tested like new hires before the pilot, and gets better through a tested, approved change process.
