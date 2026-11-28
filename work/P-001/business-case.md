# Reuse case: Foundation Kit, phase 1 (P-001)

- **Route:** platform · **Written by:** Architect, 2026-11-28 · **Checked by:** Business Case Analyst (pending)
- **Already decided:** the CEO chose this pilot by decision 0004; this case tests it against the kill criteria confirmed in 0019.

## Who uses it, and how sure we are

| Consumer | Status | Evidence |
| --- | --- | --- |
| Every future new venture | Planned by policy: the default stack (0001) says each product starts from the Kit. None is named yet; the parked-ideas list is empty. | **Weak**: our own inference, though the CEO says he has many ideas waiting |
| Later Kit phases (billing, admin, settings, SAML) | Planned (`ideas-pipeline.md`); all are built on top of phase 1 | Strong as a dependency, but they are the same product, not separate consumers |
| Recite Me build-crew jobs | Possible. Their stack is unknown, the work runs in their repos, and anything we build there belongs to them (0012, 0015) | **Weak**: reusing the Kit there may not be technically or legally possible |

**Known:** no product or client job is committed today. **Assumed:** the CEO's next ideas will be sold to businesses, so they will need sign-in, organisations and roles.

## What each consumer gains

Building accounts properly takes about 2 weeks of agent work each time. That covers sign-in flows, organisations and invites, keeping each customer's data separate (with tests), accessibility and a security review. With the Kit, a new product inherits all of it in about a day. With 5 products that saves roughly 9 weeks. More importantly, it removes the riskiest place to make a mistake: a data-separation bug leaks one customer's data to another.

## Effort for phase 1: about 2 to 2.5 weeks of agent work

Supabase provides the sign-in flows themselves, so most of our work is: screens and flows (3 to 4 days), organisation, role and invite tables with data separation and cross-customer tests (4 to 5 days), email wiring (1 day), and setup, accessibility and security checks (3 to 4 days). The margin is thin, because this is also the factory's first run.

## Kill criteria

| Criterion | Result | Evidence |
| --- | --- | --- |
| Reuse below 2 → kill | **Borderline.** On current files, zero named consumers | See table above. Clears if the CEO names at least 2 business-facing ideas he intends to bring in |
| Paid service before gate 4 → rework | **Not hit, with two cautions** | Supabase free: 50,000 monthly users, 2 projects, pauses after 7 idle days. Google sign-in: free for basic profile access. Microsoft sign-in: free, but it needs a free Azure account, which may ask for a card. Email: Supabase's built-in sender only reaches our own team, which is enough for testing. Resend's free plan (100 a day) needs our own web domain, about £10 a year. **Vercel's free plan bans commercial use.** Building a commercial product on it before launch is a grey area |
| Phase 1 over 3 weeks → rework scope | **Not hit** (2 to 2.5 weeks) | Fallback: move Microsoft sign-in to phase 1b |

## Alternatives

- **Clerk** (free up to 50,000 users, 100 organisations, 20 members each) or **Auth0**: fast, but organisations and single sign-on soon need paid plans. Customer records would also sit outside our database, which weakens the database-level separation that 0010 requires.
- **Paid starter kits:** one-off licences, often a few hundred pounds. They break the £0 limit and add third-party code we would have to review.
- **Build on Supabase (chosen in 0010):** free, inside our default stack, and the data stays in our database.

## Biggest risk

There is no confirmed first consumer. For platform work, "live" means a product is using it in production, so the pilot cannot finish until a first product exists.

**Tech Lead's view on a proof of concept:** _[to be added by the Tech Lead]_

## Recommendation: go, with one condition

Go, provided the CEO names at least 2 intended business-facing products (a 2-minute task on his phone). If he can't, the reuse criterion is hit, and we should kill or pause the Kit until he can.

At gate 3, show the launch costs: Supabase Pro about $25 a month, Vercel Pro about $20 a month, and a domain at about £10 a year.
