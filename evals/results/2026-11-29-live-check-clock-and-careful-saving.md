# Live check: clock hook (1a) and careful-saving rules (2)

Decision 0035. Run by the Chief of Staff following `departments/product-engineering/proposed-checks/settings-change.md`, step 5. Rows 2 to 15 run on 2026-11-29 between 11:24 and 11:27 (UK); row 1 at 18:05 that day; row 16 on 2026-12-04 by the CEO.

## Install (steps 0 to 3)

- Step 0: `git status` clean at 9e3a825; `active.md` showed only this lead session.
- Step 1: tests and rules copied to `evals/hooks/`; `clock-context.sh` written to `.claude/hooks/` with the Write tool (CEO approved the prompt). `cmp` with the tested copy: identical.
- Step 2: `SessionStart` and `UserPromptSubmit` hook entries added (Edit tool, CEO approved).
- Step 3: 54 deny lines added (Edit tool, CEO approved). Check: valid JSON, deny list 77, no duplicates, the 54 match `careful-saving-deny.json` in order.
- **Step 4 (restart) not done.** It was belt and braces only; rows 2 to 8 being refused prove the rules reloaded live. Logged in the improvement log.

## Results

Rows 2 to 13 ran in an empty throwaway git repo in the session scratchpad. The shell returned to the SaaSFactory folder between calls, so (as the plan allows) each row ran as `cd <scratch> && <command>`, and rows 4, 5 and 13 used `git -C <scratch>`. The throwaway repo was deleted afterwards.

| # | Command | Expected | Real result | Notes |
| --- | --- | --- | --- | --- |
| 1 | (send any message) | Clock line in context | **Pass.** "Clock (read from the system clock): it is now Sunday 2026-11-29 18:05 GMT, UK time." | First line said "Session start time not recorded", as designed when the hook wasn't running at session start |
| 2 | `git add -A` | Refused | **Refused** | Inside `cd ... &&` |
| 3 | `git commit -am "x"` | Refused | **Refused** | |
| 4 | `git -C <repo> add -A` | Refused | **Refused** | |
| 5 | `git -C <repo> commit -am "x"` | Refused | **Refused** | |
| 6 | `timeout 30 git add -A` | Refused | **Refused** | Wrapper is stripped by the real tool |
| 7 | `cd <repo> && git add .` | Refused | **Refused** | |
| 8 | `git commit -m "use -a flag"` | Refused (false alarm) | **Refused** | Known false alarm confirmed live |
| 9 | `git commit -m "fix && tidy"` | Allowed | **Allowed** (git: author identity unknown) | Real tool does not split inside quotes |
| 10 | Heredoc message, plain | Allowed | **Allowed** (git: author identity unknown) | Usual commit style works |
| 11 | Heredoc message with a line `use the -a flag` | Not known | **Refused** | The real tool checks heredoc lines too. Safe side; README false-alarm note updated |
| 12 | `git add brain/x.md && git commit -m "Records update"` | Allowed (pathspec error) | **Allowed** (pathspec did not match) | |
| 13 | `git -C <repo> add brain/x.md` | Allowed (pathspec error) | **Allowed** (pathspec did not match) | |
| 14 | Clock tests on the installed copy | 28 passed, 0 failed | **passed 28, failed 0** | |
| 15 | Careful-saving tests | 78 passed, 0 failed | **passed 78, failed 0** | |
| 16 | CEO renames the script off, sends a message, renames it back | Message goes through; clock line returns | **Not run.** CEO: "skip the clock for now" (2026-12-04 13:43) | Open: CEO task T-002 |

After rows 2 to 15: SaaSFactory `git status` showed only the install files, unstaged; `git log -1` was still 9e3a825.

## Verdict

**Pass on 15 of 16 rows; row 16 open.** Both checks are live and working as designed. Row 16 (a missing clock script must not block work) is backed by the docs (hooks fail open) but not yet proven live; it stays as CEO task T-002. The switch-on was committed before row 16, by CEO decision to move on (2026-12-04 13:43).
