# DevOps report: clock and careful-saving checks (decision 0034)

Filed word for word by the Chief of Staff, 2026-11-29 08:13 (UK). Maker report, not yet checked independently. Nothing here is live.

---

## Clock and careful-saving checks (decision 0034): built and tested, nothing switched on

Both checks are built and tested, and the time box was kept: I started at 07:46 and stopped at 08:13 UK time. Nothing under `.claude/` was edited. Nothing was committed, pushed, installed or set in git config. `git status` shows only the new untracked folder `departments/product-engineering/proposed-checks/`.

**Finding the CEO should know about:** on this laptop, `TZ=Europe/London` silently gives GMT all year. Git Bash has no time-zone data and Python has no `tzdata`. I tested it: 1 July 12:00 UTC showed "12:00 GMT" when it should be 13:00 BST, so any summer time worked out that way is an hour out. The scripts write the UK rule out in full instead (`GMT0BST,M3.5.0/1,M10.5.0/2`). The tests check summer time and both clock changes.

**Hook format** is taken from the current docs, fetched today (code.claude.com/docs/en/hooks.md, SessionStart and UserPromptSubmit sections). The hook reads `session_id`, `hook_event_name` and `source` from the JSON it is given. It replies with `{"hookSpecificOutput":{"hookEventName":...,"additionalContext":...}}`. UserPromptSubmit has a default 30-second timeout and fails open, so the prompt still goes through. The deny-rule syntax comes from the permissions docs: a trailing ` *` also matches the bare command, and rules apply inside compound commands such as `cd x && git add -A`.

### Files made
All in `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\`:
- `clock-context.sh` (check 1a, the hook) and `clock-context.test.sh`
- `pre-commit-clock.sh` (check 1b, the commit check) and `pre-commit-clock.test.sh`
- `careful-saving-deny.json` (check 2, 23 rules) and `careful-saving.test.sh`
- `no-verify-deny.json` and `no-verify.test.sh`. These 10 extra rules stop agents skipping check 1b with `--no-verify`, `-n` or by changing `core.hooksPath`.
- `rule-match.py`: a test helper that copies Claude Code's documented matching. It is a model, not Claude Code itself.
- `README.md`: plain English on what each check does, what it misses, and how to undo it.
- `settings-change.md`: the exact `settings.json` lines, where to copy the scripts, install order, the live check, and undo.

### Test counts
All tests pass on the final versions.

| Test file | Passed |
| --- | --- |
| `clock-context.test.sh` | 25 |
| `pre-commit-clock.test.sh` | 29 |
| `careful-saving.test.sh` | 49 (includes 8 checks that record known gaps) |
| `no-verify.test.sh` | 14 (includes 2 checks that record known gaps) |

**Total: 117.** Each test file was run before its script or rules file existed and failed.

### Break results
I broke each check one way at a time, in copies in the scratchpad outside the repo.
- **First pass:** the tests caught 26 of 30 breaks.
- **Four were missed.** Three of those showed weak tests, which I strengthened:
  - The test for odd session IDs checked the wrong folder.
  - No test covered an unchanged line that already contains a future time.
  - No test covered `--no-verify` placed between other options.
- **Second pass:** all 3 of those breaks were caught.
- **The fourth miss ("check removed lines too") is a harmless change.** Removed lines are still never checked; they only feed the "3 lines above" window, so no test can tell the difference.
- **What was caught:** wrong time zone (both scripts), plain text instead of JSON, resume or compact restarting the timer, `/clear` not restarting it, the hook blocking on bad input, elapsed time counted in seconds, no 90-minute note, no slack, 5 minutes of slack, never blocking, ignoring the 3 lines above, ignoring the file name, no skip for future-tense wording, ignoring another date on the line, checking every file type, reading part of `1:12:30` as a time, dropped rules (`commit -am`, `add .`, `add -u`, flags after flags, `commit ... .`, `-n`), an over-broad `add .*` that blocks `.gitignore`, an over-broad `git commit *`, and the matching model failing to match the bare command.

### Known gaps
- **1a, the clock hook:**
  - The time goes stale between messages, so a `date` call is still needed before writing a later time.
  - It also fires when a background helper reports back or a scheduled task runs.
  - The start time is kept in `~/.cache/saasfactory-clock/`, outside the repo, and deleted after 7 days.
  - It takes about 1.4 seconds per prompt on this laptop; I set a 10-second timeout.
- **1b, the commit check:**
  - It can't catch a made-up time that is earlier than now. The 13:37-for-13:33 incident would get through; the 14:25-for-14:18 one is caught.
  - It misses times more than 3 lines below today's date (unless the file name has the date), times with no colon (`1442`) or a one-digit hour (`7:58`), and non-Markdown files.
  - Lines containing next, due, planned, until, expires, expiry, deadline, scheduled or ETA are skipped on purpose, so plans don't trigger it.
  - It assumes UK time.
  - `--no-verify` gets past it unless the no-verify rules are on, and they can't stop a person. A copy of the check in GitHub Actions would be the backstop.
- **2, careful saving:** a pattern can't catch:
  - `git -C . add -A` or `git -c x=y add .`
  - `bash -c "git add -A"`
  - `git stage` and personal git aliases
  - squashed flags such as `-Av` or `-qam`
  - `git add brain/` (left allowed on purpose)
  - `xargs git add`
  - If these matter, a stronger option for later is a `PreToolUse` hook that reads the command properly.
  - False alarm to expect: a commit message containing ` -a ` or ` -n ` with spaces around it gets refused.
- **Not proven live in Claude Code.** That needs the settings applied; step 4 of `settings-change.md` covers it.
- **Install-order trap:** the CEO, or the Chief of Staff before the deny rules go on, must run `git config core.hooksPath .githooks` once on each device. The new rules then block agents from changing that setting. I suggest adding a `git config --get core.hooksPath` check to the start-up self-test.

### The exact settings change
**Add to `permissions.deny`**, after `"Bash(git filter-branch:*)",`:

```
"Bash(git add -A *)", "Bash(git add --all *)", "Bash(git add . *)", "Bash(git add ./)", "Bash(git add :/ *)",
"Bash(git add -u *)", "Bash(git add --update *)", "Bash(git add * -A)", "Bash(git add * -A *)",
"Bash(git add * --all)", "Bash(git add * --all *)", "Bash(git add * .)", "Bash(git add * . *)", "Bash(git add * :/)",
"Bash(git commit -a *)", "Bash(git commit -am *)", "Bash(git commit --all *)", "Bash(git commit * -a)",
"Bash(git commit * -a *)", "Bash(git commit * -am *)", "Bash(git commit * --all)", "Bash(git commit * --all *)",
"Bash(git commit * .)",
"Bash(git commit --no-verify *)", "Bash(git commit * --no-verify)", "Bash(git commit * --no-verify *)",
"Bash(git commit -n *)", "Bash(git commit * -n)", "Bash(git commit * -n *)",
"Bash(git -c core.hooksPath*)", "Bash(git config core.hooksPath *)",
"Bash(git config --local core.hooksPath *)", "Bash(git config --unset core.hooksPath*)",
```

**Add to `hooks`**, next to `PreToolUse`:

```json
"SessionStart": [{ "hooks": [{ "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/clock-context.sh\"", "timeout": 10 }] }],
"UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/clock-context.sh\"", "timeout": 10 }] }]
```

**Also needed:**
- Copy `clock-context.sh` to `.claude/hooks/` and `pre-commit-clock.sh` to `.githooks/pre-commit`.
- Move the tests to `evals/hooks/`.

I scripted a check that the rule lines in `settings-change.md` match the two tested JSON files exactly (33 rules), and that the hooks snippet is valid JSON.

### For the improvement log
- `protect-rules.sh` blocked a read-only `head` of `.claude/hooks/protect-rules.sh`. It looks for words like `cp` anywhere in a command that mentions `.claude/`; here it was matching inside `$APPDATA` and `npm`. It's a false alarm on reads, and the Read tool works around it.
- The pre-commit tests take about a minute on Windows because each case creates its own git repo. That's fine for now, but slow if it runs on every change.

---

## Follow-up report (filed by the Chief of Staff, 2026-11-29 08:32 UK, condensed from the DevOps report)

All five items were done within the time box (08:23 to 08:32). Every test passes. Nothing under `.claude/` was edited, and nothing was committed, pushed or installed.

**Test counts:** careful-saving 49 → 78; clock-context 25 → 28; no-verify (parked) 14; pre-commit-clock (parked) 29. Total 117 → 149. All exit 0, with 0 failures.

1. **M3 (`git -C <path>`):** 28 tests first (21 that must be refused, 7 that must still be allowed). Before the rules existed the run was 55 passed, 21 failed. 31 `git -C * ...` rules added; `careful-saving-deny.json` now has 54. New false alarm: a `git -C <path> commit` whose message quotes a blocked command (e.g. `-m "stop git add -A here"`) is refused. Pinned as a test and documented.
2. **L2:** the tidy-up runs only on SessionStart. Test first (27 passed, 1 failed). Saves about 0.3 s; about 1.4 s per message and 1.7 s at session start. Most of the cost is Git Bash starting programs.
3. **`settings-change.md` rewritten for 1a and 2 only:**
   - PARKED banner for 1b, the no-verify rules and `core.hooksPath`.
   - Exact hook lines plus the 54 deny lines, generated from the tested JSON.
   - Install order as a 0-6 table: clean `git status`, rules go in last, restart, and nothing committed until the live check passes.
   - 15-row live check with Expected / Real result / Notes columns.
   - L1 note on the switch-on commit message.
   - No self-test change needed (H2 risk removed).
   - Merge checked in scratch: valid JSON; deny goes from 23 to 77 entries. The Notepad undo gives back the original list exactly.
4. **Undo for Ryn in the README:**
   - Easy way: ask Ash.
   - Clock reminder by hand: delete the clock hook script in File Explorer and reopen Claude Code.
   - Careful-saving rules by hand: delete in Notepad the lines starting `"Bash(git add`, `"Bash(git commit` or `"Bash(git -C`.
   - No git commands anywhere.

**Not done:**
- The live check (it needs the change applied).
- Copying files into the protected folder.
- Not confirmed live: that a deleted hook script is harmless (it comes from the docs; add a live-check row).
- The `git add ./` and `git add -- :/` tests each run twice (count would be 76 without the duplicates).

**Rule friction:** the middle `*` in the `-C` rules causes the false alarm above. If that happens often, use a small hook that reads the command properly.
