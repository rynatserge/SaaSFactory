# Improvement loop: self-proving, self-improving (v1.3)

The factory proves itself with evidence and improves through approved changes. **Self-improving never means self-changing the constitution:** agents find and propose improvements, tests prove them, the Auditor checks them, and the team ships process fixes, reporting them to the CEO. Only constitution changes need his approval.

## How the factory proves itself

| Proof | What it shows | When |
| --- | --- | --- |
| Automated checks | Code meets the Definition of Done | Every pull request |
| Evidence in story logs | Claims are backed by commands and results | Every story |
| Agent test suite (`evals/`) | Each agent behaves as its file says, including under pressure | Before the pilot; after any change to an agent, skill or charter; after any new model, Claude Code or plugin version; monthly. Results record the versions used. |
| Pre-mortem | Misses that only show up in real operation | Every factory version, and quarterly, by fresh reviewers |
| Team drills (`evals/drills/`) | Agents work together: handoffs, help requests, escalations, gates | Same as above |
| Auditor | Practice matches the written rules | Before gates 4 and 5, and on request |

## Where improvements come from

Anything that goes wrong or slows us down gets a line in the **improvement log** (`improvement-log.md`):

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
5. **Check it.** The Auditor confirms the fix is tested and matches `departments/best-practice.md`. Constitution changes go to the CEO; everything else is reported in the Friday wrap.
6. **Ship it.** Committed with a decision record; the factory version goes up (v1.1, v1.2, ...).

## Improvement log

Kept in `improvement-log.md`.
