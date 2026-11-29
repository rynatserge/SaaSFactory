# Auditor re-check: proposed checks 1a and 2

Filed by the Chief of Staff, 2026-11-29 08:36 (UK). Report received 08:36. Subject: `departments/product-engineering/proposed-checks/` at 24332ed. The verdict, the must-fix items and the CEO line are word for word; the evidence is condensed. The full report is in the session transcript.

---

**Verdict: ready to show the CEO.** Two small wording fixes to `settings-change.md` must be made before anyone applies the change. Neither is a reason to hold back the CEO briefing.

**For the CEO, in one line:** The clock reminder and the "save only named files" guard pass every test and are safe to switch on, and you can undo either one with File Explorer and Notepad, without any technical commands.

**Test counts (re-run by me):** `clock-context.test.sh` 28 passed, 0 failed; `careful-saving.test.sh` 78 passed, 0 failed. `git status` clean.

**M3 and L2:** done properly.
- M3: 31 `git -C *` rules. Nine of my own commands through the model:
  - Refused, correctly: a `-c` setting in the middle.
  - Allowed, correctly: the named-file pattern and read-only commands.
  - Refused, false alarms already documented: messages quoting "-a" or "add -u".
  - Allowed, known gaps: `-Av` and `-qam`.
- L2: about 1.3 s per message and 1.7 s at session start.

**`settings-change.md`:**
- Merge gives valid JSON (deny list goes from 23 to 77, no duplicates; hooks PreToolUse, SessionStart, UserPromptSubmit). The 54 lines match `careful-saving-deny.json` in order.
- The Notepad undo parses and gives back 23. No other line starts with the three prefixes.
- 1b clearly parked; the H2 lockout risk is gone.

**MUST-FIX A (Medium): the live-check safety claim is false.** Step 5 says "`git status` is clean, so a command that is wrongly allowed has nothing to stage or commit". By step 5 that isn't true: the settings change and new files are uncommitted. A wrongly allowed `commit -am` would commit them with the message "x" before the check has passed. Fix: run rows 2 to 13 inside an empty throwaway git repo in the scratch folder (`cd` there in a separate call first). Or correct the precondition and add a recovery step (`git reset --soft HEAD~1`).

**MUST-FIX B (Low): stale text in the install-order intro.** It still says live reload is "not confirmed". The help-request answer confirmed it. The rules are live from the moment step 3 is saved.

**Should-fix:** add a live-check row confirming that a missing clock script does no harm. Rename the installed script, send a message, confirm it goes through, then put the script back.

**Note:** `protect-rules.sh` blocks any shell command that mentions the protected folder and contains `>`. Don't add output redirects to the step 6 or row 14 commands.

**README undo:** doable without git (ask Ash; delete one file in File Explorer; delete lines with three stated prefixes in Notepad). Minor points:
- Ryn may see a hook error note after deleting the script. It is said to be harmless but hasn't been checked live.
- Add "(after the spaces)" to the "starts with" instruction.

**Improvement log:** the hook's `>` blocking is recurring friction for checkers (same point DevOps raised).

Repo unchanged by the Auditor.
