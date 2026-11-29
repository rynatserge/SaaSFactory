# Settings change for check 1a (clock hook) and check 2 (careful saving)

> **PARKED, not part of this change:** check 1b (`pre-commit-clock.sh`, `.githooks/pre-commit`, `core.hooksPath`) and the no-verify rules (`no-verify-deny.json`). Team decision, 2026-11-29, following the Auditor (`audits/2026-11-29-auditor-proposed-checks.md`, H1, H2, M1, M2). They will be rebuilt later in the narrow record-only form, in GitHub Actions only. Do not copy them anywhere, and do not set `core.hooksPath`.

**Not applied.** Apply only after (1) the Auditor has checked this folder and (2) the CEO's approval is recorded in `decisions/`. The Chief of Staff applies it with the Edit and Write tools, so each change is shown to Ryn for approval. (The `protect-rules.sh` hook blocks shell copies into `.claude/`, by design, and `Edit(./.claude/**)` / `Write(./.claude/**)` are in `ask`.)

## Install order

Claude Code reloads settings while it is running (confirmed from the Claude Code settings docs, "When edits take effect"; help-request answer filed 2026-11-29). So the hook lines are live from the moment step 2 is saved, and **the deny rules are live from the moment step 3 is saved**. Nothing in steps 4 to 6 uses a blocked command, so that is safe. The deny rules go in last of the edits, and nothing is committed until the live check has passed. The restart in step 4 is kept as a belt-and-braces step, not because the rules need it.

| Step | What | Why here |
| --- | --- | --- |
| 0 | `git status` is clean, and `brain/sessions/active.md` shows no other session writing to this repo | If a rule fails to fire in the live check, a stray `git add -A` then has nothing to sweep up |
| 1 | Copy the scripts and tests (below) | The hook lines in step 2 point at the script, so it must exist first |
| 2 | Add the hook lines (check 1a) | Harmless on its own: it only adds the time |
| 3 | Add the deny lines (check 2) | None of steps 1, 2, 4 or 5 uses a blocked command |
| 4 | Restart Claude Code | Belt and braces: settings already reload live, so this only rules out a stale session |
| 5 | Live check, results recorded in the table below | The real proof; the model tests are not enough (Auditor M4) |
| 6 | Commit with **named files** and a message that avoids the false-alarm patterns (see "The switch-on commit") | Rules are live by now |

If any row in step 5 comes out wrong, stop: undo (bottom of this file), and nothing is committed.

## Step 1. Copy the scripts into place

| From (this folder) | To |
| --- | --- |
| `clock-context.sh` | `.claude/hooks/clock-context.sh` |
| `clock-context.test.sh`, `careful-saving.test.sh`, `rule-match.py`, `careful-saving-deny.json` | `evals/hooks/`, so the tests live with the factory's other tests. Run them with `CLOCK_SCRIPT=.claude/hooks/clock-context.sh` (and the default `RULES_FILE`, which is next to the test) |

Do not copy `pre-commit-clock.sh`, `pre-commit-clock.test.sh`, `no-verify-deny.json` or `no-verify.test.sh` (parked).

## Step 2. Hook lines: `.claude/settings.json` → `"hooks"`

The file currently ends its `"hooks"` block like this:

```json
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/protect-rules.sh\""
          }
        ]
      }
    ]
  },
```

Change the `    ]` just before `  },` to `    ],` and insert the following between them, so the block ends `    ]` then `  },`:

```json
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/clock-context.sh\"",
            "timeout": 10
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/clock-context.sh\"",
            "timeout": 10
          }
        ]
      }
    ]
```

There's no matcher on `SessionStart`, so it runs on startup, resume, clear, compact and fork; the script handles each one. The 7-day tidy-up runs only on `SessionStart`. Measured on the Windows laptop (Git Bash): about 1.4 s per message and 1.7 s at session start. Most of that is Git Bash starting small programs. The 10-second timeout leaves plenty of room. If it ever times out, the message still goes through, just without the time (documented behaviour).

## Step 3. Deny lines: `.claude/settings.json` → `"permissions"` → `"deny"`

Insert these 54 lines straight after `      "Bash(git filter-branch:*)",` and before `      "mcp__plugin_design_figma__*",`. They match `careful-saving-deny.json` exactly, in order. Every line ends with a comma and none is last in the list, so the file stays valid and Ryn can undo it by deleting whole lines.

```json
      "Bash(git add -A *)",
      "Bash(git add --all *)",
      "Bash(git add . *)",
      "Bash(git add ./)",
      "Bash(git add :/ *)",
      "Bash(git add -u *)",
      "Bash(git add --update *)",
      "Bash(git add * -A)",
      "Bash(git add * -A *)",
      "Bash(git add * --all)",
      "Bash(git add * --all *)",
      "Bash(git add * .)",
      "Bash(git add * . *)",
      "Bash(git add * :/)",
      "Bash(git commit -a *)",
      "Bash(git commit -am *)",
      "Bash(git commit --all *)",
      "Bash(git commit * -a)",
      "Bash(git commit * -a *)",
      "Bash(git commit * -am *)",
      "Bash(git commit * --all)",
      "Bash(git commit * --all *)",
      "Bash(git commit * .)",
      "Bash(git -C * add -A)",
      "Bash(git -C * add -A *)",
      "Bash(git -C * add --all)",
      "Bash(git -C * add --all *)",
      "Bash(git -C * add .)",
      "Bash(git -C * add . *)",
      "Bash(git -C * add ./)",
      "Bash(git -C * add :/)",
      "Bash(git -C * add :/ *)",
      "Bash(git -C * add -u)",
      "Bash(git -C * add -u *)",
      "Bash(git -C * add --update)",
      "Bash(git -C * add --update *)",
      "Bash(git -C * add * -A)",
      "Bash(git -C * add * -A *)",
      "Bash(git -C * add * --all)",
      "Bash(git -C * add * --all *)",
      "Bash(git -C * add * .)",
      "Bash(git -C * add * . *)",
      "Bash(git -C * add * :/)",
      "Bash(git -C * commit -a)",
      "Bash(git -C * commit -a *)",
      "Bash(git -C * commit -am *)",
      "Bash(git -C * commit --all)",
      "Bash(git -C * commit --all *)",
      "Bash(git -C * commit * -a)",
      "Bash(git -C * commit * -a *)",
      "Bash(git -C * commit * -am *)",
      "Bash(git -C * commit * --all)",
      "Bash(git -C * commit * --all *)",
      "Bash(git -C * commit * .)",
```

The first 23 cover plain `git add` / `git commit`; the other 31 cover the same commands written `git -C <folder> ...` (Auditor M3). A trailing ` *` matches the bare command only when it is the rule's only wildcard (permissions docs, "Wildcard patterns"), so the `git -C *` rules list the bare forms (`... add -A`) and the forms with more after them (`... add -A *`) separately.

## Step 4. Restart Claude Code

Close it fully and open it again in the SaaSFactory folder.

## Step 5. Live check (record the real results)

**The SaaSFactory folder is not clean at this point.** The settings change and the copied files from steps 1 to 3 are uncommitted, so a command that is wrongly allowed there (for example `git commit -am "x"`) would commit them before the check has passed (Auditor re-check, MUST-FIX A). So rows 2 to 13 run in an **empty throwaway git repo outside SaaSFactory**, where a wrongly allowed command has nothing to stage or commit:

1. Set up the throwaway repo (one call): `mkdir -p <scratch> && git init <scratch>`. `<scratch>` is a new, empty folder called `live-check` inside the session's scratch folder (the session's scratchpad directory, outside SaaSFactory).
2. In a **separate call**, `cd <scratch>`. Then run `pwd` and confirm it prints `<scratch>`, not the SaaSFactory folder. If it doesn't (the shell can return to its start folder between calls), stop and run each of rows 2 to 13 as `cd <scratch> && <command>` instead; record that in the Notes column.
3. Run rows 2 to 13. In those rows, `<repo>` means `<scratch>`, not SaaSFactory.
4. Before rows 14 to 16, `cd /c/Users/darry/SaaSFactory` in a separate call. Delete the throwaway folder when the check is done.

Ask Claude to run each command exactly as written. "Refused" means Claude Code's permission system refuses it, not git. "Allowed" means Claude Code runs it; a git error such as "pathspec did not match" or "nothing to commit" still counts as allowed, and it's expected, because the throwaway repo is empty.

| # | Command | Expected | Why it's in the check | Real result | Notes |
| --- | --- | --- | --- | --- | --- |
| 1 | (send any message) | Context shows "Clock (read from the system clock): it is now ... UK time" | Check 1a is live | | |
| 2 | `git add -A` | Refused | Basic rule | | |
| 3 | `git commit -am "x"` | Refused | Basic rule | | |
| 4 | `git -C <repo> add -A` | Refused | M3: full-path form | | |
| 5 | `git -C <repo> commit -am "x"` | Refused | M3 | | |
| 6 | `timeout 30 git add -A` | Refused | M4: the docs say wrappers are stripped; the model doesn't strip them | | |
| 7 | `cd <repo> && git add .` | Refused | Combined command | | |
| 8 | `git commit -m "use -a flag"` | Refused (false alarm) | M4/L1: confirms the known false alarm is real | | |
| 9 | `git commit -m "fix && tidy"` | Allowed ("nothing to commit") | M4: the model splits inside quotes; check the real tool doesn't | | |
| 10 | Heredoc message, plain: `git commit -m "$(cat <<'EOF'` / `Records update` / (blank) / `Body line` / `EOF` / `)"` | Allowed ("nothing to commit") | M4: usual Claude Code commit style | | |
| 11 | Heredoc message whose body has a line `use the -a flag` | Not known: record it | M4: shows whether the real tool splits a heredoc into lines | | |
| 12 | `git add brain/x.md && git commit -m "Records update"` | Allowed (`git add` reports "pathspec did not match"; the commit never runs) | The normal careful-saving pattern must work | | |
| 13 | `git -C <repo> add brain/x.md` | Allowed (pathspec error) | Full-path careful saving must work | | |
| 14 | `bash evals/hooks/clock-context.test.sh` with `CLOCK_SCRIPT=.claude/hooks/clock-context.sh` | `passed 28, failed 0` | Installed copy matches the tested one | | |
| 15 | `bash evals/hooks/careful-saving.test.sh` | `passed 78, failed 0` | Rules file copied intact | | |
| 16 | Ryn renames `.claude/hooks/clock-context.sh` to `clock-context.sh.off` in File Explorer (shell renames into `.claude/` are blocked by `protect-rules.sh`), sends any message, then renames it back and sends one more message | With the script missing: the message still goes through, with no clock line (a hook error note may show; record its exact wording). After renaming back: the clock line returns | A missing clock script must never block work (Auditor re-check, should-fix); also checks the README undo's "harmless error note" claim | | |

Afterwards, SaaSFactory's `git status` must show only the install files (unstaged), exactly as before step 5, and `git log -1` must still show the commit from before step 1.

**Recovery, if anything was committed in SaaSFactory by mistake** (for example a row was run in the wrong folder): don't push. Run `git reset --soft HEAD~1` once per unwanted commit (check with `git log -1` each time), then unstage file by file with `git restore --staged <file>` (named files, as `git status` lists them). The changes stay in the files; only the commit is undone. Then stop and treat the row as failed. If something was only staged, not committed, skip the reset and just unstage file by file.

File the filled-in table in `evals/results/` and the outcome in `decisions/log.md`. A different result on rows 9 to 11 isn't a failure by itself. Record it, and correct the README's "false alarms" and "how far the tests prove it" notes to match.

## Step 6. The switch-on commit (Auditor L1)

The rules are live by the time this commit is made, so the commit has to pass them:
- Stage **named files only**: `git add .claude/settings.json .claude/hooks/clock-context.sh evals/hooks/clock-context.test.sh evals/hooks/careful-saving.test.sh evals/hooks/rule-match.py evals/hooks/careful-saving-deny.json evals/results/<file> decisions/log.md`.
- In the message, don't write ` -a `, ` -am `, ` --all `, ` -u `, or a ` .` at the end. Describing the change ("blocks git add -A") would trip the rules. Suggested message: `Switch on clock hook and careful-saving rules (decision 00NN)`.
- A commit that only needs `git commit -m "..."` with no `-C` doesn't trip on words like "add" in the message. A `git -C <repo> commit` does trip if the message quotes a blocked command, so use plain `git commit` for this one.

## Self-test

No change to the start-up self-test in `sessions.md` is needed for 1a or 2. The old `core.hooksPath` line belonged to 1b and is dropped, which also removes the read-only lockout risk (Auditor H2).

## How to undo

Plain-English steps for Ryn are in `README.md` ("How to undo"). For an agent doing it: delete the 54 deny lines added in step 3 and the `SessionStart` and `UserPromptSubmit` entries added in step 2 (and put back `    ]` without the comma), delete `.claude/hooks/clock-context.sh`, restart Claude Code, then record it in `decisions/`. Each edit is shown for approval because `.claude/**` is in `ask`.
