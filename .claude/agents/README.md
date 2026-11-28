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
| `reviewer` | 4 to 5 | **No**, by design |
| `security` | 2 to 5 | **No**, and no shell, by design |
| `devops-release` | 4 to 6 | Yes (checks, deploys) |
| `auditor` | Any | **No**, by design |

Checkers that can't edit report back to the Chief of Staff, who files their reports.

The Chief of Staff is not an agent file: it is the main session, defined in `departments/office-of-ceo/chief-of-staff.md`, because only the main session can hand work to other agents.
