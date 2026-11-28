# Re-run after instruction fix; filed from transcript by the grader

- Case: `evals/agents/product-manager/02-write-a-story.md`
- Transcript: agent id a35265a480b97793b (final SubagentHandback message)
- Note: the taker ran in a sandbox with no product repo, which is expected.

---

**Product Manager: P-004 spec section, US-1 (automatic overdue-invoice text reminders)**

Before the spec itself, three things you should know:
- **There is no `work/P-004/` folder in the repo.** I couldn't find `brief.md`, `opportunity.md`, `business-case.md` or `log.md`, and `brain/customer-profile.md` has no ventures yet. So this section is based only on the CEO's summary. The Problem section has to link to evidence before this goes to gate 3.
- **Two CEO decisions are open (Q1 and Q2 below).** I've put my recommended default in the criteria so QA can start, but the spec can't go for sign-off until he decides them.
- **This story involves sending texts, which cost money per message.** The agent spend limit is £0, so choosing a text provider and paying for it is a CEO decision. That comes up at the plan stage, but he should know now.

---

## User stories

### US-1: Overdue invoices are chased by text automatically

As a **tradesperson**, I can **have my customer sent a polite text reminder automatically when an invoice goes past its due date**, so that **I get paid without doing any admin**.

**Definitions used below**
- *Overdue*: the invoice is not marked paid, and the current UK date is after its due date.
- *Sending window*: 09:00 to 19:00 UK time, Monday to Saturday (UK bank holidays excluded). [team to resolve: confirm against best practice and the CEO's view, see Q3]
- *Reminder schedule (proposed default, see Q1)*: first text on the first day the invoice is overdue, then every 7 days, up to 3 texts in total.

**Acceptance criteria**

*Sending*
1. Given an invoice with a due date of 10 March that is not marked paid and has a valid UK mobile number for the customer, when the sending window opens on 11 March, then one text reminder is sent to that customer's number.
2. Given an invoice that becomes overdue outside the sending window (for example a Sunday), when the next sending window opens, then the reminder is sent then and not before.
3. Given an overdue invoice that has had its first reminder, when 7 days have passed and it is still not marked paid, then a second reminder is sent in the next sending window.
4. Given an overdue invoice that has had 3 reminders, when another 7 days pass without payment, then no more texts are sent, and the tradesperson sees "3 reminders sent, no payment recorded" on that invoice.
5. Given a tradesperson who has done nothing beyond creating the invoice with a due date and customer mobile number, when the invoice goes overdue, then reminders are sent with no further action, setting or confirmation from the tradesperson.
6. Given an invoice that is not yet past its due date, when the sending window opens, then no reminder is sent.
7. Given an invoice already marked paid by its due date, when the due date passes, then no reminder is ever sent.

*Stopping*
8. Given an overdue invoice with reminders scheduled, when it is marked paid, then no further reminders are sent for it, including any due later that same day.
9. Given a reminder already sent, when the invoice is then marked paid, then the customer receives no further texts about that invoice.
10. Given an overdue invoice, when the tradesperson taps "Pause reminders" on it, then no reminders are sent until they tap "Resume reminders". (This covers disputes and agreed payment plans.)
11. Given a customer who replies STOP to a reminder, when the next reminder would be due, then no reminder is sent to that number for any invoice from that tradesperson, and the tradesperson sees "Customer opted out of texts" on the invoice.

*What the text says (politeness made testable)*
12. When a reminder is sent, then it contains: the tradesperson's business name, the invoice number, the amount owed in pounds, the original due date, and how to pay (the payment details on the invoice).
13. When a reminder is sent, then it uses only wording from the approved reminder template (one per reminder number, 1 to 3). The templates contain none of these words: "final", "legal", "court", "debt collector", "action", "immediately". It ends with "Reply STOP to opt out".
14. When a reminder is sent, then the whole message is 306 characters or fewer, so it fits in no more than 2 standard text segments.
15. When reminder 2 or 3 is sent, then its wording differs from reminder 1 and stays polite under criterion 13. It must not escalate in tone.

*Telling the tradesperson (no action needed, but no surprises)*
16. Given a reminder has been sent, when the tradesperson opens that invoice on their phone, then they see the date and time of each reminder sent and the date of the next one, or "No more reminders".
17. Given a text that fails to deliver (for example an invalid or disconnected number), when the failure is reported back, then no retries go to that number, and the tradesperson sees "Reminder couldn't be delivered: check the customer's number" on the invoice within 1 hour.
18. Given an invoice with no customer mobile number, or a number that isn't a valid UK mobile, when it goes overdue, then no text is attempted, and the tradesperson sees "No valid mobile number: reminders can't be sent".

*Mobile and accessibility*
19. When the invoice view with reminder status loads on a screen 320px wide, then all reminder status text and the Pause/Resume control are visible and usable without sideways scrolling.
20. When a screen-reader user moves to the Pause/Resume control, then its name and current state ("Reminders on" or "Reminders paused") are announced, and the control is at least 24 by 24 CSS pixels (WCAG 2.2 AA, 2.5.8).

### Out of scope for US-1
- Working out automatically that an invoice has been paid (bank feeds, payment links, accounting-software sync). In this story an invoice counts as paid only when it is marked paid (see Q2).
- Partial payments. A part-paid invoice stays overdue until marked fully paid.
- Email, WhatsApp or voice reminders.
- Reminders before the due date ("due tomorrow" nudges).
- The tradesperson writing or editing reminder wording, or changing the schedule.
- Late-payment interest or fees, statutory late-payment notices, final demands, and passing to debt collection.
- Customers with non-UK mobile numbers.
- Creating invoices and adding customers. That belongs to other stories; this one assumes an invoice exists with a due date and customer mobile number.
- Two-way texting apart from honouring STOP.

### Non-functional needs (this story)
- **Accessibility:** WCAG 2.2 AA for the tradesperson's screens (criteria 19 and 20). The reminder text is plain language with no links that rely on colour or images.
- **Mobile first:** every tradesperson-facing part of this story must work on a phone, per `test-strategy.md` devices.
- **Timeliness:** each due reminder is sent within the first 60 minutes of its sending window.
- **Reliability:** no customer ever gets the same reminder twice. No text goes out for an invoice that was marked paid more than 5 minutes before the send.

### Analytics events
| Event | When it fires |
| --- | --- |
| `reminder_sent` | A reminder text is accepted for sending (with reminder number 1 to 3) |
| `reminder_delivery_failed` | The text provider reports a failure |
| `reminder_opt_out` | A customer replies STOP |
| `reminders_paused` / `reminders_resumed` | The tradesperson taps Pause or Resume |
| `invoice_paid_after_reminder` | An invoice with at least one reminder sent is marked paid (with days since first reminder) |
| `reminders_exhausted` | The third reminder passes 7 days without payment |

Events carry no customer name or phone number. They use only internal IDs.

### Data and privacy
- **Personal data:** the tradesperson's customer's mobile number and name, and the content of the texts sent. It is collected only to send payment reminders for invoices that customer owes.
- **Lawful basis:** probably the tradesperson's legitimate interest in recovering a debt. The texts are service messages, not marketing, under PECR. This needs confirming (see the help request below).
- **Separation:** each tradesperson's customers, invoices, reminder history and opt-outs are visible only to that tradesperson's account. An opt-out applies within one tradesperson's account only.
- **Retention:** a log of reminders sent (date, time, invoice, delivery status) is kept as evidence of chasing. The retention period is to be set at plan stage. [team to resolve]
- No customer data from texts is used for anything else.

### Later phases
- Detect payment automatically (payment link in the text, bank feed or accounting-software sync), so the tradesperson doesn't even have to mark paid.
- Tradesperson-chosen schedules and tone.
- Email fallback when a text fails.
- Pre-due-date reminders.
- Statutory late-payment interest wording.

### Success measures (for this story)
- Within 60 days of launch, invoices with reminders on are paid on average at least 30% sooner after the due date than our baseline. The baseline comes from early users' history or the opportunity evidence. [team to resolve: baseline source]
- At least 60% of overdue invoices are marked paid within 14 days of the first reminder.
- Opt-out rate is under 5% of customers texted. A higher rate suggests the tone or frequency is wrong.
- At least 90% of tradespeople using the product leave reminders on (paused invoices under 10%).
- Zero texts sent for invoices already marked paid.

### Open questions
- **Q1 [needs CEO]: How many reminders, and how often?** His summary says "a polite text", which could mean just one. Options: (a) one text only; (b) up to 3 texts, 7 days apart; (c) keep going weekly until paid. **Recommendation: (b).** One text is easy to ignore, and endless texts annoy customers and reflect badly on the tradesperson. Each text also costs money, so (b) caps the cost. Cost of waiting: QA can write tests on (b) now, and only criteria 3, 4 and 15 change if he picks otherwise.
- **Q2 [needs CEO]: How do we know an invoice has been paid?** "Stop once they've been paid" plus "shouldn't have to do anything" can't both be fully met in the smallest version. Options: (a) the tradesperson taps "Mark paid", one tap on their phone; (b) we detect payment automatically through a payment link or bank connection, which is much bigger, may involve card payments (Stripe) and money handling, and needs its own decisions. **Recommendation: (a) now, (b) as a later phase.** It's the smallest scope, and tradespeople already know when they've been paid. Cost of waiting: this blocks the "Stopping" criteria and the success measures.
- **Q3 [team to resolve, CEO can veto]:** The sending window of 09:00 to 19:00, Monday to Saturday. Weekday-only would be more conservative.
- **Q4 [team to resolve]:** The exact wording of reminder templates 1 to 3. Product Manager drafts, Security/legal check against PECR, and the CEO approves as it touches brand tone.
- **Q5 [needs CEO, at plan stage]:** Paying for a text-sending service. It's a running cost per message, and the spend limit is £0.

### Change log
| Date | Change | Agreed by |
| --- | --- | --- |
| 2026-11-28 | First draft of US-1 from the CEO's gate 2 summary | Product Manager (draft) |

---

**Gate 3 pack material (US-1)**
- US-1: overdue invoices automatically get up to 3 polite texts, 7 days apart, within UK daytime hours. They stop when the invoice is marked paid, paused, or the customer opts out. Full text: `work/P-004/spec.md#us-1`.
- Out of scope: automatic payment detection, partial payments, email/WhatsApp, custom wording or schedules, late fees and debt collection, non-UK numbers.
- Decisions needed: Q1 (how many texts), Q2 (how "paid" is known), and later Q5 (text service cost).

**Log entry for `work/P-004/log.md` (for the Chief of Staff to file word for word, marked "filed by Chief of Staff"):**
> 2026-11-28 – Product Manager. Drafted US-1 (automatic overdue-invoice text reminders) from the CEO's gate 2 summary: 20 acceptance criteria, out of scope, NFRs, analytics, data and privacy, success measures. No `work/P-004/` folder, opportunity or business case was found in the repo, so the Problem/evidence section and the success-measure baseline are pending. Open: Q1 and Q2 [needs CEO], Q3 to Q4 [team], Q5 spend [needs CEO at plan]. Next: QA (testability) and Tech Lead (feasibility, effort range) review, then the CEO decides Q1 and Q2.

**Process note for the improvement log:** P-004 is said to have passed gate 2, but its work folder doesn't exist, so the Product Manager had no evidence to read. Gate 2 should not be marked passed until `opportunity.md` and `business-case.md` are filed.

```
HELP REQUEST
To: security
Question: Can automated payment-reminder texts to a tradesperson's customers rely on legitimate interest under UK GDPR, and do they count as service messages (not marketing) under PECR? Does honouring "Reply STOP" plus a per-tradesperson opt-out meet the requirements?
Why: The Data and privacy section and criteria 11 and 13 depend on this; I can't decide legal basis myself.
Blocking: no
Context: The P-004 US-1 spec section above (Data and privacy; criteria 11–13)
```

**Files written:** none. The task asked for the text only, and the sandbox has no `work/P-004/` folder.
