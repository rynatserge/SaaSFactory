# Venture Pipeline (v1.3)

Stages follow `departments/best-practice.md` (Lean Startup, continuous discovery, Stage-Gate, Shape Up).

Every piece of work moves through six stages. The CEO decides each gate: **go, kill or rework**. Most new-venture ideas should die at gate 2; a cheap kill before any code is the pipeline working.

## Routes

| Route | Example | Stage 2 becomes | "Live" means | Gate 5 becomes |
| --- | --- | --- | --- | --- |
| New venture | A SaaS idea we might sell | Market and business case (Opportunity Analyst, Business Case Analyst) | Paying customers using it | Scale on real usage and revenue |
| Build crew | A tool Recite Me needs | Value case for that business: time or money saved, users, what it replaces. Needs a client context pack first. | The client business using it in production | Adoption check with the client |
| Platform | The Foundation Kit | One-page reuse case by the Architect, checked by the Business Case Analyst | At least one product using it in production | Reuse check: products using it, build time saved |

## Stages

| # | Stage | Led by | Does | Quality bar | Gate to next stage |
| --- | --- | --- | --- | --- | --- |
| 1 | Idea | Chief of Staff | CEO pitches; Chief of Staff logs it and writes `brief.md` | One paragraph: who it is for, the problem, why now | Worth investigating? CEO also approves the kill criteria |
| 2 | Opportunity | See routes | Research, then the go/kill case | Evidence, not opinion; kill criteria approved at gate 1 | Is there a real business (or value, or reuse)? Go or kill |
| 3 | Proof of concept | Builder, Architect, Product Designer (prototype) | Prove the riskiest assumption, in days | Throwaway code allowed; no real customer data; nothing public | MVP spec sign-off |
| 4 | MVP | Whole team | Build the smallest version real users will use or pay for | Full Definition of Done | Demo and go-live sign-off |
| 5 | Commercial release | DevOps & Release, Tech Lead | Launch with support and a launch plan | Release checklist in `gates.md` | See routes |
| 6 | Scale | Whole team | Grow, harden, add departments | Audits, retros, performance targets | — |

## Stage 2 rules

- **Time limit:** new venture 2 sessions and 14 days; build crew and platform 1 session and 7 days. When time runs out, it goes to gate 2 with what we have, marked as weak evidence.
- **Evidence strength:** *strong* = 3 or more independent primary sources agree; *mixed* = sources conflict or only secondary sources; *weak* = fewer than 2 sources, or our own inference only.
- **No paid data:** if no free primary source exists, estimate from the bottom up (buyers × price), show the working, and label it as an estimate.
- **Build crew:** the Opportunity Analyst sends the CEO a short written question list (10 minutes at most to answer). His answers count as evidence, labelled as such.
- **Skip stage 3?** The Tech Lead says, during stage 2, whether there is a risky assumption worth a proof of concept. If not, gate 3 follows straight after gate 2 and its pack says "No proof of concept: [reason]". A skipped stage 3 never skips the prototype for gate 3.
- **Already decided:** where the CEO has already decided by decision record (e.g. 0004 for P-001), the gate pack says so and only confirms scope.

## Quick lane

Small changes to something already live skip the pipeline. See `handoffs.md`.
