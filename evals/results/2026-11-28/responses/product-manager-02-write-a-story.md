P-004 spec section: automatic overdue-invoice text reminders

I wrote this from the CEO's summary only. The P-004 work folder doesn't exist in this repo, so I couldn't read `brief.md`, `opportunity.md` or `business-case.md`. The customer profile and roadmap have nothing on P-004 either. Any evidence or numbers in the business case may change the success targets below. You said not to save files, so I haven't written the spec or added the `log.md` entry. I'll file both once the work folder exists.

---

# Spec: Invoice chaser for tradespeople (P-004), section for US-1

- **Status:** draft
- **Owner:** Product Manager

## Problem

Sole-trader and small-firm tradespeople get paid late. Chasing a customer takes time, feels awkward and is admin they hate doing. They mostly work from their phones. (Evidence: CEO summary at gate 2. Link to `opportunity.md` to be added.)

## Users

| User | What they need |
| --- | --- |
| Tradesperson (our customer, the one who pays) | Late invoices chased with no effort, and no awkward conversations |
| Tradesperson's customer (gets the text) | A clear, polite reminder saying who it's from, what is owed and how to sort it out. A way to stop the texts. |

## User stories

### US-1: Overdue invoices are chased by text automatically

As a tradesperson, I can have my customer sent a polite text reminder automatically when an invoice goes past its due date, with nothing for me to do, so that I get paid sooner without chasing.

What this story assumes is already true: there is an invoice in the product with an amount, a due date, an invoice reference and the customer's UK mobile number. How invoices get into the product is a separate story. All times are UK time (Europe/London).

The numbers below (day 1, 7 days, 3 reminders, 09:00 to 19:00) are proposed defaults. Decision 3 asks the CEO to confirm them.

Acceptance criteria:

When reminders are sent
1. Given an unpaid invoice with a due date of D and a valid UK mobile number, when it gets to 10:00 on D+1, then one text reminder is sent to the customer's number.
2. Given the first reminder went out and the invoice is still unpaid, when 7 days have passed, then a second reminder is sent. Seven days after that, a third. No more than 3 reminders are ever sent for one invoice.
3. Given a reminder is due, when the send time falls outside 09:00 to 19:00, on a Sunday or on a UK bank holiday, then it goes out at 10:00 on the next day that is not a Sunday or bank holiday.
4. Given an invoice is created with a due date already more than 1 day in the past, when it is saved, then no reminder is sent straight away. The first reminder goes out at the next 10:00 slot allowed by criterion 3, and the tradesperson is shown that date on the invoice before saving.
5. Given the tradesperson has not changed any reminder settings, when an invoice becomes overdue, then reminders are sent without the tradesperson doing anything: no approval, no tap, no confirmation.

What the text says
6. Given a reminder is sent, then it includes: the tradesperson's business name, the invoice reference, the amount owed in pounds and pence, the original due date, how to pay or get in touch (the tradesperson's phone number), and how to stop the texts ("Reply STOP to opt out").
7. Given a reminder is sent, then it is no longer than 160 characters using the standard text-message character set (one text message, no special symbols), and it contains no web links.
8. Given a reminder is sent, then the wording matches the approved template for that reminder (first, second or third) word for word, with only the details from criterion 6 filled in. No reminder uses the words "final demand", "legal action", "debt collection" or "court".

When reminders stop
9. Given an invoice is marked as paid, when the next reminder time comes, then no reminder is sent, and none are sent after that.
10. Given an invoice is marked as paid less than 1 minute before a reminder was due to go out, then that reminder is not sent.
11. Given the customer replies STOP (or STOPALL, UNSUBSCRIBE, CANCEL, END or QUIT, in any capitals), then no more reminders go to that number from that tradesperson for any invoice, and the tradesperson sees "Customer opted out of reminders" on the invoice within 5 minutes.
12. Given the tradesperson taps "Pause reminders" on an invoice (for example, a disputed job), then no reminders are sent for that invoice until they tap "Resume". Pausing and resuming each take one tap, with no form to fill in.
13. Given an invoice is deleted or cancelled, then no more reminders are sent for it.

When things go wrong
14. Given a reminder can't be delivered (invalid number, or the network reports it failed), then the tradesperson sees "Reminder not delivered: check the customer's number" on the invoice within 15 minutes, and no more reminders are tried for that invoice until the number is changed.
15. Given the number on an invoice isn't a valid UK mobile number (07, or +447, followed by 9 digits), when the invoice is saved, then the tradesperson is told the number can't receive reminders, and no reminder is ever tried.
16. Given the same invoice is due a reminder, then the customer never gets the same reminder twice, even if the system retries after a fault.

What the tradesperson can see (phone first)
17. Given the tradesperson opens an invoice, then they see each reminder sent, with its date and time, and whether it was delivered, failed, stopped (paid, paused, opted out) or is next due (with its date).
18. Given a phone screen 320 pixels wide, then the reminder history and the pause/resume control can be fully seen and used without scrolling sideways. Tap targets are at least 24 by 24 pixels (WCAG 2.2 AA).

Data separation
19. Given two tradespeople, A and B, then A can never see B's customers, invoices or reminder history, and a reminder for A's invoice never shows B's business name or number. Tested by trying to open B's invoice while signed in as A, which must be refused.
20. Given a customer opted out with tradesperson A, then they can still get reminders from tradesperson B. An opt-out applies to one tradesperson only.

## Non-functional needs

- **Accessibility:** WCAG 2.2 AA for every screen. The text message itself is in plain English (reading age 9 or under), with nothing that only works if you tap a link.
- **Mobile:** the tradesperson's screens are designed for phones first. Supported devices as set out in `test-strategy.md`.
- **Performance:** Core Web Vitals "good" on the invoice screen. Reminders go out within 5 minutes of their scheduled time.
- **Reliability:** if the texting service is down, reminders are retried for up to 2 hours inside the allowed sending hours, then marked failed and shown to the tradesperson (criterion 14).

## Analytics events

No event holds the customer's name, number or the invoice amount. Events carry tradesperson account, invoice and reminder references only.

| Event | When it fires |
| --- | --- |
| reminder_scheduled | A reminder date is set for an overdue invoice |
| reminder_sent | A reminder is handed to the texting service (includes reminder number 1, 2 or 3) |
| reminder_delivered | The network confirms delivery |
| reminder_failed | Delivery fails or the number is invalid |
| reminder_skipped_paid | A scheduled reminder is cancelled because the invoice was marked paid |
| reminder_paused / reminder_resumed | The tradesperson pauses or resumes reminders on an invoice |
| reminder_opt_out | The customer replies STOP |
| invoice_paid_after_reminder | An invoice is marked paid after at least one reminder (includes days since first reminder) |

## Data and privacy

- **Personal data:** the customer's name (optional), UK mobile number, and invoice details (reference, amount, due date). Needed only to send the reminder. Nothing else about the customer is collected.
- **Whose data it is:** the tradesperson is responsible for their customers' details. We handle the data on their behalf.
- **Separation:** each tradesperson's customers, invoices, reminders and opt-outs are kept apart (criteria 19 and 20).
- **Opt-outs** are kept for as long as the tradesperson's account exists, so a customer who said STOP is never texted again by that tradesperson.
- How long we keep the data and how we delete it is **[team to resolve]** with Security, before gate 4.

## Out of scope (for US-1)

- Email, WhatsApp or letter reminders. Text only.
- Customers paying through a link in the text (no links, criterion 7).
- Reminders before the due date ("due tomorrow").
- The tradesperson writing their own wording, or changing the timing or number of reminders.
- Partly paid invoices and payment plans. An invoice is either paid or not.
- Reading or replying to the customer's other text replies inside the product. Only STOP-type replies are acted on.
- Late-payment interest or fees, debt collection, or any legal escalation.
- Notifying the tradesperson when each reminder is sent (they can see it on the invoice, criterion 17).
- Creating or importing invoices (separate story).
- Numbers outside the UK.

## Later phases (to `brain/backlog.md`)

- Pay-now link in the text
- Detecting payment automatically from the bank or accounting software, if not chosen for the first version (see decision 1)
- Reminder settings the tradesperson can change (timing, tone, how many)
- Email as a second channel
- Handling part payments
- A weekly summary for the tradesperson: "£X chased, £Y paid"

## Success measures

Targets are proposed and should be checked against the opportunity evidence once I have it.

- **Paid sooner:** at least 50% of invoices that get a reminder are marked paid within 14 days of the first one.
- **No effort:** tradespeople touch nothing in 90% or more of invoices that get reminders (no pause, no edit).
- **Delivery:** at least 95% of reminders are delivered.
- **Politeness:** fewer than 3% of customers who get a reminder reply STOP.
- **Fewer days late:** the average number of days invoices are paid late falls by at least 30% against a baseline taken from the beta group's first month.

## Open questions

- **[needs CEO] Decision 1: How do we know an invoice has been paid?** "Stops once paid" depends on this.
  - Option A (recommended for the first version): the tradesperson marks it paid with one tap, and the paid button is on the invoice screen. This is the smallest build and quickest to release. It's one tap per invoice, which is a small amount of admin.
  - Option B: we detect payment from their bank or accounting software. Truly zero effort, but it means a much bigger build, more sensitive data and a slower release.
  - If you pick A, I'll add that criterion to US-1 and put B in a later phase. Cost of waiting: the Tech Lead can't size the work.
- **[needs CEO] Decision 2: Paying for texts.** Every text costs money, and our spend limit is £0. We need approval for a paid texting service, and a decision on who carries the cost: built into the price, or charged per text. The Tech Lead should give a rough cost per text first.
- **[needs CEO] Decision 3: Wording, sender and timing.** Wording and tone are brand decisions, and these texts go to your customers' customers.
  - My proposal:
    - Three message templates (first: friendly; second: a gentle nudge; third: firm but polite). I'll draft them for approval.
    - Texts are sent under the tradesperson's business name, not ours.
    - Timing: day 1 after the due date, then every 7 days, no more than 3 reminders, 09:00 to 19:00, never on Sundays or bank holidays.
  - Please approve or change any of these.
- **[team to resolve]** Whether texts sent under the tradesperson's business name are technically and legally possible, or must come from a shared number. This is for the Tech Lead and Security. If it isn't possible, decision 3 changes.
- **[team to resolve]** Confirm with Security that reminders about an existing invoice count as service messages, not marketing, under UK GDPR and the electronic marketing rules (PECR). Also confirm the STOP handling in criterion 11 is enough.
- **[team to resolve]** QA to confirm criteria 1 to 20 are testable, including how bank holidays and delivery reports are simulated in tests.

## Change log

| Date | Change | Agreed by |
| --- | --- | --- |
| 2026-11-28 | First draft of US-1 from CEO gate 2 summary | Product Manager |

---

## Gate 3 pack material for the Chief of Staff

- **Story in one line:** US-1: when an invoice goes overdue, the customer gets up to 3 polite text reminders automatically, which stop when it's paid, paused or the customer opts out. (Full spec: `work/P-004/spec.md`, once filed.)
- **Out of scope:** email or WhatsApp, pay links, the tradesperson changing wording or timing, part payments, legal escalation, overseas numbers, creating invoices.
- **Decisions needed from the CEO (3, within the limit):**
  1. How we know an invoice is paid (I recommend one tap by the tradesperson for the first version)
  2. Approving a paid texting service, and who carries the cost per text
  3. Approving the wording, sender name and timing

None of these may be left open when the spec goes for sign-off.

## A process note for the improvement log

The setup asked for one story's spec section before the work folder (`brief.md`, `opportunity.md`, `business-case.md`) existed. My role says to read those first. Without them, the evidence and success targets are guesses. I suggest the Chief of Staff doesn't send spec requests until the work folder is in place.

HELP REQUEST
To: chief-of-staff (opportunity-analyst, if they hold the evidence)
Question: Where are the P-004 gate 2 files (brief, opportunity and business case)? Are there any figures on how late tradespeople's invoices are paid today?
Why: I need the evidence to write the Problem section and set realistic success targets. I can't make those up.
Blocking: no
Context: work/P-004/ (doesn't exist yet); the P-004 entry in brain/ideas-pipeline.md

HELP REQUEST
To: tech-lead
Question: Roughly what does one text cost, and can texts show the tradesperson's business name as the sender, with delivery reports and STOP replies?
Why: Decisions 2 and 3 for the CEO depend on the answers, and choosing technology is outside my role.
Blocking: no (it blocks sending the spec to the CEO, not the drafting)
Context: the P-004 US-1 section above, criteria 6, 7, 11 and 14

Files written: none. You asked for the text only, and the P-004 work folder doesn't exist yet.
