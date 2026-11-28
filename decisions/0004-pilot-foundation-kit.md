# 0004: Pilot is the Foundation Kit, phase 1

- **Date:** 2026-11-28
- **Status:** accepted
- **Decided by:** CEO

## Context

The factory needs a first project to test every role and gate end to end, before it is trusted with a real venture or client work.

## Options considered

| Option | For | Against |
| --- | --- | --- |
| A new venture idea | Tests the commercial stages fully | Risky first outing; a weak idea muddles what the pilot tests |
| Reusable SaaS foundations | Every future product inherits it; low commercial risk | Commercial stages are lighter (reuse case, not market case) |

## Decision

Build the Foundation Kit, phase 1: sign-up, login, password reset, email verification, Google and Microsoft sign-in, and organisations with invites and roles. In its own repo, `foundation-kit`.

Phase 1 also includes the basic email needed for sign-up, password reset and invites (amended by v1; see 0010).

Billing, admin panel, settings, branded and other transactional email, and enterprise single sign-on (SAML) are later phases.

## Consequences

- Scope stays small enough to test the process, not the team's stamina.
- Every later product starts with accounts already built and tested.
- The commercial stages get a full test on the first real venture.

## Plain-English summary for the CEO

The first job is the login and accounts layer every SaaS product needs. It's low-risk, useful forever, and small enough to show whether the factory works.
