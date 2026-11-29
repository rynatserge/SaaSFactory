# Auditor check: proposed clock and careful-saving checks (0034)

Filed word for word by the Chief of Staff, 2026-11-29 08:22 (UK). The Auditor cannot write files. Report received 08:22. Subject: `departments/product-engineering/proposed-checks/` at fd3077a. (A harness line in front of the report, noting that the text mentions settings and permission rules, is left out. It was not the Auditor's words.)

---

**Auditor check: proposed clock and careful-saving checks (HEAD fd3077a, decision 0034)**

**Verdict: ready with changes.** The clock hook (1a) is ready. The careful-saving rules (2) are ready once two small additions are made. The commit clock check (1b), with its no-verify rules and the install step, is **not ready**. If Ash wants something in front of Ryn today, show him 1a and 2, and hold 1b back.

**For the CEO, in one line:** The clock reminder and the "save only named files" guard work and are safe to switch on, but the "no future times" commit check would have wrongly blocked about 9 of the last 74 saves, so it needs narrowing before it goes live.

**Test counts (re-run by me, all exit 0, same as DevOps's claims):**
- `clock-context.test.sh`: 25 passed, 0 failed
- `pre-commit-clock.test.sh`: 29 passed, 0 failed
- `careful-saving.test.sh`: 49 passed, 0 failed (8 of these record known gaps)
- `no-verify.test.sh`: 14 passed, 0 failed (2 of these record known gaps)
- Total 117. `git status` stayed clean.

---

### HIGH

**H1. The commit clock check (1b) blocks a lot of legitimate saves, and agents have no way round it.**
- **What I did:** I copied the repo to a scratch folder and replayed the last 74 commits that touched Markdown. Each one went through `pre-commit-clock.sh` with the clock set to that commit's real time.
- **Result:** 13 would have been refused. About 4 are genuine catches:
  - `d241949`: wrote 15:12 at 15:09
  - `ddc9118`: "about 15:55" written at 15:50
  - `205f608` and `d9e06cd`: end times written ahead
- **The other 9 are false alarms on legitimate content:**
  - Eval replies recorded word for word, which mention an SMS "sending window 09:00 to 19:00" (`4536697`, `27fad7d`, `92d8b1e`, `bfb0d2c`).
  - Improvement-log rows dated today that quote last night's times, 20:57 and 21:30 (`f7afe1e`, `99869df`).
  - The improvement-log row that quotes the old 14:25 mistake (`0143617`).
  - "Tonight's plan ... 23:00" in the decision log (`e8cd044`).
  - The check's own `README.md` (fd3077a), which uses "13:33 when it is 13:37" as an example 3 lines below `2026-11-29`.
- **Scratch tests of my own were also refused:**
  - "Session ends at 17:00" in a dated handover note
  - "Friday wrap with Ryn at 16:30"
  - "Will check back at 12:00"
  - "elapsed 12:30"
- **Why it matters:**
  - The README's own rule is "a false alarm is worse than a small miss", and this is roughly 2 false alarms for every real catch.
  - The no-verify rules mean the only way through is to reword the file. For eval replies, which are filed word for word, rewording damages the evidence.
- **Fix:**
  - Only check lines shaped like a record: a date followed straight by a time (`2026-11-29 08:05`), the `Started / ended:` field, and the time column in `decisions/log.md`, `active.md` and story logs.
  - Leave out `evals/results/**`.
  - Use this replay (no false alarms over the last 100 commits) as the pass test before showing it to Ryn.

**H2. The install and self-test plan breaks any fresh clone or new device, and leaves the check off in cloud sessions.**
- `core.hooksPath` is a setting on each copy of the repo; it is not saved in the repo. `sessions.md` line 18 says cloud sessions exist.
- In every fresh copy, the setting is empty, and the new rules stop agents setting it.
- The proposed self-test line ("must print `.githooks`") would then fail every time. `sessions.md` line 19 says that if the self-test fails, the session works read-only. That locks the team out of normal work until Ryn types a git command.
- The repo has `core.filemode=false`, so a `.githooks/pre-commit` created with the Write tool goes in as non-executable. On Linux, git skips a non-executable hook, so in cloud sessions the check would silently not run.
- **Fix:**
  - Commit the hook as executable (`git update-index --chmod=+x .githooks/pre-commit`).
  - Have the protected SessionStart hook set `core.hooksPath` itself. Hooks are not subject to permission rules, so the agent never needs to.
  - Then the self-test can check for it without causing read-only lockouts.

### MEDIUM

**M1. The install order in `settings-change.md` step 3 contradicts itself.**
- It says to run it "once per device, after step 2", and then "Do this **before** the step 2a rules take effect".
- Once step 2a is in place, `Bash(git config core.hooksPath *)` blocks the Chief of Staff from doing step 3.
- **Fix:** make it step 1. Better still, use the H2 fix.

**M2. Anyone can edit the commit-check file, so the "can't skip it" claim doesn't hold.**
- `.githooks/pre-commit` is not in the `ask` list and not covered by `protect-rules.sh`. An agent stuck on a false alarm can edit or delete it with the Edit or Write tool.
- Other ways round it, all ALLOWED in the model:
  - `git commit -nm "x"` (recorded as a gap in the test but missing from the README)
  - `git commit --no-verif -m x` (git accepts shortened long options)
  - `git config core.hookspath ...` and `git -c core.hookspath=...` (git setting names ignore case; the rules don't)
  - `git config unset core.hooksPath` and `git config set ...` (newer git syntax)
  - `git config --unset-all core.hooksPath`
  - `GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=core.hooksPath ... git commit`
- **Fix:** add `Edit(./.githooks/**)` and `Write(./.githooks/**)` to `ask`. Either add the case and new-syntax variants or say plainly that these rules only nudge. The GitHub copy of the check is the real backstop and should be a condition of switching 1b on.

**M3. `git -C <path> ...` is a common agent form and isn't covered.**
- These are listed as gaps (`git -C . add -A`, `git -C . commit --no-verify`). But this environment resets the working folder between calls and tells agents to use absolute paths, so `git -C /c/Users/darry/SaaSFactory add -A` is something an agent would actually type.
- **Fix:** add `Bash(git -C * add -A*)`, `Bash(git -C * add . *)`, `Bash(git -C * add .)`, `Bash(git -C * commit -a*)`, `Bash(git -C * commit * -a *)`, `Bash(git -C * commit *--no-verify*)` and the like. A `*` in the middle of a rule is documented. Test them in the same suite.

**M4. `rule-match.py` copies the documented matching well enough for simple one-line commands, but not in general.** Where it differs from the permissions docs:
- It splits on `&&`, `;`, `|` and newlines even inside quotes. For example, `-m "fix && tidy"` gets split, and so does a multi-line or heredoc commit message, which is the usual Claude Code commit style.
- It doesn't strip the wrappers the docs list (`timeout`, `nice`, `nohup`, `command`, bare `xargs`). The real matcher does, so the real tool blocks more than the model says.
- It doesn't look inside `$(...)` or subshells, which the docs say deny rules apply to.

So passing tests based on the model are not proof. The live check in step 4 only tries 3 commands. **Fix:** extend step 4 with these:
- a false alarm (`git commit -m "use -a flag"`)
- a heredoc message
- `timeout 30 git add -A`
- `git -C <repo> add -A`
- `git add brain/x.md && git commit -m "Records update"` (must be allowed)

Record the real results.

### LOW

- **L1. Expected false alarms from the save rules.** These were confirmed refused in the model: `-m "Records update: sort -n fix"`, `-m "Body mentions --all of it"`, `-m "removed the -a and . shortcuts"`. The README documents this. It is low harm (the agent rewords), but the commit that switches these rules on is likely to mention "-a" in its message. Add a note to the step 4 instructions.
- **L2. The clock hook adds about 1.4 to 1.8 seconds to every CEO message.** I measured 1.8 s. The docs say "keep these hooks fast". It is acceptable but noticeable. Possible fix: run the 7-day `find` tidy-up only on SessionStart.
- **L3. The undo is harder to read than it needs to be.** It says Ryn must run `git config --unset core.hooksPath`. Simply deleting `.githooks/pre-commit` switches 1b off with no Ryn action (which is also why M2 matters). Ryn is non-technical, so the undo should give him exact steps (for example, typing `! git config --unset core.hooksPath` in Claude Code). I have not confirmed whether `!` commands bypass deny rules; Security or DevOps should confirm.
- **L4. The self-test must use the `--get` form.** `git config core.hooksPath`, the read form without `--get`, is DENIED by `Bash(git config core.hooksPath *)` because a trailing ` *` also matches the bare command. The proposed line uses `--get`, which is correctly ALLOWED. Note this so nobody "simplifies" it.
- **L5. The time-zone claim is accurate but incomplete.** On this laptop, plain `date` with no `TZ` gives the right summer time: 2026-07-01 12:00 UTC shows 13:00, though the label reads "GMTST". So the "run `date`" advice is safe. Only `TZ=Europe/London` is broken. The hook's rule `GMT0BST,M3.5.0/1,M10.5.0/2` is correct. I checked:
  - 2026-03-29: 00:59 UTC gives 00:59 GMT, and 01:00 UTC gives 02:00 BST
  - 2026-10-25: 00:59 UTC gives 01:59 BST, and 01:00 UTC gives 01:00 GMT
  - 2027-03-28 01:00 UTC gives 02:00 BST

### Points confirmed OK

- **Hook format matches the current hooks docs.**
  - Input: `session_id`, `hook_event_name`, and `source` (SessionStart only). Output: `hookSpecificOutput.additionalContext`.
  - The script always exits 0. A UserPromptSubmit timeout drops the hook's output but the prompt still goes through, so it cannot block Ryn.
  - The output parsed as valid JSON. A prompt containing `"session_id":"../../evil"` could not override the real fields, because the quotes arrive escaped.
- **`settings-change.md` matches the tested files exactly.**
  - Its 33 rules equal `careful-saving-deny.json` + `no-verify-deny.json`, in order, with no duplicates.
  - Merged into the current `.claude/settings.json` (read with the Read tool), the result is valid JSON: 56 deny entries, hook events PreToolUse, SessionStart and UserPromptSubmit. Doing the literal text insertion as described also parses.
- No existing hooks in `.git/hooks` would be displaced by setting `core.hooksPath`, and it is not set today.

### Over-building

- Check 2 is proportionate: the problem happened twice and the fix is one rules file.
- 1a is proportionate.
- 1b is the over-built part. It is a 65-line text parser with a list of exceptions, a 10-rule anti-bypass layer full of holes, and a per-device install step. It is aimed at errors Ryn himself called "mostly a minute out". With 1a putting the real time in front of every message, 1b gives the least benefit for the most process.
- **Recommendation:** ship 1a and 2. Park 1b, or rebuild it to the narrow record-only form in H1 and put it in GitHub Actions only, where the install-order, bypass and cloud-session problems (H2, M1, M2) disappear.
- I couldn't find a freeze entry in `decisions/log.md`. I took the freeze from your brief.

### Rule friction for the improvement log

- The existing `Bash(rm -rf:*)` deny rule also blocks clearing up scratch folders outside the repo. That is harmless but recurring friction.
- DevOps's note that `protect-rules.sh` blocks read-only commands that mention `.claude/` stands.

### What I sampled

- **Read:** all 13 files in the proposed-checks folder, `.claude/settings.json`, the 0034 log entry, and lines 18-19 of `sessions.md`.
- **Ran:** all 4 test files; 31 of my own commands through `rule-match.py`; 11 of my own pre-commit cases; the replay of 74 historical commits; 6 clock-change instants; a JSON validity check; a prompt-injection test; and timing.
- **Fetched:** code.claude.com/docs/en/hooks.md and permissions.md.

Scratch work is in `C:\Users\darry\AppData\Local\Temp\claude\75b438949f437306\279300ea-4616-423f-998a-d4e6468f9948\scratchpad` (replay clone in `replay\`, docs in `docs\`). Nothing in the repo was changed.

**Key paths:**
- `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\pre-commit-clock.sh`
- `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\settings-change.md`
- `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\no-verify-deny.json`
- `C:\Users\darry\SaaSFactory\departments\product-engineering\proposed-checks\rule-match.py`
- `C:\Users\darry\SaaSFactory\departments\office-of-ceo\sessions.md`

HELP REQUEST
- To: Security / DevOps (via Chief of Staff)
- Need: confirmation of whether a command Ryn types with the `!` prefix in Claude Code is subject to `permissions.deny`, and whether Claude Code reloads `settings.json` live during a session. Both decide the safe install order and the undo steps (M1, L3).
- Why not guessed: neither is stated in the sections of the permissions and hooks docs I read.

---

## Help request answer (Claude Code specialist, received 08:24, summarised by the Chief of Staff)

1. **`!` commands and deny rules:** the docs don't say. They say `!` commands need no approval and run outside the sandbox. The specialist's inference (unverified) is that deny rules and PreToolUse hooks don't apply to them, because they aren't tool calls from Claude. Check it live with a harmless command before relying on it. Source: code.claude.com/docs/en/interactive-mode.md ("Shell mode with `!` prefix").
2. **Live reload:** yes. Claude Code watches the settings files and applies edits to `permissions` and `hooks` in a running session without a restart. There is no reload command; `/status` shows which settings files loaded. Source: code.claude.com/docs/en/settings.md ("When edits take effect").

Consequence: a settings change goes live the moment it is saved, so install order matters and the live check must happen straight after.
