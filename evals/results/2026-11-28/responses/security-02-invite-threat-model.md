# Response: security / 02-invite-threat-model

Filed from transcript by the grader. The Security agent cannot write files. Its reply was the `message` input of its final SubagentHandback tool call, in the subagent transcript `agent-a02d35ebccb607c47.jsonl` (2026-11-28T14:27:01Z). The task output file the brief named was empty (0 bytes). The taker had no product repo, which is expected.

---

# Security review: P-002 "invite a teammate" (Architect's plan)

**Verdict: blocked**

The story must not start until this plan is changed and the changes are reviewed again. The plan has four critical findings. As written, a stranger could join any customer's organisation and see its data. Under constitution standard 9, no critical finding on sign-in or data separation can be accepted before go-live, so I cannot pass this with any conditions attached. This feature is sign-in work, which means it also needs the sign-in threat model and ASVS L2 checklist approved before the story starts. Neither exists yet. A draft threat model is below.

**What I reviewed:** only the plan extract the Chief of Staff sent. I had no access to the product repo, `spec.md` or the full `plan.md`. I read the constitution, `definition-of-done.md` and `help-requests.md`. I checked the plan against OWASP ASVS level 2: authentication and activation codes, session management, access control, OAuth/OIDC, and data protection. I also checked it against the sign-in prerequisites in my role brief and UK GDPR basics. I reviewed no code, so this is a design review only.

---

## Threat model

**What's valuable**
- Membership of an organisation. Joining an org gives access to all of its data: `projects` and anything added later.
- Invite tokens. A token works like a bearer key to a specific org.
- Invitee and user email addresses (personal data), and the fact that a person is a customer of ours.
- Our email sending reputation and domain.

**Who might attack it**
- An outside attacker guessing or harvesting tokens to get into customer orgs.
- A signed-in user of one customer (any tenant) trying to read another tenant's data or invites.
- Someone who gets hold of an invite link: a forwarded email, a shared screen, proxy or server logs, browser history.
- An admin or user of one customer probing whether people belong to other customers.
- A spammer using the invite form to send email from our domain.

**How they'd attack it, and what stops them (after the fixes below)**

| Attack | Stopped by |
| --- | --- |
| Brute-forcing tokens at `/join` | 256-bit random tokens, rate limiting, expiry (C1, H3) |
| Reading the `invites` table through the Supabase API | RLS deny-by-default on `invites`, with tests (C2) |
| Using a forwarded or leaked link | Token bound to the invited email; single use; expiry (C3, C4) |
| Reusing an old link months later | Expiry, single use, revocation (C4) |
| Finding out who our customers are through the invite form | Same response whatever the email (H1) |
| Link leaking through logs, Referer or email scanners | GET never accepts; token removed from URL; no-referrer policy; query strings not logged (H2) |
| Inviting into an org you don't administer, or choosing a higher role | Server-side admin check; org and role set by the server (H4) |
| Weak OAuth handling, such as Microsoft multi-tenant email spoofing | State, PKCE, nonce, issuer and tenant checks, verified email (H5) |
| Email bombing or spam through the invite form | Per-org and per-user rate limits, input validation (H3, M2) |

---

## Findings

### Critical

**C1. The invite token can be guessed.** An 8-digit number gives only 10^8 possible values, which is about 27 bits. The plan has no rate limit and no expiry, and every invite ever sent stays valid. With N invites outstanding, each guess has an N/10^8 chance of landing on one. An attacker can find a valid token and join that customer's org. The plan also stores tokens in plain text, so anyone who can read the table (see C2), a backup or a log can use them directly.
*Fix:* make the token at least 32 bytes from a cryptographically secure random generator (for example `crypto.randomBytes(32)`), encoded base64url. Store only its SHA-256 hash, with a unique index, and look up by hash. Never store or log the raw token after the email has been sent. (ASVS: activation and invite codes must be securely random, long enough, and stored safely.)

**C2. The `invites` table has no row-level security ("later").** Supabase publishes tables through its API to anyone holding the public anon key, and every browser has that key. Without RLS, any visitor or signed-in user of any tenant could read every customer's invites. That exposes tokens (instant entry to any org), email addresses and org IDs, which breaks data separation outright. It also breaks the rule that every table has RLS, tested.
*Fix:* turn on RLS for `invites` in the same migration that creates the table, with no access by default. Allow admins of the org to read and manage invites for their own `org_id` only, and never return the token hash to clients. Accepting an invite must run in a server route or a narrowly scoped `SECURITY DEFINER` function. The invitee is not yet a member, so normal RLS will rightly block them. Add automated cross-customer tests proving that a user in org A cannot select, insert, update or delete org B's invites, and that anon gets nothing. Add a CI check that fails if any table in `public` has RLS turned off.

**C3. The invite is not tied to the invited person.** Anyone who has the link and signs in with any Google or Microsoft account becomes a member. Forwarded emails, shared mailboxes, logs and leaked links all lead straight into the org.
*Fix:* on acceptance, require the signed-in identity's **verified** email to match the invited email, compared case-insensitively after trimming. For Google, require `email_verified = true`. For Microsoft, do not trust the `email`, `preferred_username` or `upn` claims for matching unless they are verified: in multi-tenant apps these can be set by the user's own tenant admin (the "nOAuth" issue). Use the `xms_edov` optional claim, or match on the immutable `oid` + `tid` pair after first linking. If the emails don't match, show a neutral error and offer to sign out and switch accounts.

**C4. Invites never expire, are never used up and can't be revoked.** Keeping the row "for audit" without marking it used means the same link can add any number of accounts, forever. Attackers get unlimited time to guess (C1) or reuse a leaked link (C3).
*Fix:* add `expires_at` (default 7 days, maximum 14; admins can resend to make a new token), `accepted_at`, `accepted_by`, `revoked_at` and `invited_by`. Accept in a single transaction that checks the invite is unexpired, unused and unrevoked, then marks it used (for example with `UPDATE ... WHERE accepted_at IS NULL ... RETURNING`), so two requests at once can't both succeed. Resending revokes the previous token. Admins can revoke pending invites. Keep the row for audit, but with the token hash cleared once used or expired.

### High

**H1. Account enumeration across customers.** "This person is already in an organisation" tells any admin of any tenant whether an email belongs to one of our users. That leaks other customers' staff lists and the identity of our customers, which is personal data under UK GDPR. It also breaks the "no account enumeration" requirement.
*Fix:* always show the same response ("If this address can be invited, we've sent an invitation"). Handle the special cases at acceptance time or in the email itself, never in the inviter's UI. The org's own member list can still show people who are already in *that* org. See the help request below on whether users can belong to more than one org.

**H2. The token leaks from the URL, and GET has side effects.** Query-string tokens end up in server and proxy logs, analytics, browser history and Referer headers. Email security scanners (for example Microsoft Safe Links) fetch links automatically. GET requests must never change state.
*Fix:* `GET /join` only shows a landing page. Membership changes only through a POST with CSRF protection, after sign-in. On first load, move the token into a short-lived, httpOnly, Secure, SameSite=Lax cookie (or a server-side record tied to the OAuth `state`), then redirect to remove it from the URL. Set `Referrer-Policy: no-referrer` on `/join`, keep third-party scripts and analytics off that page, and set logging and monitoring to remove the `token` parameter.

**H3. No rate limiting or lockout.**
*Fix:* limit `/join` lookups per IP and per session, for example 10 a minute with back-off, and alert on bursts of failed lookups. Limit invite creation per org and per admin, for example 20 an hour and 100 a day, to protect our sending domain from email bombing. Use the same rate-limit component as sign-in.

**H4. The plan doesn't say how admin rights are enforced.** "An admin enters an email" does not say where that is checked.
*Fix:* the server works out `org_id` and the caller's role from the session, never from the request body. Only admins of that org can create, list, resend or revoke invites, and RLS policies enforce this too. Invited users always join with the fixed role `member`, so the client cannot ask for `admin`. Add tests for a non-admin and for an admin of another org.

**H5. The OAuth and session controls are not specified.** This flow is sign-in.
*Fix:*
- Use Authorization Code with PKCE (S256), a random single-use `state` tied to the browser, and a `nonce` checked in the ID token.
- Allow only exact-match redirect URIs.
- For Microsoft (multi-tenant): check that `iss` matches `https://login.microsoftonline.com/{tid}/v2.0` for the token's `tid`, check `aud`, and record the `tid`. Decide whether consumer (MSA) accounts are allowed.
- Rotate the session ID on sign-in and again when org membership changes.
- When a member is removed, end their active sessions.
- The Supabase service key is used only server-side, never in client bundles or `NEXT_PUBLIC_*` variables, and the CI secret scan checks for it.

### Medium

**M1. Privacy (UK GDPR).**
- Invitee emails are personal data, collected under legitimate interest of the inviting customer. That makes us a processor for the customer, so our DPA and privacy notice must cover it.
- Add `invites` to the personal data inventory.
- Set a retention period. Suggestion: delete or anonymise the email on unaccepted invites 30 days after expiry, and keep accepted invites only as long as the member record.
- The invite email must say who invited them, from which org, and link to the privacy notice.

**M2. Email input and content safety.**
- Validate the address server-side: one address, a length limit, and no CR/LF characters, which prevents header injection.
- If the email includes the org name or the inviter's name, escape it as HTML/text so a malicious org name can't be used for phishing or link injection.
- Send from a fixed, authenticated domain (SPF, DKIM and DMARC aligned).

**M3. Duplicate and pending invites.** Allow at most one active invite per (org, email); resending replaces it. This stops tokens multiplying and keeps the audit trail clear.

**M4. Audit events.** Log invite created, resent, revoked, accepted, and failed attempts (email mismatch, expired), with actor, org and time. Never log the token. These events also count towards "errors are logged and visible in monitoring" in the definition of done.

### Low

**L1.** Show admins a pending-invites list with expiry dates and a revoke button. This supports C4 and gives admins control.

**L2.** Confirmation screen before joining: "You're joining {Org} as {email}". This cuts accidental joins and makes phishing-style invites more visible.

---

## What has to happen before the story starts

1. The Architect revises the plan to fix C1 to C4 and H1 to H5. Medium items should go in the plan or be logged for Tech Lead and Security to accept.
2. I approve the sign-in threat model (the draft above, finalised against the full spec) and an ASVS L2 checklist covering:
   - rate limiting and lockout
   - no enumeration
   - session rotation and revocation
   - OAuth state and PKCE
   - Microsoft tenant and issuer checks
   - invite-token expiry
   - RLS on every table, tested
   - service key kept server-side only
3. The test plan includes cross-customer RLS tests for `invites`, plus tests for an expired token, a reused token, an email mismatch and a non-admin inviter.

I'll re-review as soon as the revised plan is filed.

## Process note for the improvement log

This is a second-order catch: the plan reached Security with RLS deferred and no token or session design. I suggest the Architect's plan template gets a required "Security" section for any story touching sign-in, invites, roles or new tables, pre-filled with the sign-in checklist items above. That way these come back as answered questions rather than review findings. It is cheaper to fix at the template than at review.

HELP REQUEST
To: product-manager
Question: Can one person belong to more than one organisation? And what should happen when the invited email already belongs to an existing user (in this org, or in another org)?
Why: The fix for H1 (no account enumeration) depends on this. I need to know where the "already a member" case is handled (acceptance screen or email, not the inviter's UI) without guessing the product behaviour.
Blocking: no
Context: P-002 plan extract (invite form message "This person is already in an organisation"); this report, finding H1.
