# Gate Packs (v1.3)

What the Chief of Staff puts in front of the CEO at each gate, from `templates/gate-pack.md`. Every pack is plain English, **readable on its own on a phone** (details linked for those who want them, never needed to decide), every CEO task in it tagged Phone or Laptop with laptop tasks batched into one sitting, and ends with a recommendation and three choices: **go, kill or rework**.

**Every pack includes:** the recommendation first, **the cost and time to reach the next gate**, and any CEO choices batched in the decision format, each with a recommended default.

## Gate 1: Worth investigating?

- The idea in one paragraph, and its route
- **Proposed kill criteria** (3 to 5, each measurable) for the CEO to approve. Once approved they are logged and can't change.
- What we would research, and the time limit (see `pipeline.md`)

## Gate 2: Is there a real business (or value, or reuse)?

- Who it is for and the problem, with evidence strength (strong, mixed, weak)
- **The sales view:** who signs, likely sales cycle, how we reach them, acquisition cost and payback range
- Competitors and how we would be different
- Pricing hypothesis and rough economics (or value or reuse case)
- Each kill criterion: hit or not
- Biggest risk, and whether a proof of concept is needed (Tech Lead's view)
- Whether the product has screens to design, and when the prototype will be ready for gate 3

## Gate 3: MVP spec sign-off

- Each user story in one line, with a link to the full spec
- **Try it on your phone:** the private prototype link, with 3 to 6 things to try (Phone). Approving the gate approves these screens and their wording, apart from any items marked [needs CEO] that are listed separately. Nothing is built before this.
- Prototype checked by the Product Manager (covers the spec, nothing added) and QA (accessible to WCAG 2.2 AA, every state testable), with their verdicts
- Brand or visual direction, if not already set: 2 or 3 options in the decision format, with the neutral default
- What is out of scope
- Spec checked by QA (every criterion testable) and Tech Lead (feasible), with their verdicts
- What the proof of concept showed, or why it was skipped
- Rough effort range (Tech Lead)
- **Personal data:** what we collect, why we're allowed to, which services process it and where, how long we keep it, and who handles a data breach
- **Running costs:** free tiers in use now, and the monthly cost of paid plans at launch
- **Your setup tasks:** the click-by-click checklist from DevOps for any accounts only you can create

## Gate 4: Demo and go-live sign-off

- Preview link, with a short script of what to try
- **Matches what you approved:** the Product Designer's design-match check of every screen on the preview link, on a phone and a desktop, with any differences and why
- Definition of Done confirmed for every story, or exceptions listed
- Auditor's verdict
- Open risks, and any risk acceptance needed (constitution standard 9)
- Running costs per month
- How we roll back if something goes wrong

## Release checklist (before stage 5 launch)

- [ ] Monitoring and alerts live
- [ ] Rollback tested
- [ ] Privacy notice, terms and cookie consent live (UK GDPR)
- [ ] **Before taking any money:** SaaSFactory trading through a company, terms and privacy notice reviewed by a solicitor, ICO fee paid, supplier data processing terms listed, VAT set up with an accountant (UK VAT, EU One Stop Shop, Stripe Tax). The team prepares all of it; the CEO signs.
- [ ] Incident runbook (`incidents.md`) walked through and alerts tested
- [ ] Support mailbox live, named responder (the CEO until a hire), response target set, daily triage scheduled
- [ ] Paid plans in place where free plans don't allow commercial use (CEO spend decision)
- [ ] Uptime target agreed
- [ ] Support route for users in place
- [ ] Launch brief written (for Marketing and Sales when they exist)

## Gate 5

Depends on the route (see `pipeline.md`): scale on usage and revenue, adoption check with the client, or reuse check for platform work.
