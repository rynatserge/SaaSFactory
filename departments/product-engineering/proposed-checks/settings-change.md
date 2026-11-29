# Settings change for the clock and careful-saving checks

**Not applied.** Apply only after (1) the Auditor has checked this folder and (2) the CEO's approval is recorded in `decisions/`. The Chief of Staff applies it with the Edit and Write tools, so each change is shown for approval (the `protect-rules.sh` hook blocks shell copies into `.claude/`, by design).

## Step 1. Copy the scripts into place

| From (this folder) | To |
| --- | --- |
| `clock-context.sh` | `.claude/hooks/clock-context.sh` |
| `pre-commit-clock.sh` | `.githooks/pre-commit` (same content; keep the first line `#!/usr/bin/env bash`) |
| `*.test.sh`, `rule-match.py`, `*-deny.json` | `evals/hooks/` (so the tests live with the factory's other tests). Update the `script=` / `rules=` paths at the top of each test, or run with `CLOCK_SCRIPT=`, `PRECOMMIT_SCRIPT=`, `RULES_FILE=` |

## Step 2. Add to `.claude/settings.json`

**2a. In `"permissions"` → `"deny"`**, add these lines after `"Bash(git filter-branch:*)",`:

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
      "Bash(git commit --no-verify *)",
      "Bash(git commit * --no-verify)",
      "Bash(git commit * --no-verify *)",
      "Bash(git commit -n *)",
      "Bash(git commit * -n)",
      "Bash(git commit * -n *)",
      "Bash(git -c core.hooksPath*)",
      "Bash(git config core.hooksPath *)",
      "Bash(git config --local core.hooksPath *)",
      "Bash(git config --unset core.hooksPath*)",
```

The first 23 are check 2 (`careful-saving-deny.json`); the last 10 stop an agent skipping check 1b (`no-verify-deny.json`). A trailing ` *` also matches the bare command, so `Bash(git add -A *)` covers plain `git add -A` (Claude Code permissions documentation, "Wildcard patterns").

**2b. In `"hooks"`**, add these two entries next to the existing `"PreToolUse"` entry (put a comma after the closing `]` of `"PreToolUse"`):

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

No matcher on `SessionStart`, so it runs for startup, resume, clear, compact and fork; the script handles each. The 10-second timeout is well above the measured run time (about 1.4 seconds on the Windows laptop, Git Bash). If it ever times out, the prompt still goes through, just without the time (documented behaviour).

## Step 3. Switch on the pre-commit check (once per device, after step 2)

Run in the SaaSFactory folder: `git config core.hooksPath .githooks`

Do this **before** the step 2a rules take effect, or have the CEO run it, because the new rules stop agents changing `core.hooksPath`. Add a line to the start-up self-test in `sessions.md`: `git config --get core.hooksPath` must print `.githooks`.

## Step 4. Prove it live (after a restart of Claude Code)

1. Send any message: the reply context should show "Clock (read from the system clock): it is now ... UK time".
2. Ask Claude to run `git add -A` and `git commit -am "x"`: both must be refused by a deny rule. Then `git add brain/sessions/active.md`: must be allowed.
3. Stage a Markdown line with today's date and a time 10 minutes ahead, then run `git commit -m "test"`: must be refused by the clock check. Unstage with `git restore --staged <file>`.
4. Run each test: `bash evals/hooks/<name>.test.sh`. All must pass.

Record the results in `evals/results/` and the decision in `decisions/log.md`.

## How to undo

Remove the lines added in step 2, delete `.claude/hooks/clock-context.sh` and `.githooks/pre-commit`, and have the CEO run `git config --unset core.hooksPath` on each device. See `README.md`.
