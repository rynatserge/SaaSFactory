# Frameworks review: what to borrow (2026-11-28)

Question from the CEO: what have other AI builders already proven, so we build on a tested base, not from scratch?

## Findings

| Source | What it is | Borrow | Don't borrow |
| --- | --- | --- | --- |
| [Superpowers](https://github.com/obra/superpowers) (Jesse Vincent, MIT) | Skills library for Claude Code: brainstorming, test-first development, systematic debugging, subagent-driven development, code review. In Anthropic's official plugin marketplace. | Install as the engineering skills base instead of writing our own | Its brainstorming flow for CEO ideation; ours is gated and timeboxed |
| [GitHub Spec Kit](https://github.com/github/spec-kit) | Spec-driven development: constitution, then spec, plan, tasks, implement | Spec, plan and task templates for the Product Manager and Tech Lead | The CLI and full workflow; our pipeline and gates already cover it |
| [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD) (MIT) | Agile agent team (Analyst, PM, Architect, Scrum Master, Dev, QA), story files as handoff notes, a quick flow for small jobs | Story-file handoffs between agents; a quick lane for small changes | The whole framework: heavy (30+ workflows) and would replace our structure |
| [wshobson/agents](https://github.com/wshobson/agents) (MIT) | Large catalogue of Claude Code subagents and plugins | Reference prompts when writing each role agent | Installing wholesale; too many agents, not our roles |
| [Anthropic: Claude Code best practices](https://code.claude.com/docs/en/best-practices) | Official guidance | Keep `CLAUDE.md` short (under 200 lines); enforce zero-exception rules with hooks; review in a fresh subagent; ask for evidence, not "it's done"; write the spec, then build in a fresh session | — |

## What is ours (nobody else has it)

- The commercial venture pipeline and CEO gates
- Three intake routes: new venture, build crew, platform
- The Chief of Staff and the CEO harness
- Department structure beyond engineering

## Recommendation

Assemble, don't invent. Our governance stays our own. Engineering craft comes from proven open-source parts, adapted and vetted. Third-party plugins can run code, so the Security role reviews each one before install. All are free, within the £0 limit.
