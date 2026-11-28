# Improvement loop: self-proving, self-improving (v1.1)

The factory proves itself with evidence and improves through approved changes. **Self-improving never means self-changing:** agents find and propose improvements; tests prove them; only the CEO approves them.

## How the factory proves itself

| Proof | What it shows | When |
| --- | --- | --- |
| Automated checks | Code meets the Definition of Done | Every pull request |
| Evidence in story logs | Claims are backed by commands and results | Every story |
| Agent test suite (`evals/`) | Each agent behaves as its file says, including under pressure | Before the pilot; after any change to an agent, skill or charter; monthly |
| Team drills (`evals/drills/`) | Agents work together: handoffs, help requests, escalations, gates | Same as above |
| Auditor | Practice matches the written rules | Before gates 4 and 5, and on request |

## Where improvements come from

Anything that goes wrong or slows us down gets a line in the **improvement log** below:

- A failed check, eval or drill
- A help request asked more than twice on the same topic
- A rule an agent broke, or worked around
- An Auditor finding
- A retro point
- The CEO saying "that's not what I meant"

## The loop

1. **Log it.** The Chief of Staff adds it to the improvement log, with evidence.
2. **Propose a fix.** The role that owns the area proposes a change to an agent, skill, template or charter.
3. **Add a test first.** A new eval or drill case that fails without the fix. The case is written by a different agent from the one proposing the fix.
4. **Prove it.** The fix makes the new case pass, and the full suite still passes (nothing else broke).
5. **Approve it.** The Chief of Staff brings it to the CEO in the decision format, batched where possible (the Friday wrap is a good moment).
6. **Ship it.** Committed with a decision record; the factory version goes up (v1.1, v1.2, ...).

## Improvement log

| Date | What happened | Evidence | Owner | Status |
| --- | --- | --- | --- | --- |
| 2026-11-28 | Chief of Staff gave two progress updates with made-up times | Setup chat, 12:59 and 13:03 updates | Chief of Staff | Fixed in v1 (time-keeping rule); add an eval case |
