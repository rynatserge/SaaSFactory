# Venture Pipeline (v0)

Every piece of work moves through six stages. The CEO decides each gate: **go, kill or rework**. Most new-venture ideas should die at gate 2; a cheap kill before any code is the pipeline working.

## Routes

| Route | Example | Stage 2 becomes |
| --- | --- | --- |
| New venture | A SaaS idea we might sell | Market and business case |
| Build crew | A tool Recite Me needs | Value case for that business: time or money saved, users, what it replaces. Needs a client context pack in `brain/clients/` first. |
| Platform | The Foundation Kit | Reuse case: which products inherit it and what it saves |

## Stages

| # | Stage | Led by | Does | Quality bar | Gate to next stage |
| --- | --- | --- | --- | --- | --- |
| 1 | Idea | Chief of Staff | CEO pitches; Chief of Staff logs it in `brain/ideas-pipeline.md` | One paragraph: who it is for, the problem, why now | Worth investigating? |
| 2 | Opportunity | Opportunity Analyst, Business Case Analyst | Research market, rivals, demand evidence, pricing (or value/reuse case) | Evidence, not opinion; kill criteria written before research starts | Is there a real business? Go or kill |
| 3 | Proof of concept | Builder, Architect | Prove the riskiest assumption, in days | Throwaway code allowed; no real customer data; nothing public | MVP spec sign-off |
| 4 | MVP | Whole team | Build the smallest product real customers will use or pay for | Full Definition of Done | Demo and go-live sign-off |
| 5 | Commercial release | DevOps & Release, Tech Lead | Launch with support and a launch plan | Release checklist in `gates.md` | Scale on real usage and revenue |
| 6 | Scale | Whole team | Grow, harden, add departments | Regular audits, retros, performance targets | — |

Platform work may skip stage 3 when there is no risky assumption to prove; the Tech Lead must say so at gate 2.
