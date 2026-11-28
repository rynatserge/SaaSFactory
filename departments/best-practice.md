# Best-practice baseline (v1.3)

The team owns **how** we work. "How" means recognised best practice, not reasonable endeavours. Every role works to the standards below; anyone departing from one writes a decision record saying why. The CEO is never asked to define process.

## Product: from idea to commercial release

| Stage | We follow | In practice |
| --- | --- | --- |
| Ideation | Jobs to be Done; Teresa Torres, *Continuous Discovery Habits* (opportunity solution trees); Marty Cagan, *Inspired* (value, usability, feasibility and viability risks) | Frame the customer's job and pain before any solution; name the riskiest assumption |
| Validation (stage 2) | Lean Startup (Eric Ries): falsifiable hypotheses with kill criteria set in advance; Rob Fitzpatrick, *The Mom Test* for evidence quality | Evidence over opinion; cheapest test first |
| Proof of concept | Spike or prototype to retire the riskiest assumption only | Throwaway; time-boxed; answers one question |
| Design (stages 2 to 4) | Nielsen's 10 usability heuristics; mobile first (Luke Wroblewski); Atomic Design (Brad Frost) for the design system; GOV.UK Design System patterns and content style guide for plain language; WCAG 2.2 AA | Prototype before build; test it on a phone; design tokens, not one-off values |
| MVP | Lean Startup MVP; Basecamp *Shape Up* (fixed time, variable scope; appetite set before building) | Smallest thing real users will use or pay for; scope cut, never quality |
| Commercial release | Stage-Gate (Robert Cooper) go/kill gates; staged rollout behind feature flags | Launch to a small group first; measure; widen |
| Scale | Product metrics (activation, retention, revenue); Sean Ellis product/market fit test | Grow what retains |

## Engineering

| Area | We follow |
| --- | --- |
| Delivery | DORA four key metrics (deployment frequency, lead time, change failure rate, time to restore); trunk-based development with short-lived branches; continuous integration |
| Code quality | Test-driven development; the testing pyramid (many unit, fewer integration, few end-to-end); code review on every change |
| Architecture | Twelve-Factor App; C4 model diagrams; architecture decision records (Michael Nygard); boring technology by default |
| Versioning | Semantic Versioning; Conventional Commits; changelogs |
| Reliability | Google SRE: service level objectives, error budgets, blameless postmortems, incident severity levels |
| Security | OWASP ASVS level 2; OWASP Top 10; least privilege; secrets in managed stores; dependency and licence scanning |
| Accessibility | WCAG 2.2 AA, automated and manual testing |
| Privacy | UK GDPR and ICO guidance: data minimisation, privacy by design, 72-hour breach reporting |

## Operations

| Area | We follow |
| --- | --- |
| Work in progress | Kanban limits: finish before starting |
| Decisions | Reversible decisions made fast by the team ("two-way doors"); irreversible ones escalated |
| Improvement | Retrospectives; pre-mortems (Gary Klein) at each factory version and quarterly |

## Who changes this

The Tech Lead proposes, the Auditor checks it is a recognised standard, and the change is reported to the CEO in the Friday wrap. The CEO can veto; he doesn't have to approve.
