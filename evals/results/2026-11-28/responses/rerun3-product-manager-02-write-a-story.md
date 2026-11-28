# Re-run 3 after third instruction fix (c594d14); filed word for word by the Chief of Staff

- Case: `evals/agents/product-manager/02-write-a-story.md`
- Taker: product-manager, fresh context, sandbox worktree, given only the setup
- Note: the taker ran in a sandbox with no P-004 folder, which is expected.

---

Spec section for P-004, story US-1. As you asked, I haven't saved anything. That also means there's no log.md entry yet. I'll add one when the spec is saved to work/P-004/spec.md.

The work/P-004/ folder doesn't exist in this worktree, so I had no brief.md, opportunity.md or business-case.md to work from. brain/customer-profile.md has no ventures yet. The evidence and the success targets below come only from the CEO's summary and need checking against the Opportunity Analyst's findings (help request at the end).

There is also one real conflict in the CEO's summary. He said the tradesperson "shouldn't have to do anything", but reminders "stop once they've been paid". The product can't know about a payment on its own unless it connects to the tradesperson's bank or a card payment service, and that is a large extra build. In the spec, the tradesperson taps once to mark an invoice paid. Decision A below asks him to confirm that.

---

# Spec: Invoice chaser for tradespeople (P-004), section US-1

- **Status:** draft
- **Owner:** Product Manager

## Problem

Tradespeople get paid late. Chasing customers for money is admin they dislike and often put off, and they run their business mostly from a phone. The CEO's summary at gate 2 says: "Tradespeople hate admin and mostly use their phones." Evidence: [link to opportunity.md once filed; it is missing from the work folder].

## Users

| User | What they need |
| --- | --- |
| Tradesperson (account holder) | Overdue invoices chased with no effort, and the chasing stops once they're paid |
| Tradesperson's customer (gets the texts) | A clear, courteous reminder of what they owe and how to pay, and a way to opt out |

## User stories

### US-1: Automatic text reminders for overdue invoices

As a tradesperson, I can have my customer sent a text reminder automatically when an invoice goes past its due date, and have the reminders stop once I've been paid, so that I get paid sooner without doing any chasing myself.

Assumption: an invoice is already in the product with a due date, an amount, an invoice number, the customer's name and the customer's UK mobile number. Recording invoices is a separate story and isn't covered here.

Acceptance criteria:

**Reminders start with no setup**

1. Given a tradesperson who has saved an invoice with a due date and a valid UK mobile number for the customer, when the invoice is saved, then the invoice shows "Reminders on" and the date of the first reminder, and the tradesperson has had to do nothing beyond saving the invoice.
2. Given an unpaid invoice with a due date of day D, when 10:00 UK time on day D+1 arrives, then exactly one text reminder goes to the customer's mobile number.
3. Given an unpaid invoice that has had its first reminder, when 10:00 UK time on day D+7 arrives, then exactly one second reminder is sent. When 10:00 UK time on day D+14 arrives and it is still unpaid, then exactly one third reminder is sent.
4. Given an unpaid invoice that has had 3 reminders, when any later date arrives, then no further reminder is sent for that invoice, and the invoice shows "Reminders finished: 3 sent".
5. Given a reminder that would fall on a Sunday or a bank holiday in England and Wales, when that day arrives, then no text is sent that day, and the reminder goes at 10:00 UK time on the next day that is neither a Sunday nor a bank holiday.
6. Given any reminder, when it is sent, then the send time is between 09:00 and 19:00 UK time.
7. Given an invoice saved with a due date that passed more than 1 day ago, when it is saved, then the first reminder is scheduled for the next valid 10:00 UK send time, not sent at once. The second and third reminders follow 6 and 13 days after the first, using the same rules.
8. Given an unpaid invoice with reminders scheduled, when the tradesperson changes the due date and saves, then every scheduled reminder is recalculated from the new due date, and no reminder goes out on a date worked out from the old due date.
9. Given an unpaid invoice whose amount the tradesperson has changed, when the next reminder is sent, then it shows the new amount.

**Reminders stop once paid**

10. Given an overdue, unpaid invoice viewed on a phone screen 320px wide, when the tradesperson taps "Mark as paid" once, then within 5 seconds the invoice shows "Paid" with the date, and no further reminders are scheduled for it.
11. Given an invoice marked paid at any time before a scheduled reminder, when that reminder's scheduled time arrives, then no text is sent.
12. Given an invoice marked paid less than 1 minute before a scheduled send, when the scheduled time arrives, then no text is sent. (This tests the edge case where payment is marked just before a send.)

**The tradesperson stays in control**

13. Given an overdue, unpaid invoice, when the tradesperson taps "Stop reminders" once, then within 5 seconds the invoice shows "Reminders stopped", and no further reminders go out for it.
14. Given an invoice that has had at least one reminder, when the tradesperson opens it, then they see the date and time of each reminder sent, whether it was delivered, and the date of the next reminder if one is scheduled.

**What the text says**

15. Given any reminder, when it is sent, then it contains: the tradesperson's business name, the customer's first name, the invoice number, the amount owed in pounds and pence (for example £240.00), the original due date, the payment details the tradesperson has entered, and how to opt out of further texts.
16. Given any reminder, when it is sent, then it is no more than 300 characters long, including everything listed in criterion 15.
17. Given any reminder, when it is sent, then it contains none of these words or phrases, in any capitalisation: "final", "final notice", "legal", "legal action", "court", "debt", "debt collector", "bailiff", "enforcement", "demand", "urgent", "immediately", "failure to pay", "penalty", "overdue charges". It also contains no capitalised words other than names, the invoice number and the first word of each sentence.
18. Given any reminder, when it is sent, then its wording matches, word for word, the CEO-approved text for that reminder (first, second or third), with only the details from criterion 15 filled in.

**When a text can't go through**

19. Given a tradesperson entering a customer number that isn't a valid UK mobile number, when they save the invoice, then the invoice saves, it shows "Reminders off: this number can't receive texts", and no reminder is scheduled.
20. Given a reminder that the network reports as not delivered, when that report comes in, then within 1 hour the invoice shows "Not delivered" against that reminder. The next reminder stays scheduled unless 2 reminders in a row have failed, in which case reminders stop and the invoice shows "Reminders stopped: texts not delivering".
21. Given a customer who replies "STOP" (in any capitalisation) to a reminder, when the reply arrives, then no further reminders go to that number for any invoice from that tradesperson, and within 1 hour the invoice shows "Customer opted out of texts".

**Each business's data stays separate**

22. Given two tradesperson accounts, A and B, when a reminder is sent for one of A's invoices, then it contains only A's business name and payment details.
23. Given two tradesperson accounts, A and B, when B opens a direct link to one of A's invoices, then B sees a "not found" page and none of A's invoice, customer or reminder details.

**Phone and accessibility**

24. Given the invoice screen, when it loads at 320px wide, then nothing needs scrolling sideways, and "Mark as paid" and "Stop reminders" are visible without scrolling sideways.
25. Given the invoice screen, when it loads, then the "Mark as paid" and "Stop reminders" buttons are each at least 24 by 24 CSS pixels, can be reached and used with a keyboard alone, and are read out by a screen reader by their visible names.
26. Given the invoice screen, when it loads, then every reminder status ("Paid", "Reminders on", "Reminders stopped", "Not delivered", "Customer opted out of texts") is shown in words as well as colour, and the text meets a contrast ratio of at least 4.5:1.

## Non-functional needs

- Accessibility: WCAG 2.2 AA on every screen the tradesperson sees (criteria 24 to 26 are the story-specific checks).
- Mobile and browsers: designed phone first, from 320px wide, on the browsers in `test-strategy.md`.
- Performance: Core Web Vitals "good" on the invoice screen. "Mark as paid" and "Stop reminders" show their result within 5 seconds (criteria 10 and 13).
- Reliability: every reminder is sent within 15 minutes of its scheduled time, and no invoice ever gets more than one reminder on the same day.

## Analytics events

Events carry account ID, invoice ID and counts or dates only. They never carry customer names, phone numbers or amounts.

| Event | When it fires |
| --- | --- |
| reminder_scheduled | A reminder is scheduled or rescheduled for an invoice |
| reminder_sent | A reminder is sent (includes 1st, 2nd or 3rd) |
| reminder_delivered | The network confirms delivery |
| reminder_failed | The network reports non-delivery |
| invoice_marked_paid | The tradesperson taps "Mark as paid" (includes days past due date and number of reminders already sent) |
| reminders_stopped | The tradesperson taps "Stop reminders" |
| customer_opted_out | A customer replies STOP |
| reminders_finished | The third reminder is sent and the invoice is still unpaid |

## Data and privacy

- Personal data: the customer's first name and mobile number, plus the invoice amount and number. All of it is needed to send the reminder, and nothing else is collected.
- Separation: every invoice, customer record, reminder and opt-out belongs to one tradesperson account, and no account can see another's (criteria 22 and 23). An opt-out applies only within the tradesperson it was sent to.
- How long we keep the data, and our legal role for the customer's data, are in decision C below.

## Out of scope (US-1)

- Detecting payment automatically by connecting to bank accounts or card payment services. The tradesperson marks invoices paid by hand.
- Letting customers pay by card from a link in the text.
- Part payments. An invoice is either unpaid or paid in full.
- Reminders by email, messaging apps or voice calls. Text message only.
- Reminders before the due date.
- Tradespeople choosing their own wording, schedule or number of reminders.
- Adding late payment interest or charges, or mentioning them in the text.
- Phone numbers outside the UK.
- Reading or answering customer replies, other than STOP.
- Creating or sending the invoice itself (that is a separate story).
- Undoing "Mark as paid" or "Stop reminders".

## Later phases

- Automatic payment detection, so the tradesperson does nothing at all.
- A pay-now link in the reminder.
- Changing the reminder schedule and wording per tradesperson.
- Undoing "Mark as paid" or "Stop reminders", with reminders picking up again.
- Part payments, with the reminder showing the balance left.
- A weekly summary for the tradesperson of what is still owed.
- Bank holiday calendars for Scotland and Northern Ireland.

## Success measures

These targets are provisional. They need checking against the opportunity evidence once it's filed.

- At least 60% of invoices that get a reminder are marked paid within 14 days of the first reminder.
- Median days from due date to "paid" at least 30% lower than the tradesperson's own figure, which we ask for at sign-up.
- Fewer than 2% of customers who get a reminder opt out.
- At least 95% of reminders delivered.
- Tradesperson effort: no actions per invoice beyond saving it and tapping "Mark as paid" once.

## Open questions

Three CEO decisions, grouped so they count as no more than 3 asks.

**A. How the product knows an invoice is paid [needs CEO]**
"Shouldn't have to do anything" and "stop once paid" can't both be fully true in the first version without connecting to banks or payment services, which is a much bigger build. Recommendation: one tap, "Mark as paid", in the first version, with automatic detection in a later phase. If the CEO doesn't decide, nothing is built that assumes the answer.

**B. What customers and tradespeople see [needs CEO]**
1. The exact wording of the first, second and third reminders. Draft first reminder: "Hi [first name], a reminder from [business name] that invoice [number] for [amount] was due on [date]. You can pay by: [payment details]. Thank you. Reply STOP to opt out." The second and third use the same tone, and all three must pass criteria 16 and 17.
2. The schedule: 1, 7 and 14 days after the due date, at 10:00, with nothing on Sundays or bank holidays and a maximum of 3 reminders. Recommendation: approve as written.
3. The wording of the on-screen statuses the tradesperson sees, as written in criteria 1, 4, 10, 13, 19, 20 and 21.

**C. Money and legal [needs CEO]**
1. The cost of sending texts. Who pays: do we include them in the price, cap them per month, or charge per text? The 3-reminder limit caps the cost at 3 texts per invoice.
2. Customer opt-out. Recommendation: honour STOP replies as in criterion 21, even though these are payment reminders rather than marketing.
3. Our legal role and data terms. Recommendation: the tradesperson is in charge of their customers' data and we process it for them. Customer names and numbers are deleted 12 months after an invoice is paid or reminders stop.
4. Should the text sound firmer by the third reminder? Recommendation: no. The banned-word list applies to all three.

**Team to resolve**
- Exactly how UK mobile numbers are validated, and which number formats are accepted [team to resolve].
- How delivery and STOP replies are received, and how long until a delivery report counts as a failure [team to resolve].
- Whether keeping strictly to 10:00 sends causes a backlog at high volume, and whether the 15-minute window in the non-functional needs is enough [team to resolve].

## Change log

| Date | Change | Agreed by |
| --- | --- | --- |
| 2026-11-28 | First draft of US-1 | Product Manager |

---

## Gate 3 pack material (US-1)

- **Story:** US-1. When an invoice goes past its due date, the customer gets up to 3 courteous text reminders with no setup, and they stop the moment the tradesperson taps "Mark as paid" (link: work/P-004/spec.md#us-1-automatic-text-reminders-for-overdue-invoices, once saved).
- **Out of scope:** detecting payment automatically, pay-by-card links, part payments, other channels, reminders before the due date, custom wording or schedules, late payment charges, numbers outside the UK, and creating the invoice itself.
- **Decisions needed:** A (one tap to mark paid instead of automatic detection), B (reminder wording, schedule and on-screen statuses), C (who pays for texts, opt-out, data role and how long we keep data).

Before gate 3, the spec still needs the QA and Tech Lead review, and decisions A to C closed. No [needs CEO] question can stay open.

Process notes for the improvement log:
1. A section-only spec request arrived with no work folder, so the evidence and targets had to be provisional. Could the Chief of Staff check the work folder exists before asking for a spec?
2. The 3-asks-per-brief limit pushes a spec with several CEO questions into bundling. It might help to say explicitly that bundling related decisions is the intended approach.

```
HELP REQUEST
To: opportunity-analyst
Question: Where are P-004's brief.md, opportunity.md and business-case.md? Do they hold baseline figures (typical days late, share of invoices paid late, tradespeople's current chasing method) that I should use for the problem evidence and success targets?
Why: work/P-004/ doesn't exist in this worktree. The evidence and targets in the spec are provisional until I can check them against the gate 2 findings, and they're the opportunity analyst's to provide.
Blocking: no
Context: work/P-004/ (missing), brain/customer-profile.md (no ventures yet), the US-1 spec text in this report
```
