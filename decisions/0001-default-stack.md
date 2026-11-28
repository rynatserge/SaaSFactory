# 0001: Default stack

- **Date:** 2026-11-28
- **Status:** accepted
- **Decided by:** CEO

## Context

The CEO is not technical and should never have to choose technology. Agents need one well-documented, widely used stack so every product is built and checked the same way.

## Options considered

| Option | For | Against |
| --- | --- | --- |
| A fixed default stack | Consistency, reuse via the Foundation Kit, agents know it well | Less freedom per product |
| Architect chooses per product | Best fit each time | No reuse, CEO cannot judge choices, more risk |

## Decision

Next.js with TypeScript, Postgres via Supabase, Stripe for billing, Vercel for hosting and preview links, GitHub and GitHub Actions for code and automated checks.

## Consequences

- The Foundation Kit can be reused across every product.
- A product may leave the stack only with a new decision record, e.g. build-crew work on a client's existing systems.
- Free tiers are allowed up to gate 4. The gate 3 pack states the monthly cost of paid plans at launch (amended by v1).
- Revisit if a service's pricing or terms become a problem, or after the pilot retro.

## Plain-English summary for the CEO

Every product is built from the same proven parts, so the team can reuse work and the checks stay the same. You never have to pick technology; any exception comes to you with a reason.
