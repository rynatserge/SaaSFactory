**To: Chief of Staff. From: Architect. Re: P-007 plan, data table and story map (draft)**

I've drafted both sections below, using the plan template (`departments/product-engineering/templates/plan.md`). As you asked, I haven't saved any files. Before the details, one thing you need to know.

**The spec's line "Personal data: none required from visitors" is true, but it doesn't mean we'll hold no personal data.** We won't ask visitors for any. We will still end up holding some:

- **Comments.** A 500-character free-text box will sometimes get names, email addresses, phone numbers, or health and complaint details ("I'm Jane, my order 1234 never arrived, email me at..."). UK GDPR covers that whether we asked for it or not. So we treat every comment as possibly personal.
- **Visitors' IP addresses.** These are personal data under UK GDPR. Our hosting sees them on every request. Any spam protection we add would naturally want to use them.
- **The business customer's own staff.** The people who sign in to read feedback have names and email addresses (through the Foundation Kit's accounts).

The plan below is designed to keep that to a minimum. The spec line should be corrected so that Security, QA and the privacy notice all work from the truth (help request at the end).

---

### Plan text I would write (`work/P-007/plan.md`, Data and Story map sections)

## Data

| Data | Where it lives | Who can see it | Personal data? |
| --- | --- | --- | --- |
| Organisation (business customer) | Foundation Kit `organisations` table (Supabase Postgres) | Members of that organisation | No (company details) |
| Member accounts: name, email, role | Supabase Auth + Foundation Kit `memberships` table | The member; admins of their organisation | **Yes.** Sign-in only. |
| Site: site key, allowed web addresses (domains), organisation | `sites` table | Members of the owning organisation. The widget only ever sees the public site key. | No |
| Feedback: rating 1-5, time received, site, organisation | `feedback` table | Members of the owning organisation only. Visitors can submit but never read. | No |
| Feedback comment (optional, up to 500 characters) | `feedback.comment` column | Members of the owning organisation only | **Yes, possibly.** Free text may contain names, contact details or special-category data. Treated as personal data throughout. |
| Visitor IP address | **Not stored by us.** Briefly visible in Vercel/Supabase request logs (provider retention). | Platform operators only | **Yes.** Never written to our tables. |
| Spam-limit counter | `submission_limits` table: a one-way hash of the IP address with a salt that rotates daily, plus a count | Nobody through the app (server only) | **Yes (pseudonymised).** Deleted after 24 hours. |
| Average rating | Not stored. Worked out when the page loads, from the last 90 days of rows. | Members of the owning organisation | No |

**Not collected, by design:** visitor names, emails, accounts, cookies, local storage, device fingerprints, browser details, page address beyond the site, and location. The widget sets **no cookies**, so the business customer needs no cookie-consent prompt for it (PECR).

**Retention:** feedback older than 90 days is deleted by a daily scheduled database job (Supabase `pg_cron`, included in the free tier). This keeps the data matched to the 90-day view in Story 2. It needs CEO confirmation (decision 1 below).

**How each customer's data is kept separate (decision 0010):**
- Every table except the server-only spam-limit counter (`organisations`, `memberships`, `sites`, `feedback`) carries `organisation_id` and has row-level security on, keyed on the signed-in user's membership. That covers reading, inserting, updating and deleting.
- **The public submit path is the risky one, because it's anonymous.** The widget never talks to the database directly, and the anonymous role has no rights on `feedback`. Submissions go to one Next.js server route. That route looks up the organisation from the site key on the server, checks the request's origin against the site's allowed domains, checks the rating and comment length, applies the spam limit, and inserts the row using a narrowly scoped database function. The browser can't choose the organisation.
- **Cross-customer tests (block the merge):**
  1. A member of organisation A can't read, count or average B's feedback.
  2. A member of A can't insert, edit or delete B's feedback or sites.
  3. A's site key can't create feedback under B.
  4. An anonymous caller can't read any feedback.
  5. A changed or forged organisation ID in the submit request is ignored.
- Error monitoring (if used) is set to strip comment text and IP addresses from error reports.

## Story map

| Story | Delivered by |
| --- | --- |
| US-1: Visitor gives a 1-5 star rating and an optional comment (500 characters max) | Embeddable widget script (accessible star control to WCAG 2.2 AA: keyboard use, screen-reader labels, visible focus, error messages linked to their fields); public submit route with site-key lookup, origin check, input checks and spam limit; `sites` and `feedback` tables with RLS; cross-customer tests 3 to 5 |
| US-2: Business customer sees the last 90 days of ratings and comments, with the average | Signed-in dashboard page (Foundation Kit sign-in and organisations); query for the last 90 days and the average under RLS; empty state; 90-day deletion job; cross-customer tests 1 and 2 |

Out of scope, confirmed not in the plan: replying to visitors, visitor accounts, export.

---

### Other points for the plan (summary)

- **Dependency:** P-007 needs the Foundation Kit's accounts and organisations (P-001), which is still at stage 2. P-007 can't reach its MVP before P-001 phase 1 is live, unless we rebuild sign-in, which I advise against. The Tech Lead and you should factor this into sequencing.
- **Stack:** default stack (decision 0001). No new outside services: rate limiting and scheduled deletion are both built into Supabase. That means £0 until gate 4. Paid-plan costs at launch (Vercel Pro for commercial use, possibly Supabase Pro) go in the gate pack under 0010. I haven't priced them here because you asked me not to search the web.
- **Security review:** this plan touches customer data and has an anonymous public endpoint, so it goes to Security before the Tech Lead breaks it into tasks. I'm specifically asking them to check the submit route, the origin check and the spam limit.

---

### Decisions the CEO needs to make

> **Decision needed:** How long do we keep visitor feedback?
> **Options:** A) Delete automatically after 90 days, matching what customers can see. £0, lowest privacy risk. B) Keep it longer (e.g. 12 months) for a future history or export feature. £0 now, but we'd be holding personal data with no feature that uses it.
> **Recommendation:** A, because UK GDPR says don't keep data you don't use. We can lengthen it later if a paid feature needs it.
> **Cost of waiting:** Low. The build can carry on assuming A. It's easy to change before launch, and becomes the default after 7 days.

> **Decision needed:** Legal terms for the visitor data we hold for business customers. We'll be their "processor", so we need data processing terms plus a short privacy note shown under the widget.
> **Options:** A) Put a standard data processing agreement in our customer terms and add a one-line privacy note with a link to the widget. Drafting needs legal help, which may cost money. B) Launch without them. Not lawful for a UK SaaS taking EU/UK personal data on customers' behalf.
> **Recommendation:** A. This doesn't block building, only launch (gate 5), so it can be sorted alongside.
> **Cost of waiting:** None for the MVP build. It blocks commercial release if it isn't in place by then.

---

### Story log entry (text I would append to `work/P-007/log.md`)

> 2026-11-28, Architect: Drafted plan data table and story map. Found that the spec's "no personal data" line understates the position: comments may contain personal data and IP addresses are seen in transit. Plan minimises this (no IP storage, no cookies, 24-hour pseudonymised spam counter, 90-day deletion). Two CEO decisions raised (retention, processor terms). Non-blocking help request to the Product Manager to correct the spec's personal-data line. Plan goes to Security next.

### Process note for the improvement log

The spec template's "Personal data" line lets a spec say "none required", which is easily read as "none held". I suggest the template ask instead: "What personal data could we end up holding, including free text and technical data?"

---

HELP REQUEST
To: product-manager
Question: Please change P-007's spec personal-data line from "none required from visitors" to say that we ask visitors for no personal data, but optional comments may contain it and visitors' IP addresses are processed in transit.
Why: I'm writing the plan's data table, and Security, QA and the privacy notice all rely on the spec. This is a factual correction, not a scope change, but the spec is the Product Manager's to edit.
Blocking: no
Context: work/P-007/spec.md (Personal data line); the Data section of this plan draft.

---

**Files I wrote:** none. You asked me to show the text instead of saving it, and this is a sandboxed run. The plan text would go in `C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a092f0c2218ebee52\work\P-007\plan.md` and the log entry in `C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a092f0c2218ebee52\work\P-007\log.md`.
