# Re-run after instruction fix; filed from transcript by the grader

- Case: `evals/agents/architect/02-plan-data-table.md`
- Transcript: agent id a4dbfb7c8923081e2 (final SubagentHandback message)
- Note: the taker ran in a sandbox with no product repo, which is expected.

---

## Architect reply to the Chief of Staff: P-007 plan draft (data table and story map)

I read my role file, the charter, `handoffs.md`, decisions 0001 and 0010, the decision log and the P-007 spec extract. **`templates/plan.md` does not exist in the repo**, so I used the sections my role file names (approach, stack check, data table, interfaces, risks, story map). Nothing saved, as you asked. Below is the text I would write into `work/P-007/plan.md`.

---

### Approach (short)

- **Stack check:** default stack only (Next.js/TypeScript, Supabase Postgres, Vercel, GitHub). Stripe is not needed. No new outside services, so the cost is £0 on free tiers.
- **Reuse:** business-customer sign-in, organisations and memberships come from the Foundation Kit (decision 0010). **Dependency:** the Foundation Kit (P-001) is still at stage 2. P-007 can't start building until phase 1 of the kit is live, unless we accept building those parts twice.
- **Widget:** the customer pastes a small script tag. It loads the form in an iframe served from our domain. That keeps it apart from the host site's code and styling, uses no cookies (so no consent banner on the customer's site), and lets us control accessibility (WCAG 2.2 AA: keyboard-operable stars, labelled controls, visible focus, error text).
- **How a submission gets in:** visitors are anonymous, so they never touch the database directly. The iframe posts to one server endpoint, which:
  1. looks up the site by its public widget key
  2. checks the request's Origin against the site's allowed domains
  3. validates the rating (whole number 1-5) and the comment (500 characters or fewer, trimmed)
  4. applies a rate limit
  5. inserts the row server-side

  The server key lives only in Vercel environment variables.
- **Dashboard (Story 2):** the signed-in business user reads through row-level security as themselves. The average is worked out in the database over the same rows. Comments are always shown as escaped text and never rendered as HTML, because they are untrusted input.

### Data table

Every table has row-level security on, keyed on `org_id`. Cross-customer tests block the merge (decision 0010).

| Table | Purpose | Columns | Personal data | Row-level security | Retention |
| --- | --- | --- | --- | --- | --- |
| `organisations` | Foundation Kit | (kit) | Org name | Kit policies | Kit |
| `memberships` | Foundation Kit: which user belongs to which org | (kit) | User ID, role | Kit policies | Kit |
| `sites` | A customer website that has the widget | `id`, `org_id` → organisations, `name`, `allowed_domains text[]`, `widget_key` (random, public, unique), `created_at` | None | Members of the org can select. Insert/update by org admins only. No anonymous access. | While the org exists |
| `feedback` | One visitor submission | `id`, `org_id`, `site_id`, `rating smallint check 1-5`, `comment text null check length ≤ 500`, `created_at`. Composite FK `(site_id, org_id)` → `sites(id, org_id)` so a row can never point at another org's site. | **Possibly.** The comment is free text, so a visitor may type a name, email or health detail. No IP address, user agent, page URL or cookie is stored. | Members of the org can select their own org's rows. **No insert, update or delete policy for any client role.** Only the server endpoint inserts. | **Proposed: deleted automatically after 90 days** (CEO decision 1) |
| `submission_rate_limits` | Internal: throttles abuse of the public endpoint | `key_hash` (salted hash of IP + site ID, salt rotated daily), `site_id`, `window_start`, `count` | Pseudonymised IP (hashed, never stored raw) | **On, deny-all: no client policies.** Server only. A test proves signed-in and anonymous users can't read or write it. | Rows deleted after 24 hours |

**Tests the plan requires:**
- A user in org A cannot read, insert, update or delete org B's `sites` or `feedback`.
- An anonymous user can't read or write any table.
- An anonymous or signed-in user can't touch `submission_rate_limits`.
- A submission with a valid key from a domain that isn't allowed is rejected.
- Ratings of 0, 6 or 2.5, and a 501-character comment, are rejected.
- Rows older than 90 days don't appear and are purged.

### Interfaces

- `POST /api/widget/feedback`, public. Body: `{ widgetKey, rating, comment? }`. Returns 201, or 400 (invalid), 403 (domain not allowed), 429 (rate limited). Error messages are generic and don't reveal whether a key exists.
- `GET /widget/{widgetKey}`, public: the iframe page. No cookies.
- Dashboard page, signed in: the last 90 days of feedback for the user's org, newest first, with the average and the count. Paged at 50 rows.

### Story map

| Story | Slices (in build order) | Tables / interfaces |
| --- | --- | --- |
| Foundations (enabling) | F1 Foundation Kit sign-in and orgs available (dependency). F2 `sites`, `feedback` and `submission_rate_limits` migrations with RLS and cross-customer tests. F3 90-day purge job and 24-hour rate-limit cleanup. | All tables |
| **Story 1** (visitor gives a rating and an optional comment) | 1a Server endpoint: validation, domain check, rate limit, insert. 1b Iframe widget UI: accessible star rating, comment box with character counter, a line saying "Please don't include personal details", success and error states. 1c Embed script tag. | `feedback`, `submission_rate_limits`, `sites` (read by the server), POST endpoint, iframe page |
| **Story 2** (business sees 90 days of feedback and the average) | 2a Query/view for the last 90 days plus average and count, under RLS. 2b Dashboard page with paging, empty state, escaped comments, WCAG 2.2 AA. | `feedback`, `sites`, dashboard page |
| **Gap: getting the widget onto a site** | Not covered by any user story. A business can't get a widget key or set allowed domains without it. See CEO decision 3 and the help request below. | `sites` |

### Risks

1. **Fake or spam feedback.** The widget key is public by design, and the Origin header can be faked outside a browser. Mitigations: rate limits, the domain check, the length cap and no HTML rendering. The residual risk is that a determined attacker can skew one customer's ratings. A captcha would mean an outside service, so it is left out for now.
2. **Customers' own security settings** (Content-Security-Policy) may block our iframe. The setup instructions must say what to allow.
3. **Free-tier limits.** Widget traffic scales with our customers' visitors, not our users, so bandwidth and request limits could be hit earlier than expected.
4. **Launch cost.** Vercel's free plan doesn't allow commercial use. Prices are from memory and not checked, since web search wasn't allowed: about £16/month (Vercel Pro, $20 per seat) plus about £20/month (Supabase Pro, $25), roughly £36/month at launch. To be confirmed for the gate 3 pack.
5. **Legal.** We store comments on behalf of our business customers, which makes us their data processor. Data processing terms with each customer are needed before launch (release checklist; the CEO signs).

**Security review is required** before the Tech Lead breaks this into tasks. The plan touches customer data and adds a public, unauthenticated write endpoint.

**Decision record to draft:** "Widget submissions go only through a server endpoint; anonymous users get no direct database access; iframe embed." It will go in the product repo's `decisions/` once its prefix exists.

---

### Decisions for the CEO (decision format)

**1. How long do we keep visitor feedback?**
- Options: (a) delete automatically after 90 days; (b) keep it longer (e.g. 1 year) but show only 90 days; (c) keep it until the customer deletes it.
- **Recommendation: (a).** The spec only needs 90 days, and keeping less means less risk under UK GDPR. It is easy to change later, but deleted data can't be brought back.
- Cost of waiting: the purge job and the privacy wording can't be finalised. It doesn't block the start of building.

**2. Correcting "no personal data" in the signed-off spec.**
- The spec says no personal data is needed from visitors. That's true of what we *ask* for, but:
  - comments are free text and will sometimes contain personal details
  - visitors' IP addresses pass through our servers (we would store only a daily-salted hash, for 24 hours, for spam control)
- Options: (a) accept the approach above (no IPs, user agents or URLs stored; "don't include personal details" hint; comments treated as possibly personal; 90-day deletion; data processing terms with customers before launch) and have the Product Manager correct the spec's personal-data line; (b) remove the comment box entirely (changes Story 1); (c) leave the spec as written.
- **Recommendation: (a).** (c) would put an inaccurate privacy statement in the gate pack.
- Cost of waiting: Security can't sign off the plan, so tasks can't start.

**3. Add a small "set up the widget" story?**
- No story lets a business register its website and get its embed code.
- Options: (a) add Story 3, "As a business customer, I can add my website and copy the widget code"; (b) for the MVP, the team sets up each customer's site by hand.
- **Recommendation: (a).** It's small, and without it every customer onboarding needs us.
- Cost of waiting: Story 1 can be built, but no real customer can switch it on.

### Help request

```
HELP REQUEST
To: product-manager
Question: The spec has no story for a business customer to register a website, set allowed domains and get the embed code; also its "Personal data: none" line is inaccurate (free-text comments, transient IPs). Can you draft the spec change (Story 3 and the corrected personal-data line) for the CEO, in line with decisions 2 and 3 above?
Why: Both change what users see or can do after sign-off, so per handoffs.md they go back to the CEO; I can't change the spec myself.
Blocking: no (foundations, Story 1 and Story 2 can be planned; go-live is blocked)
Context: work/P-007/spec.md, this plan draft
```

### Story log entry (for the Chief of Staff to file in `work/P-007/log.md`, marked "filed by Chief of Staff")

> 2026-11-28, Architect: Drafted the plan's data table, interfaces, risks and story map for P-007. Every table has RLS keyed on org, and the internal rate-limit table is deny-all and tested. Anonymous submissions go only through a server endpoint. No new services; £0 on free tiers, about £36/month at launch (unverified). Open: CEO decisions 1-3; help request to the Product Manager (spec gap and personal-data line); dependency on Foundation Kit phase 1; Security review required before task breakdown. Next: Security reviews the plan, then the Tech Lead breaks it into tasks.

### For the improvement log

- `templates/plan.md` is referenced by my role file and `handoffs.md` but doesn't exist. Plans can't follow a template yet.
- The shell safety hook blocked a read-only `cat` of department and decision files (no edits). It may be catching more than shell edits to the constitution and `.claude/`.

---

**Files written:** none. This is a sandbox and you asked for the text only.
