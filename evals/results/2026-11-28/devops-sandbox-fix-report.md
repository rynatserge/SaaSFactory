# DevOps report: sandbox tooling fix

Filed word for word by the Chief of Staff, 2026-11-28 22:55 (UK). Maker report, not yet independently checked. Responds to `decisions/reviews/2026-11-28-auditor-sandbox-tooling-check.md`.

---

DEVOPS REPORT: sandbox tooling fix (Auditor check of 2026-11-28 21:18). Wrapped up as you asked. Everything is in the working tree. Nothing is committed, pushed, reset or checked out in the repo. I have not marked anything as independently checked.

## Results
- **Test counts before (HEAD tools):** 70 passed, 0 failed (sandbox tool) and 27 passed, 0 failed (transcript check).
- **After the fix:** 124 passed, 0 failed and 87 passed, 0 failed. I ran these in a scratch clone with the working-tree changes committed, because the sandbox tool exports HEAD only.
- **New tests against the old (HEAD) tools:** 71 passed, 51 failed (sandbox tool, run before 2 tests were added) and 36 passed, 51 failed (transcript check). This is the test-first proof; I wrote the new tests before finishing the tool changes.
- **In the main repo the tests fail until you commit the changes.** The sandbox test exports HEAD, which still holds the run notes; its scan of that export refuses it with exit 4. The pre-flight also flags the uncommitted `evals/` changes. Both should pass once you commit with a neutral message.

## Files changed
- Tools:
  - `C:\Users\darry\SaaSFactory\evals\tools\make-taker-sandbox.sh` (rewritten)
  - `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.sh` (now a wrapper)
  - `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.py` (new: the check's logic)
  - `C:\Users\darry\SaaSFactory\evals\tools\suite-words.txt` (new: the one shared word list)
  - `C:\Users\darry\SaaSFactory\evals\tools\sandbox-allow.txt` (new: rule files allowed to name the suite, with an optional section limit)
- Tests:
  - `C:\Users\darry\SaaSFactory\evals\tools\make-taker-sandbox.test.sh`
  - `C:\Users\darry\SaaSFactory\evals\tools\check-taker-transcript.test.sh`
- `C:\Users\darry\SaaSFactory\evals\README.md`: the procedure is rewritten, and the README now states only what the tools do. L3 is listed as open.
- Step 6 moves and L2:
  - `C:\Users\darry\SaaSFactory\departments\product-engineering\dependency-check.md`:
    - line 3 reworded;
    - rows 8 and 9 neutral;
    - item 1 is now "The team must pass its behaviour checks first";
    - gaps 7 and 8 removed;
    - "fail if" reworded.
  - `C:\Users\darry\SaaSFactory\departments\product-engineering\factory-readiness.md`:
    - the three run rows are removed;
    - one neutral row with the new counts, marked "Maker-checked only, Auditor re-check pending";
    - the "Proven team" checklist is unchanged.
  - `C:\Users\darry\SaaSFactory\departments\product-engineering\improvement-log.md`: 3 new rows at the bottom:
    - the substance moved out of the two files above;
    - this fix (maker-checked only);
    - rule friction.
  - `C:\Users\darry\SaaSFactory\brain\running-costs.md` line 14: "the test suite" is now "batches of agent checks", so the spend rule is no longer redacted (M5).

## Fixed and proven by a break (each break caught by at least one failing test)
I broke one thing at a time in its own scratch clone and ran the matching test file. Each cell shows how many tests failed.

| Break | Fails |
| --- | --- |
| S01 pre-flight window 5 → 2 commits | 1 |
| S02 branch name not checked | 2 |
| S03 "trap" removed from the shared list | 4 sandbox, 1 transcript |
| S04 case-ID patterns not loaded | 2 |
| S05 heading removes only its own line | 6 |
| S06 level-1 heading no longer removes the file | 2 |
| S07 a hit removes its line, not its paragraph | 5 |
| S08 HTML comments not treated as one block | 1 |
| S11 code fences ignored | 2 |
| S12 heading-only words ("tests") off | 5 |
| S13 non-.md record files not redacted | 13 |
| S14 file and folder names not redacted | 12 |
| S15 whole-sandbox scan off | 5 |
| S16 allow-list section limits ignored | 1 |
| S17 hinting parent folder name allowed | 3 |
| S18 no fresh folder per sandbox | 9 |
| S19 L1 paths compared in mixed forms | 2 |
| S20 removed lines not listed | 1 |
| S21 reviews not left out | 3 |
| S22 evals/ not removed | 1 |
| S23 case-sensitive matching | 22 |
| S24 pre-flight reads its input once (a real bug I found and fixed: case IDs were never matched) | 1 |
| C01 tool-result leak check off | 2 |
| C03 Bash need not cd into the sandbox | 4 |
| C04 git allowed | 1 |
| C05 relative and ~ paths count as inside | 1 |
| C06 other attachments not scanned | 4 |
| C07 later messages not scanned | 1 |
| C08 plain test/case not flagged in prompts | 2 |
| C09 ".." not resolved | 1 |
| C10 ".." allowed in Bash | 2 |
| C11 unknown tools allowed | 2 |
| C12 git context not checked | 20 |
| C13 checker keeps its own word list (M3) | 19 |
| C14 sandbox-line exemption removed | 1 |
| C15 Claude Code's listings scanned | 1 |
| C16 always exit 0 | 72 |
| C17 no folder boundary on the sandbox prefix | 1 |
| C18 absolute paths allowed in Bash | 2 |
| C19 ~ and $HOME allowed in Bash | 1 |

## Fixed, not yet re-broken (follow-up job: re-run these three breaks)
- **S09 (setext headings) and S10 (bold pseudo-headings):** 0 fails at first. The fixture had no blank line under the heading, so paragraph removal hid the break. I fixed the fixture and the final run passes, but I have not re-run the breaks.
- **C02 (Grep or Glob with no path allowed):** 0 fails at first. The break crashed the check, and a crash exited 1, which looked like "contaminated". I made any crash exit 2. That change exposed a second hidden crash: printing a Unicode dash on the Windows console. I fixed that too, and the final run passes 87/0. The C02 break has not been re-run.
- **The other breaks ran before these two checker fixes.** Re-running the whole break table is the cleanest proof.

## Where I departed from the Auditor's wording (for the re-check)
- **H2:** the allow-list of the sandbox path is in place. `--sandbox` is now required.
- **M6, "scan every attachment":** I skip Claude Code's own tool definitions and its skill, agent, tool and MCP listings, and the API request records that repeat the system prompt and messages. I checked against real transcripts: those parts use "clarify" and "evaluate", so every honest run would be flagged. Every other attachment, including any new type, is scanned. A line is allowed only if it is word for word a line from the sandbox.
- **M1:** a matching level-1 title removes the whole file. Today that removes decision 0013 from every redacted sandbox.
- **M5:** every removed line is printed to stderr, and README step 2 tells the Chief of Staff to check that list against the case's "Source rule".

## Not done
- **L3:** the transcript check is still a manual step, and headless takers are still untested. Both are listed as open in the README.
- **Calibration against real transcripts was partial.** Auto mode denied one bulk scan of all session transcripts, so I didn't try again.
- **Speed:** the test files take about 4-5 minutes each on this laptop.

## Rule friction (in the improvement log)
- The prompt check now flags plain "test" and "case", so setup texts for QA or Builder cases must be worded without them.
- The block-secrets hook blocked a shell edit whose text contained `answer.key`, and the protect-rules hook blocked several of my read-only commands that named the settings folder next to a redirect.
- Another session committed in the same checkout while I worked (HEAD moved from dbeed73 to b05674b). My files were not affected, but please commit only these named paths: the 9 modified files plus the 3 new files under `evals/tools/`.

Scratch work, including the break clones, results and the clean clone, is under `C:\Users\darry\AppData\Local\Temp\claude\75b438949f437306\279300ea-4616-423f-998a-d4e6468f9948\scratchpad\`. Break results are in the `brk\` folder there.

---

Chief of Staff note: the "other session" commits during the run were this lead session's own record commits (decisions 0031, 0032, logs).
