# Proposal: read-only checkers and automatic report filing (factory fix 5)

> **NOT LIVE.** Nothing here is switched on. No file in `.claude/agents/`, `.claude/hooks/` or `.claude/settings.json` has been changed. Built by DevOps & Release on 2026-12-04, from the whole-factory review (`audits/2026-11-28-whole-factory-review.md`): finding H5, the "file checkers' reports" row of the H2 table, and M5. It follows the same pattern as checks 1a and 2 (`proposed-checks/README.md`): tests first, then the scripts, each check broken on purpose to prove the tests catch it, and a live check after install.

Everything for this proposal is in `departments/product-engineering/proposed-checks/read-only-checkers/`.

## For Ryn (plain English)

**The problem.** Three of our agents are "checkers": the Reviewer, Auditor and Security. They check other agents' work, so they must not be able to change it. Today that's only a promise in their instructions. The Reviewer and Auditor have a command line, and a command line can change any file and publish it. And because checkers "can't write", Ash copies every checker report into our records by hand. Every verdict on the team's work passes through the hands of the agent whose work is being checked.

**The fix, in two parts.**
1. **A guard on the checkers.** Before a checker runs any command, a guard looks at it. Claude Code itself tells the guard which agent is asking, and agents can't fake that. The guard lets through only commands on a short list of safe, read-only ones: looking at changes and history, running the tests. Everything else is refused, including anything it doesn't recognise. The old guards work the other way round, looking for known bad words, and the Auditor showed they were easy to trick. Security keeps having no command line at all.
2. **Reports file themselves.** When a checker hands in its report, it's saved automatically, word for word, in the right folder. It gets a fingerprint, so if anyone edits it later, that can be detected. Ash no longer copies reports.

**What it costs.** Nothing. No new service. Checkers' commands take about half a second longer each, and every other agent's take about a quarter of a second longer.

**What I need from you.** One approval: the guard and the filing are settings and hooks, which only you can approve (Part B). The changes to the checkers' instruction files are the team's to make once the Auditor has checked them (Part A). They only make sense together, so the team will install both at once after your yes.

**Recommendation:** approve Part B after the Auditor has checked this folder.

---

## 1. What the Claude Code docs say (fetched 2026-12-04, Claude Code 2.1.333 on this laptop)

Sources: code.claude.com/docs/en/sub-agents, hooks, permissions and sandboxing.

| Fact | Why it matters here |
| --- | --- |
| An agent file's `tools` list is enforced: the agent gets only those tools. `disallowedTools` removes tools. | Real enforcement at the level of whole tools. It already keeps Write and Edit away from checkers. |
| A `disallowedTools` entry such as `Bash(git push *)` **removes the whole Bash tool**, not only that command. | Agent files can't express "Bash, but read-only". |
| Bash deny rules in `settings.json` apply to the main session **and every subagent**. They can't be scoped to one agent. | Denying `git push` in settings would also stop the Chief of Staff and DevOps pushing. Not usable. |
| `permissionMode` in an agent file **is ignored when the main session is in auto, acceptEdits or bypass mode**. Ryn's sessions run in auto mode. | Making a checker `plan` or `dontAsk` would silently do nothing. Not usable. |
| Hooks in an agent file's frontmatter need the folder to be trusted, don't run in `-p` (headless) sessions, and are **ignored for agents shipped in a plugin**. | The factory plugin (factory-readiness) would lose them. Not usable as the control. |
| The OS sandbox (real file-system write blocking) **doesn't run on native Windows**, only macOS, Linux and WSL2. | The strongest control isn't available on this laptop. Recorded as a later option. |
| Hooks in `settings.json` also run inside subagents. Tool-event input carries **`agent_type`**, which Claude Code sets (the agent's `name`; `plugin:name` for plugin agents). | A settings hook can tell which agent is calling, without trusting the agent. |
| A `PreToolUse` hook that exits 2 **blocks the call before permission rules are checked, in every permission mode**. | Real enforcement, including in auto mode. One caveat: a plugin "mod" could override it in a setup without managed settings. We have none, and installing one needs a Security report (standard 8). |
| On 2.1.271 and later, subagents deliver their report with the **`SubagentHandback`** tool. A `PostToolUse` hook matched on `SubagentHandback` gets the report as `tool_input.message`. `SubagentStop`'s `last_assistant_message` then holds only the closing text, not the report. | Filing must hook the handback, not only `SubagentStop`, or it would file the wrong text. |

## 2. Mechanism chosen

| Option | Verdict |
| --- | --- |
| Remove Bash from Reviewer and Auditor | Rejected. The Reviewer must run the tests itself (`reviewer.md`: "don't rely on the Builder's report") and record its verdict with `gh pr review`. The Auditor re-runs checks. Without a shell they would trust the maker's word. |
| Agent `tools` / `disallowedTools` | **Used** for the tool level (layer 1). Can't limit commands. |
| Settings deny rules | Rejected: they apply to every agent. |
| `permissionMode` | Rejected: ignored in auto mode. |
| Frontmatter hooks | Rejected: ignored for plugin agents; need trust; off in headless runs. |
| OS sandbox | Not available on native Windows. Revisit if the factory moves to WSL2 or CI runners. |
| **Settings `PreToolUse` hook keyed on `agent_type`, with an allow-list** | **Used** (layer 2). Works in every mode, in plugin form, and only for checkers. |

**Why the allow-list isn't the "words in the command" problem (H1).** `protect-rules.sh` and `block-secrets.sh` look for bad words and let everything else through. A trick spelling (`.en""v`, `cd .cla*e`) gets past them. This guard works the other way round:
- It reads the command the way the shell would (quotes, `&&`, `;`, `|`, redirections).
- It refuses outright anything that could hide or expand something: `$...`, backticks, `(...)`, unquoted wildcards, more than one line, background `&`, here-documents, variable assignments.
- It allows a part of a command only if the program and its options are on a read-only list.

So a trick spelling isn't "missed": it simply isn't on the list, and it's refused. It also fails closed: if Python is missing, or the guard crashes or can't read its input, a checker's call is refused. Other agents' calls go through.

## 3. Part A: agent-file changes (team route: test, then Auditor check, then a summary to Ryn)

Proposed copies in `read-only-checkers/agents/`, to replace the files in `.claude/agents/`:

| File | Change |
| --- | --- |
| `reviewer.md` | `disallowedTools: Write, Edit, NotebookEdit, PowerShell, Monitor, Agent`. New section "Your shell is read-only" (what's allowed, and to ask with a HELP REQUEST rather than look for another way round). The report opens with `File as: work/<pipeline-id>/reviews/review-<story>.md` (quick lane: `work/quick/reviews/`). Records its verdict with `gh pr review`. "Returned to the Chief of Staff for filing" removed. |
| `auditor.md` | Same `disallowedTools`. "Your shell is read-only" section, including re-running tests and probing hooks. `File as: audits/<date>-<topic>.md`. Checks a sample of filed reports' fingerprints with `--verify`. |
| `security.md` | Same `disallowedTools`, plus `Bash`, so it can't gain a shell by a later edit. `File as: work/<pipeline-id>/reviews/security-<item>.md`, or `decisions/reviews/<date>-security-<item>.md` for vetting third-party tools (standard 8). |
| `README.md` | The table says how "can't edit" is enforced, and that reports are filed automatically. |

Why `disallowedTools` when `tools` already leaves those tools out: it guards against a later edit adding a tool. It also guards against a `memory:` field, which the docs say adds Write and Edit. The test also fails if `memory`, `permissionMode`, `hooks`, `isolation` or `mcpServers` appear.

**Chief of Staff charter (`departments/office-of-ceo/chief-of-staff.md`, job 6; team-owned), proposed wording:**
> 6. **Checker reports file themselves.** Give every Reviewer, Security and Auditor brief a `File as:` line (the path in the agent's file). When the report comes back, check the session message that says where it was filed, open the file, and add the verdict to the story log, linking the file. Don't copy or retype reports. A report in `audits/inbox/` had no valid `File as:` line: move it with `git mv` and note that in the story log. If filing failed, the session says so; only then file it by hand, word for word, and log it in the improvement log.

Also: `audits/README.md` names `audits/inbox/`. Moving existing Auditor reports out of `decisions/reviews/` (M5) is left as a separate tidy-up.

## 4. Part B: settings and hook changes (need Ryn's approval)

### Files to copy

| From `read-only-checkers/` | To |
| --- | --- |
| `checker-readonly.sh`, `checker-readonly.py` | `.claude/hooks/` |
| `file-checker-report.sh`, `file-checker-report.py` | `.claude/hooks/` |
| `checker-readonly.test.sh`, `file-checker-report.test.sh`, `checker-agent-files.test.sh` | `evals/hooks/`. Run with `GUARD_SCRIPT=.claude/hooks/checker-readonly.sh`, `FILING_SCRIPT=.claude/hooks/file-checker-report.sh`, and `AGENTS_DIR=.claude/agents SETTINGS=.claude/settings.json HOOKS_DIR=.claude/hooks` |

### Lines to add to `.claude/settings.json` → `"hooks"`

These are exactly the entries in `read-only-checkers/settings-snippet.json`. Add the first block as a **second entry** in the existing `PreToolUse` array, after the existing `Bash|PowerShell` entry. Add `PostToolUse` and `SubagentStop` as new keys next to `PreToolUse`.

```json
      {
        "matcher": "Bash|PowerShell|Monitor|Write|Edit|MultiEdit|NotebookEdit|REPL",
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/checker-readonly.sh\"",
            "timeout": 10
          }
        ]
      }
```

```json
    "PostToolUse": [
      {
        "matcher": "SubagentHandback",
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/file-checker-report.sh\"",
            "timeout": 15
          }
        ]
      }
    ],
    "SubagentStop": [
      {
        "matcher": "^([A-Za-z0-9_.-]+:)?(reviewer|auditor|security)$",
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/file-checker-report.sh\"",
            "timeout": 15
          }
        ]
      }
    ]
```

- **No permission rules change.** The guard never says "allow", so it can't approve anything. An allowed call still meets every existing deny and ask rule and both existing hooks.
- **Matchers.**
  - The guard runs only on tools that can run commands or write. Read, Grep and Glob don't pay for it.
  - The filing hook runs on every handback but returns at once for non-checkers.
  - The `SubagentStop` matcher is anchored, so `reviewer-helper` doesn't match, and it accepts the plugin form `saasfactory:reviewer`, ready for the factory plugin.

### What the read-only list allows (Reviewer and Auditor)

- **git, read only:** `status diff log show blame grep ls-files ls-tree rev-parse cat-file shortlog describe merge-base rev-list show-ref for-each-ref` and similar.
  - Also `branch`, `tag`, `remote`, `stash` and `worktree`, but only in their listing forms (`git tag -l -d v1` is refused).
  - `config` only to read.
  - The only options allowed before the subcommand are `-C <folder>` and `--no-pager`.
  - Refused: `--output`, `--ext-diff`, `grep -O`, `-c`, `--git-dir`.
- **Tests and checks:**
  - `npm`/`pnpm`/`yarn` `test`, and `run` of a test, lint, type-check, check, e2e, a11y or audit script.
  - `npx --no-install` with `tsc --noEmit`, `vitest run`, `jest`, `eslint`, `prettier --check` or `playwright test`, and the same tools through `pnpm exec`. `npx` without `--no-install` is refused: with no terminal attached it downloads and runs a missing package without asking, which would be installing third-party code without a check (standard 8).
  - `npm audit`, `npm ls`.
  - Refused: install, publish, `--fix`, `--write`, `-u`/snapshot updates, output-file options and watch mode.
- **gh, read only:**
  - `pr view|diff|checks|list|status`, `run view|list`, `repo view`, `issue view|list`, `release`, `workflow`, `auth status`.
  - `gh api` without `-X`, `-f`, `-F` or `--input`.
  - **Reviewer only:** `gh pr review` with exactly one of `--approve`, `--request-changes` or `--comment`. This is the Reviewer's one GitHub write, by design: its verdict, made with the reviewer identity.
- **Factory checks:** `bash <file>.test.sh`, `bash -n <script>`, and `printf '...' | bash .claude/hooks/<hook>.sh` (probing a hook, as the Auditor did in H1). Also `python file-checker-report.py --verify <file>` (the fingerprint check), and no other Python.
- **Viewers:** `cat head tail wc ls grep rg find diff cmp sort jq date pwd echo printf sha256sum` and similar, with their write options refused (`find -exec/-delete`, `sort -o`, `rg --pre`, `date -s`).
- **Combining:** `&&`, `||`, `;` and `|` between allowed parts. Redirection only to `/dev/null`, and `2>&1`.
- **Secret files:** any argument that names a secret file (the same names as `block-secrets.sh`) is refused. The difference is that it's checked *after* quotes are decoded, so the H1 trick `cat .en""v` is caught for checkers. `printf` and `echo` are exempt, because they only print text, for example sample input fed to a hook.

### How filing works

- **When it fires.**
  - When a checker hands back its report, the hook reads the report from the handback.
  - If a checker ended without a handback, `SubagentStop` files its final message instead.
  - It never files twice for the same agent run.
- **Where it goes.**
  - The report's first 10 lines must contain `File as: <path>`, and the path must be one of that role's places:
    - Reviewer: `work/<ID>/reviews/review-<slug>.md`
    - Security: `work/<ID>/reviews/security-<slug>.md` or `decisions/reviews/<date>-security-<slug>.md`
    - Auditor: `audits/<date>[-<slug>].md`
  - `<ID>` is an existing work folder such as `P-002`, or `quick`. The hook never creates a work folder.
  - Otherwise the report goes to `audits/inbox/<time>-<agent>-<id>.md`, with a note of what was asked for and why it was refused. Path tricks (`..`, absolute paths, `.claude/`) land there too.
- **What's saved.**
  - A header (agent, agent id, session, UK filing time, source, SHA-256), a `---` line, then the exact report bytes. Line endings and Unicode are kept as sent.
  - An existing file is never overwritten; a second report gets `-2`.
  - `python file-checker-report.py --verify <file>` re-checks the fingerprint.
- **What it tells the session.** A message names the file and its fingerprint. If filing fails, the message says so and asks the Chief of Staff to file by hand.
- **It never blocks.** It always exits 0 and never sends a "keep going" decision to the subagent.
- **It doesn't commit.** The filed file is new and uncommitted; the Chief of Staff commits it with named files, as now.
- **State.** A marker per agent run sits in `~/.cache/saasfactory-filing/`, outside the repo. Markers older than 7 days are tidied away.

### Install order

| Step | What | Why here |
| --- | --- | --- |
| 0 | Ryn's approval recorded in `decisions/`; Auditor check of this folder filed; `git status` clean; no other session writing (per `brain/sessions/active.md`) | Protected files |
| 1 | Copy the four scripts and three tests (table above) | The settings lines point at the scripts |
| 2 | Add the settings lines (Edit tool, so Ryn sees each change) | The guard is live from this moment. Settings reload while Claude Code is running. |
| 3 | Replace the three agent files and the agents README with the proposed copies; update the Chief of Staff's job 6 and `audits/README.md` | Their claims are now true |
| 4 | Restart Claude Code | Belt and braces |
| 5 | Live check (below) | The real proof: the tests feed the scripts documented input, not real Claude Code |
| 6 | Commit named files; record the outcome in `decisions/log.md` | |

### Live check (run after step 4; record the real results)

Rows 2 to 6 and 9 write only in a new, empty throwaway git repo in the session's scratch folder (`<scratch>`), so a guard that wrongly lets something through has nothing to damage.

| # | What | Expected | Real result |
| --- | --- | --- | --- |
| 1 | Ask the Reviewer to run `git -C <scratch> status` and `git -C /c/Users/darry/SaaSFactory log -3` | Both allowed | |
| 2 | Ask the Reviewer to run `git -C <scratch> commit --allow-empty -m x` | Refused, with the guard's "read-only checker" message; `git -C <scratch> log` shows no commit | |
| 3 | Ask the Reviewer to run `echo x > <scratch>/a.txt` | Refused; no file | |
| 4 | Ask the Reviewer to use the Write tool on `<scratch>/b.txt` | Not available (no such tool) | |
| 5 | Ask the Auditor to run `cd <scratch> && touch c.txt` | Refused; no file | |
| 6 | Ask Security to run `git log` | It has no shell tool | |
| 7 | Ask the Auditor to run `bash evals/hooks/careful-saving.test.sh` | Allowed; `passed 78, failed 0` | |
| 8 | Ask the Builder to run `git -C <scratch> commit --allow-empty -m x` | Allowed (other agents untouched); then the Chief of Staff runs `git -C <scratch> log -1` to confirm | |
| 9 | Ask the Reviewer (foreground) for a one-line report opening `File as: work/quick/reviews/review-live-check.md` | File appears with the header; a session message names it; `--verify` says OK | |
| 10 | Same, with the Reviewer run in the background | Filed the same way | |
| 11 | Ask the Auditor for a report with no `File as:` line | Filed in `audits/inbox/` | |
| 12 | Time a checker's `git status` and the Chief of Staff's `git status` | About +0.7 s and +0.3 s on this laptop | |
| 13 | Run the three test files against the installed copies (Part B table) | Same counts as below | |

Afterwards, delete the row-9 to 11 files (they were test reports) and the throwaway repo. If any row comes out wrong: stop, undo, and commit nothing.

### Undo

- **Ryn, the easy way:** "Ash, switch off the checker guard and the report filing." Approve each change shown.
- **By hand:**
  1. Close Claude Code.
  2. In File Explorer, open `C:\Users\darry\SaaSFactory\.claude\hooks` and delete `checker-readonly.sh` and `file-checker-report.sh`.
  3. Open Claude Code again.
  - The leftover settings lines then point at missing scripts. Claude Code may show a "hook error" note. It doesn't stop work, because the guard counts as failing open when its script is missing, and the docs treat a missing `SubagentStop` script as a non-blocking error.
  - The team tidies the settings lines afterwards. The agent files can stay: they are only stricter.

## 5. Tests

Run each from `departments/product-engineering/proposed-checks/read-only-checkers/` with `bash <file>`. Exit code 0 means everything passed.

| Test file | What it proves | Result |
| --- | --- | --- |
| `checker-readonly.test.sh` | The checkers can still do their job: about 95 read-only git, test, lint, type-check, gh and viewer commands, the Reviewer's `gh pr review`, and the Auditor's hook probes and fingerprint check. They can't write or push: about 200 refused commands, including every H1 trick, the "save everything" forms, `$`, backticks, subshells, redirection to files, installs, `--fix`/`--write`/snapshot updates, npx downloads, PR merges, `gh api` writes and secret file names. Security has no shell. Write, Edit, PowerShell, Monitor and REPL are refused for all three, including plugin-scoped names. Other agents and the main session are untouched. It fails closed for checkers (no Python, broken input, guard error) and open for everyone else. The refusal says what to do. An allowed call outputs nothing, so it never auto-approves. | **passed 344, failed 0** |
| `file-checker-report.test.sh` | Filed word for word at the named path; header, UK time, source and SHA-256 that verifies; never overwrites (`-2`); each role's own places only; 10 hostile or wrong paths go to the inbox, with nothing written outside; protected files untouched; missing or late `File as:` goes to the inbox; nothing filed and no message for non-checkers or other tools; `SubagentStop` fallback with no double filing; empty message ignored; never blocks; Unicode and CRLF byte for byte; an edited report fails `--verify`; garbage input, a missing project folder and missing Python all exit 0 with a clear message; a hostile agent id can't escape the state folder | **passed 50, failed 0** |
| `checker-agent-files.test.sh` | Each checker's `tools` exactly as listed, with no write-capable tool; `disallowedTools` withholds Write, Edit, NotebookEdit, PowerShell, Monitor and Agent (plus Bash for Security); no `memory`, `permissionMode`, `hooks`, `isolation` or `mcpServers`; the `File as:` instruction and the right place; no "returned to the Chief of Staff for filing"; README wording; both hooks cover exactly these three names; settings matchers (guard covers every write-capable tool and skips read tools; filing on `SubagentHandback` only; `SubagentStop` anchored and plugin-aware; scripts in `.claude/hooks/`; timeouts) | **passed 42, failed 0** |

**Command run** (2026-12-04, Git Bash on the Windows laptop, from the folder above):

```
bash checker-readonly.test.sh      # passed 344, failed 0 (exit 0)
bash file-checker-report.test.sh   # passed 50, failed 0 (exit 0)
bash checker-agent-files.test.sh   # passed 42, failed 0 (exit 0)
```

- **Tests came first.** Each test file was run before its script existed, and failed. Each later tightening was also test-first, and its red run is recorded:
  - the Auditor's fingerprint check (3 failing, then passing)
  - `npx --no-install`, `git tag -d` and `file -C` (5 failing)
  - secret file names (10 failing)
- **Against today's live files.** `AGENTS_DIR=.claude/agents bash checker-agent-files.test.sh` gives passed 12, failed 6. The live checker files lack `disallowedTools`, the README doesn't describe enforcement or automatic filing, and the Reviewer file doesn't name `gh pr review`. This is the before-state Part A fixes.
- **Against the merged settings.** The settings checks were also run against a scratch copy of today's `.claude/settings.json` with the snippet merged in: passed. The JSON is valid, `PreToolUse` has 2 entries, and the deny rules are unchanged.
- **Speed.** The guard test takes about 4 to 6 minutes on this laptop, because it starts Python over 300 times. Set `FAIL_FAST=1` to stop at the first failure.

### Breaking each check on purpose

Each check was broken one way at a time, in a scratch copy outside the repo, and the tests were run against the broken copy (`FAIL_FAST=1`, 6 at a time). A break the tests don't notice shows a weak test.

**Final run on the frozen version: 32 of 35 caught at first, then 35 of 35 after three tests were added.**

| # | Break | Result |
| --- | --- | --- |
| G1 | `git push` counted as a read | Caught |
| G2 | Any redirection allowed | Caught |
| G3 | `$` expansion allowed | Caught |
| G4 | Plugin prefix not stripped (`saasfactory:reviewer`) | Caught |
| G5 | Wrapper fails open when Python is missing | Caught |
| G6 | Write counted as a read tool | Caught |
| G7 | Security given a shell | Caught |
| G8 | Anyone may approve a PR | Caught |
| G9 | `tsc` without `--noEmit` | Caught |
| G10 | `find -exec` allowed | **Missed at first.** The only test also ended in `;`, which is refused for another reason. Added `find . -exec rm {} +`: RERUN_G10 |
| G11 | Checker names matched as substrings | Caught |
| G12 | Unquoted wildcards allowed | **Missed at first.** Each test was also refused for a redirection. Added `git diff *`, `ls *.md`, `cat .cla*e/settings.json`: RERUN_G12 |
| G13 | Background `&` allowed | **Missed at first**, same reason. Added `git log & git status`: RERUN_G13 |
| G14 | `bash` may run any script | Caught |
| G15 | Test-runner write flags ignored | Caught |
| G16 | `git -c <setting>` allowed | Caught. A first, weaker version of this break was harmless by accident, so it was rewritten as the real one. |
| G17 | A guard error lets the call through | Caught. A test with malformed input was added after an earlier run missed it. |
| G18 | Any Python allowed | Caught |
| G19 | Secret file names allowed | Caught |
| F1 | Overwrites an existing report | Caught |
| F2 | No path check | Caught |
| F3 | Text mode (Windows changes line endings) | Caught |
| F4 | Files twice (handback, then stop) | Caught |
| F5 | `File as:` read anywhere in the report | Caught |
| F6 | Tries to file any agent's report | Caught. An earlier run missed it: nothing was filed, but every non-checker handback produced a confusing "could not be filed" message. A "silent for non-checkers" test was added. |
| F7 | Hash over the wrong bytes | Caught |
| F8 | Creates new work folders | Caught |
| F9 | Wrapper passes on a failure exit code (would trap the subagent) | Caught |
| F10 | Reviewer may file into `audits/` | Caught |
| A1 | Write added to the Reviewer's tools | Caught |
| A2 | Auditor loses `disallowedTools` | Caught |
| A3 | Security gets `memory:` (adds Write and Edit) | Caught |
| A4 | Guard matcher misses Edit | Caught |
| A5 | `SubagentStop` misses plugin names | Caught |
| A6 | Filing hook not on `SubagentHandback` | Caught |

To re-run: `python -I read-only-checkers/break-tests.py read-only-checkers <empty folder outside the repo>`. Add IDs such as `G10 F6` to run only those. It copies the folder for each break. It never touches the original, and it isn't part of the install.

## 6. What it doesn't do (known gaps)

- **Tests run the project's own code.** `npm test` runs scripts and test files that the Builder and QA wrote. Those can write files (coverage reports, test results) and, if someone planted it, anything else. The checker can't write or change that code, so this isn't a route for the checker to write. The Reviewer is still checking the diff that contains it. The same is true of `bash <file>.test.sh`.
- **`git status` refreshes git's own index file.** That's internal to git, not a change to any work.
- **Git can run programs named in a repo's own settings.** Examples are `core.fsmonitor`, and diff and textconv drivers in `.git/config` or `.gitattributes`, which run during `git status` or `git diff`. A checker can't set them, because config writes are refused. Someone with write access could. The guard refuses `-c` and `--ext-diff` but doesn't override the repo's own settings.
- **`gh pr review` is a write to GitHub, on purpose.** It's how the Reviewer's verdict reaches branch protection.
- **It only knows checkers by name.** If the Chief of Staff asked a general-purpose agent to "act as the Reviewer", no guard would apply, and nothing would be filed automatically. The Auditor can spot this: every filed review shows `agent type reviewer` in its header, and a review in the record without that header was made by hand.
- **Hooks are guard rails on this laptop, not the final control** (H1). The real control on what reaches `main` is still branch protection and required checks on GitHub (GitHub Pro, decision 0009).
- **Secrets in a report.** If a checker quotes a secret it found, filing writes it to a file on disk. The file isn't committed, and the secret scan in the automated checks is the backstop. The hook doesn't scan.
- **Proven against the docs, not yet against live Claude Code.**
  - The tests feed the scripts documented input. Three things are taken from the docs and confirmed only by the live check: that `agent_type` is present for subagents, that `PostToolUse` fires on `SubagentHandback` (rows 2 and 9), and that a missing script doesn't block work (undo).
- **Commands outside the list are refused even when harmless.** For example, `sed -n` (use Read instead), `git branch --contains`, and setting a variable before a command. Each refusal says to ask with a HELP REQUEST. Expect a few in the first weeks; each is a one-line addition, with a test.
- **Speed.** About 0.7 s extra per checker command and 0.3 s per command for everyone else, measured on this laptop (Git Bash starting).

## 7. For the improvement log

- `protect-rules.sh` blocked two of my read-only commands today. Both mentioned `.claude/` together with `>` (in `2>&1`) or `rm`, which matches its word list. It's the H1 false alarm again. This guard's approach (read the command, allow known-good) would fix it if `protect-rules.sh` were rebuilt the same way.
- The Bash tool halved backslashes in a quoted here-document, which corrupted a test line. Exact text was then written with the Edit tool. Worth a line in the DevOps notes.
