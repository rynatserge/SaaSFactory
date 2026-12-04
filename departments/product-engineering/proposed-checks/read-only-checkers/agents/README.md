# Role agents

One file per role. Each states the role's job, its limits, and only the tools it needs. Roles and their checks are listed in `departments/product-engineering/charter.md`; how they pass work is in `departments/product-engineering/handoffs.md`.

| Agent | Stage | Can edit files? |
| --- | --- | --- |
| `opportunity-analyst` | 2 | Yes (research notes) |
| `business-case-analyst` | 2 | Yes (business case) |
| `product-manager` | 3 to 4 | Yes (spec) |
| `architect` | 3 to 4 | Yes (plan, decision records) |
| `tech-lead` | 4 to 5 | Yes (tasks, stories, retro) |
| `product-designer` | 2 to 5 | Yes (designs, prototype files, design system; no app code; never publishes) |
| `builder` | 3 to 5 | Yes (code) |
| `qa-engineer` | 4 to 5 | Yes (tests only) |
| `reviewer` | 4 to 5 | **No.** No write tools; read-only shell (a guard allows only reads, tests and its `gh pr review` verdict) |
| `security` | 2 to 5 | **No.** No write tools and no shell |
| `devops-release` | 4 to 6 | Yes (checks, deploys) |
| `auditor` | Any | **No.** No write tools; read-only shell (a guard allows only reads, tests and hook probes) |

**How "can't edit" is enforced** (not just written down):

1. Each checker's agent file lists only the tools it needs (`tools`) and withholds every tool that can write (`disallowedTools`). Claude Code enforces both.
2. A guard hook, `.claude/hooks/checker-readonly.sh`, runs before every shell or file-writing call a checker makes. It knows which agent is calling because Claude Code tells it, and it lets through only commands on a read-only list. Anything it doesn't recognise is refused.

**Checker reports are filed automatically.** Each checker opens its report with a `File as:` line. When it hands the report back, the hook `.claude/hooks/file-checker-report.sh` saves it word for word in that place (Reviewer and Security: the work folder's `reviews/`; Auditor: `audits/`; Security's vetting of third-party tools: `decisions/reviews/`). Each filed report has a SHA-256 fingerprint so later changes can be spotted. A report without a valid `File as:` line goes to `audits/inbox/` for the Chief of Staff to move. The Chief of Staff checks the file exists and adds the verdict to the story log. They don't copy reports by hand.

The Chief of Staff is not an agent file: it is the main session, defined in `departments/office-of-ceo/chief-of-staff.md`, because only the main session can hand work to other agents.
