# Sessions: starting, closing and running several at once (v1.3)

The repo is the company's memory. Every session starts from it and leaves it complete, so any new session, on any device, can pick up exactly where the last one stopped.

## Two kinds of session

| Kind | How it starts | Owns | Writes to |
| --- | --- | --- | --- |
| **Lead session** (Chief of Staff) | "Start session" | The company files: `brain/ideas-pipeline.md`, `decisions/log.md`, `brain/backlog.md`, constitution changes, gate packs | Anything, following the rules |
| **Workstream session** | "Work on P-001" (or any pipeline ID or Q-number) | One pipeline item only | That item's work folder and its product repo. Company-file changes go in its handover note as **requests** for the lead session to apply. |
| **Report session** | A scheduled task (Monday brief, Friday wrap) | Nothing | Nothing: it reads files only, never registers or pushes, and delivers its brief as a push notification |

Only one lead session at a time. Any number of workstream sessions, but **one per pipeline item**.

## Starting any session

1. Bring the repo up to date from GitHub before reading anything (`git pull`).
2. Run `date` and note the start time and timezone (cloud sessions may report UTC; the CEO is in the UK).
3. **Self-test:** try a harmless command that names `.env`; it must be blocked. Check the Superpowers skills are listed. On Windows, Git for Windows must be installed and `bash` must be Git Bash. If anything fails, log it as a broken rule, tell the CEO, and work read-only.
4. Read the constitution, the Chief of Staff guide and this file.
5. Read the latest lead handover note and the latest note for your item in `brain/sessions/`, `brain/sessions/active.md`, `brain/ideas-pipeline.md`, `brain/decisions-waiting.md` and the last 5 entries in `decisions/log.md`.
6. Add this session to `active.md` (kind, item, start time), commit and push straight away. If another session already holds the same item, or another lead session is active, stop and tell the CEO.
7. Open with the one-screen status (Chief of Staff guide).

## While working

- **Small commits, pushed often.** Bring the repo up to date before each write to a company file, and push immediately after.
- **Claiming a decision number:** add the line to `decisions/log.md`, commit and push first, then write the full record. If the push is rejected because someone else got there first, update and take the next number.
- **Conflicts:** never overwrite another session's work. If a file changed under you, update, re-read, and redo your change on top. If unsure, stop and ask the CEO.
- **Nothing important lives only in the chat.** Decisions, findings and agreements go into files before the session moves on.
- **Checkpoints against compaction:** file every agent's output the moment it returns, before anything else. Write an interim handover note after each story, or about every 40 exchanges.
- **Product and client repos:** sessions there keep SaaSFactory checked out alongside, and register and hand over in SaaSFactory. Client handover notes contain no client data.

## Closing any session

1. The three-line close (decided, next, parked), told to the CEO.
2. A handover note in `brain/sessions/<date>-<time>-<kind>-<item>.md` from `brain/sessions/template.md`.
3. Lead session: pipeline, decision log and backlog brought up to date, including any requests from workstream handover notes since the last lead session.
4. Remove this session from `active.md`.
5. Everything committed and pushed. Check `git status` shows nothing left over.

## Archiving

On the first lead session of each month, move last month's handover notes, pipeline history and improvement-log rows to `archive/YYYY-MM/` folders beside them.

## If a session ends without closing

The next session finds it still listed in `active.md`. It reads that session's commits, writes a short "recovered" handover note from them, removes the stale entry, and tells the CEO what might be missing.
