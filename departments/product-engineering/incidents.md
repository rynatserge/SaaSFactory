# Incidents and breaches (v1.3)

Follows Google SRE incident practice and ICO breach guidance. Written so the CEO can follow the first steps **without Claude**, in case Claude is unavailable.

## Severity

| Level | Example | Response |
| --- | --- | --- |
| SEV1 | Customer data exposed, product down for everyone, key leaked | Alert to the CEO's phone at once; act within 1 hour |
| SEV2 | Major feature broken, some users affected | Same day |
| SEV3 | Minor bug, workaround exists | Quick lane |

## First steps (CEO can do these alone)

1. **Roll back:** in Vercel, open the project → Deployments → pick the last good one → "Promote to Production".
2. **Leaked key:** in the service it belongs to (Vercel, Supabase, GitHub, Stripe), revoke it and create a new one. The access register (`brain/access-register.md`) says where each key lives.
3. **Tell users** if they are affected, using the message below.
4. **Start a session** ("Incident: <what happened>") when Claude is available. The Chief of Staff runs the rest.

## Customer message (template)

> We found a problem affecting <what> at <time>. We have <stopped it / rolled back>. <What it means for you>. We'll update you by <time>.

## Personal data breaches

- The clock starts when we become aware. If the breach is likely to put people at risk, it must be reported to the ICO **within 72 hours**; if the risk is high, affected people are told without undue delay.
- Security assesses the risk; the CEO decides and reports (as the data controller's representative).
- Every breach is logged, reported or not.

## Broken checks

A check that wrongly blocks all work is fixed through the quick lane. A temporary bypass needs a CEO decision in `decisions/` with an expiry of 48 hours at most.

## After every SEV1 or SEV2

A blameless postmortem within 5 working days, by the Tech Lead: what happened, why, what we change. Fixes go through the improvement loop.

## Readiness

Before stage 5: alert routing to the CEO's phone tested, rollback tried once, this page walked through once with the CEO.
