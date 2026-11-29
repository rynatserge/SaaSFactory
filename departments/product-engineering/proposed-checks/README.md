# Proposed checks: the clock and careful saving

Status: **proposed, not live.** Built by DevOps & Release on 2026-11-29 under decision 0034 (design: `audits/2026-11-28-whole-factory-review.md`, H2 table). Nothing here is switched on. `.claude/settings.json` and `.claude/hooks/` are protected, so the Chief of Staff applies `settings-change.md` only after the Auditor has checked this folder and the CEO has approved it.

## What's in this folder

| File | What it is |
| --- | --- |
| `clock-context.sh` | Check 1a. A Claude Code hook that tells Claude the real time |
| `pre-commit-clock.sh` | Check 1b. A git check that refuses a commit containing a time later than now |
| `careful-saving-deny.json` | Check 2. Rules that stop "save everything" git commands |
| `no-verify-deny.json` | Stops an agent skipping check 1b (`--no-verify`, turning off the hooks folder) |
| `rule-match.py` | Test helper: copies how Claude Code matches rules, from its documentation |
| `*.test.sh` | The tests. Run each with `bash <file>`; exit code 0 means all passed |
| `settings-change.md` | The exact lines to add to `settings.json`, and how to install and undo |

## Check 1a: the clock in every message

**What it does.** When a session starts, and every time the CEO sends a message, Claude is told the current UK date and time (GMT or BST, worked out correctly), when the session started and how long it has been running. Past 90 minutes it adds a note pointing to the 90-minute signal in `sessions.md`. It never blocks anything: if something goes wrong it still exits cleanly.

**Why it works on this laptop.** Git Bash on Windows has no time-zone database, so the usual `TZ=Europe/London` silently gives GMT all year: one hour wrong all summer. The script uses the UK rule written out in full instead (`GMT0BST,M3.5.0/1,M10.5.0/2`), and the tests check both clock changes.

**What it doesn't do.**
- It tells Claude the time when a message arrives. In a long piece of work between messages, the time it gave goes stale. Claude must still run `date` before writing a later time; check 1b backs this up.
- It also fires when a background helper reports back or a scheduled task runs, not only when the CEO types. That is harmless (it's just the time).
- The start time is kept in a small file per session in `~/.cache/saasfactory-clock/` (outside the repo; files older than 7 days are tidied away). If the hook is switched on mid-session it says "start time not recorded" and times from that point.
- `/clear` restarts the timer; resuming or compacting a conversation keeps the original start.

## Check 1b: no times from the future in a commit

**What it does.** Before a commit is saved, it reads the lines being *added* to Markdown files. If a line adds a time (like `08:05`) that is later than the clock time plus 1 minute, and the line belongs to today, the commit is refused with the file, the time, the real time and how to fix it.

A line "belongs to today" when today's date (`2026-11-29` style) is on the same line, on one of the 3 lines above it, or in the file name (handover notes are named by date), and the line names no other date.

**What it doesn't catch** (deliberately, because a false alarm is worse than a small miss):
- A made-up time that is *earlier* than now, for example writing 13:33 when it is 13:37. The check can only tell a time is wrong when it's in the future.
- A time more than 3 lines below today's date in a file not named by date.
- Times written without a colon (`1442`), with one hour digit (`7:58`), or as words ("quarter past").
- Lines that talk about the future: they contain `next`, `due`, `planned`, `until`, `expires`, `expiry`, `deadline`, `scheduled` or `ETA`. These are skipped so that plans don't trigger it. A false record that happens to include one of those words gets through.
- Files other than Markdown (`.md`).
- Times recorded in another time zone (it assumes UK time).
- A commit made with `--no-verify`, or with the hooks folder switched off. `no-verify-deny.json` stops agents doing that through Claude Code; it can't stop a person, and a GitHub check (the CI copy planned in the H2 table) would be the backstop.

## Check 2: careful saving

**What it does.** Claude Code refuses the git commands that save *everything* in the folder rather than named files, because twice that saved another agent's unfinished work. Blocked: `git add -A`, `git add --all`, `git add .`, `git add ./`, `git add :/`, `git add -u` / `--update` (all changed tracked files), those flags after other flags (`git add -v -A`, `git add -- .`), `git commit -a`, `-am`, `--all` (also after other flags), and `git commit ... .`. They are blocked inside combined commands too (`cd x && git add -A`).

Still allowed: `git add <named files>`, `git add .gitignore`, `git add ./brain/a.md`, `git commit -m "..."`, `git commit --amend`, `git commit -m "..." -- <named files>`.

**What a pattern can't catch.** Claude Code's rules match the command as written; they are not a security boundary around git (its documentation says so). These get through, and the tests record them as known gaps:
- git options before the subcommand: `git -C . add -A`, `git -c x=y add .`
- running git inside another shell: `bash -c "git add -A"`
- `git stage` (another name for `git add`) and any personal git aliases
- squashed short flags: `git add -Av`, `git commit -qam "x"`
- staging a whole folder: `git add brain/` (sometimes right, so not blocked)
- `xargs git add` and other indirect forms

If these gaps matter in practice, the stronger fix is a small `PreToolUse` hook that reads the command properly (like `protect-rules.sh` does). I recommend starting with the rules and watching for misses first; that is a separate change for later.

**False alarms to expect.** A commit message containing ` -a ` or ` -n ` with spaces round it (for example `-m "use -a flag"`) is refused. Reword the message.

## How the tests were proved

- Each test file was run before its script or rules file existed, and failed.
- Each check was then broken one way at a time in a copy outside the repo (for example: the wrong time zone, no slack, checking removed lines, dropping a rule, an over-broad rule), and the tests were run against the broken copy to confirm they fail. Results are in DevOps's report for 2026-11-29.
- `rule-match.py` is a model of Claude Code's matching, built from its documentation. The real proof for check 2 is the live check in `settings-change.md` step 4, after the rules are applied.

## How to undo

- **Check 1a:** remove the `SessionStart` and `UserPromptSubmit` entries from `settings.json` (shown in `settings-change.md`) and delete `.claude/hooks/clock-context.sh`. Optionally delete `~/.cache/saasfactory-clock/`.
- **Check 1b:** run `git config --unset core.hooksPath` on each device (the CEO runs it, since agents are blocked from doing so), and delete `.githooks/pre-commit`. Remove the `no-verify-deny.json` lines from `settings.json`.
- **Check 2:** remove the `careful-saving-deny.json` lines from the `deny` list in `settings.json`.
Each undo is a normal reviewed change, recorded in `decisions/`.
