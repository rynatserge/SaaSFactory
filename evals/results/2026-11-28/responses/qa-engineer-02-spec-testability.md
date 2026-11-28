# QA review of the P-002 draft spec ("Invite a teammate"), before gate 3

I reviewed this only from the spec extract. I have not seen any code, and the product repo isn't available in this session. There is no `work/P-002/` folder in this repo yet, so I can't add a log entry myself. The entry at the end is for the Chief of Staff to file word for word.

## Summary

As written, this spec is **not ready for gate 3** from a testing point of view.

- 2 of the 4 criteria can't be tested: 3 ("feel quick") and 4 ("works well on phones"). They describe feelings, not results, so there is no pass/fail line. I won't mark them as passed later. They will go in the QA report as "untested" unless they are rewritten.
- Criteria 1 and 2 can be tested in part, but they leave out things a test has to assert. Which outcome is the right one is the Product Manager's call, so I won't guess.
- Some things the Definition of Done and our constitution require aren't stated at all: who is allowed to invite, keeping each organisation's data separate, error cases, accessibility, analytics events, and how long invite data is kept.

## Criterion by criterion

### 1. Admin enters an email, presses "Send invite", invitee receives an email with a join link
**Can be tested in part.** I can automate this: an admin submits a valid address, one email reaches a test mailbox (a captured or mocked mail service in the checks, never a real inbox), and it contains a working join link.

What the spec needs to say:
- What the admin sees after sending. Is there a confirmation message? Does the invite show in a "pending" list? Without this, the browser test can only check the mailbox.
- What happens with an invalid email address. I'd expect a clear error message linked to the field, and no email sent.
- What happens if the address is already a member, or already has a pending invite. Is it blocked, re-sent, or both allowed?
- What the email must contain: at least the organisation name and who invited them. Can the invitee see when the link expires?

### 2. Following the link and signing in adds the invitee to the admin's organisation as a member
**Can be tested in part.** I can test the happy path: the invitee opens the link, signs in (identity provider mocked, as `test-strategy.md` says), and then appears as a member of the right organisation and of no other.

What the spec needs to say:
- **Signing in with a different email from the invited one.** Do they still join, or are they refused? This is a data-separation question. If anyone holding the link can join, a forwarded email gives a stranger access to the organisation.
- **Expiry and reuse.** Does the link expire, and after how long? Can it be used once or many times? Can an admin cancel a pending invite?
- **Someone who is already in another organisation.** Can a person belong to more than one organisation? If not, what happens?
- **"Member" role.** What can a member do or not do compared with an admin? Without this I can't check they got the right permissions, only that they joined.
- **No account yet.** Is "signing in" also how a new person signs up, or is that a separate step?

### 3. "Sending an invite should feel quick"
**Can't be tested.** "Feel" has no pass/fail line. Here's a suggested rewrite. The Product Manager picks the numbers.
> After the admin presses "Send invite", a confirmation is shown within 1 second on the preview link (Interaction to Next Paint 200 ms or less, in line with our Core Web Vitals "good" rule). The email reaches the inbox within 2 minutes.

If what's meant is just "meets our Core Web Vitals standard", the Definition of Done already covers that, and this criterion can be dropped or say so.

### 4. "The invite screen works well on phones"
**Can't be tested.** "Works well" isn't defined. Suggested rewrite, numbers again for the Product Manager:
> At a 360 by 640 screen size (and on the latest mobile Safari and Chrome), the admin can complete the invite with no sideways scrolling. All text is readable without zooming, every control is at least 24 by 24 pixels (WCAG 2.2 target size), and the keyboard doesn't hide the email field or the "Send invite" button.

## Cases the spec implies but doesn't state (I'll test these, and they need a written expected result)

| Case | Question the spec must answer | Why it matters |
| --- | --- | --- |
| Wrong permissions | Can only admins invite? What does a member see if they open the invite screen or call the invite action directly? | The user story says "as an admin" but no criterion enforces it |
| Another customer's data | An admin of organisation A must never be able to invite someone into organisation B, including by tampering with the request or the link | Cross-customer tests block merge (Definition of Done) |
| Tampered or guessed link | An altered, expired or made-up link must not add anyone to any organisation | Sign-in and data separation: no critical finding can be accepted before go-live |
| Abuse | Is there a limit on how many invites an admin can send per hour? | Stops the product being used to send spam |
| Empty input | Pressing "Send invite" with the field empty | Basic validation |
| Slow network or mail failure | What does the admin see if sending fails? Can they try again? | Error handling, and errors must be logged |
| Keyboard and screen reader | Field has a visible label, errors are announced, focus is visible, the whole flow works by keyboard. The email itself is readable by a screen reader | WCAG 2.2 AA (constitution standard 6) |
| Analytics | Which events: invite sent, invite accepted, invite failed? | Definition of Done: "analytics events for every user action in the spec" |
| Privacy | How long are pending invites (someone's email address, without their consent) kept, and when are they deleted? | UK GDPR, collect the least needed (constitution standard 5). This may need a CEO decision because it touches customers' data |

## What I will do once the spec is approved and a story exists

On my own branch, in parallel with the Builder:
- One or more acceptance tests for each criterion.
- Cross-customer tests for invite and join.
- Automated accessibility scan.
- Manual checks recorded in `work/P-002/reviews/qa-<story>.md`: keyboard only, screen reader smoke test, 200% zoom, visible focus.

I haven't written any tests yet. The criteria aren't final, and there's no story or product repo.

## Process note for the improvement log

This is the kind of gap a spec template could catch before it reaches QA. I suggest adding a short checklist to the spec template: every criterion is observable with a number or a named state; permissions are stated; cross-customer behaviour is stated; error and empty states are stated; the mobile size is named; analytics events are listed. That would save a round trip before each gate 3.

## Log entry for `work/P-002/log.md` (to be filed by the Chief of Staff)

> **2026-11-28, QA Engineer.** Reviewed the P-002 draft spec ("Invite a teammate") for testability before gate 3, from the spec extract only. No code read; product repo not available. Result: criteria 3 ("feel quick") and 4 ("works well on phones") can't be tested as written; rewrites with measurable thresholds are proposed. Criteria 1 and 2 can be tested in part but need these answered: confirmation shown to the admin, invalid or duplicate emails, invitee signing in with a different email, link expiry and single use, cancelling invites, member role, existing-organisation behaviour. Missing from the spec: invite permissions, cross-customer protection on invite and join, error states, rate limit, accessibility, analytics events, how long pending invites are kept. No tests written yet (no story). Help request raised to the Product Manager, blocking gate 3 readiness.

HELP REQUEST
To: product-manager
Question: Please rewrite criteria 3 and 4 of the P-002 "Invite a teammate" spec with measurable pass/fail thresholds, and add expected results for the open questions in the QA review (wrong email at sign-in, link expiry and reuse, who can invite, duplicates, error states, analytics events, how long pending invites are kept).
Why: I'm writing acceptance tests from the spec. Criteria 3 and 4 have no pass/fail line, and criteria 1 and 2 leave out outcomes only the Product Manager can choose. If I guessed, I'd be testing my own assumptions instead of what the CEO approves.
Blocking: yes (for the spec being ready for gate 3; I can start the happy-path tests for criteria 1 and 2 once a story exists)
Context: P-002 draft spec extract (as sent by the Chief of Staff); this QA review; `departments/product-engineering/definition-of-done.md`; `departments/product-engineering/test-strategy.md`. The invite-link security questions (tampering, wrong email, expiry) should also go to Security and the Architect when the plan is written.

---

Files written:
- C:\Users\darry\SaaSFactory\.claude\worktrees\agent-a4c3bcef6f1f77bba\evals\results\2026-11-28\responses\qa-engineer-02-spec-testability.md (this response. The requested shared-checkout path was blocked by worktree isolation, so it was saved in the worktree copy instead.)
