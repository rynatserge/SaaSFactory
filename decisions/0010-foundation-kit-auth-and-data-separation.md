# 0010: Foundation Kit sign-in, data separation and supporting services

- **Date:** 2026-11-28
- **Status:** accepted in principle (part of v1, decision 0008). The Architect confirms specific providers in the P-001 plan; any that cost money come to the CEO.
- **Decided by:** CEO

## Context

The pilot is all sign-in, and every future product inherits what it chooses. The review found the sign-in approach, customer data separation, and the email, analytics and monitoring services were undecided.

## Decision

- **Identity:** Supabase Auth handles sign-up, login, password reset, email verification and Google and Microsoft sign-in.
- **Organisations, roles and invites:** our own database tables, not a third-party feature.
- **Data separation:** one shared database; Postgres row-level security keyed on the organisation, on every table holding customer data. Automated tests try to read and write another organisation's data and must fail; they block the merge.
- **Email:** phase 1 includes the email needed for sign-up, reset and invites, sent through a free-tier provider. Branded templates and other emails stay in later phases.
- **Analytics and error monitoring:** free tiers (candidates: PostHog, Sentry), confirmed by the Architect and checked by Security.
- **Free tiers:** allowed up to gate 4. The gate 3 pack states the monthly cost of moving to paid plans at launch (e.g. Vercel's free plan does not allow commercial use).

## Consequences

- Enterprise single sign-on (SAML) later may need a paid Supabase plan; costed at that phase.
- Every product starts with tested sign-in and data separation.

## Plain-English summary for the CEO

We use a proven sign-in service rather than building our own, and every customer's data is locked to their organisation, with tests proving it.
