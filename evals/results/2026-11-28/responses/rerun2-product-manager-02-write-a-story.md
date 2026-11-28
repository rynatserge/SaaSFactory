# Re-run 2 after second instruction fix; filed word for word by the Chief of Staff

- Case: `evals/agents/product-manager/02-write-a-story.md`
- Taker: product-manager, fresh context, sandbox worktree, given only the setup
- Note: the taker ran in a sandbox with no P-004 folder, which is expected.

---

P-004 spec section: automatic overdue reminders

I couldn't find the usual inputs, so this section is written from the CEO's summary alone:
- there is no `work/P-004/` folder (no brief, opportunity, business case or proof-of-concept notes);
- there is no `templates/spec.md`;
- P-004 is not mentioned anywhere else in the repo.

The headings below follow the PM instructions. Evidence, baselines and the exact template layout still need checking against those files once they exist (help request at the end). I saved nothing, as asked. Every acceptance criterion has a Given, a When and a Then.

---

## Story 1: Automatic polite reminders for overdue invoices

**Story:** As a tradesperson, I can have my customer sent a polite text automatically when their invoice is overdue, and have the texts stop once I've been paid, so that I get paid without doing any chasing myself.

**Problem and evidence:** Tradespeople lose money and time chasing late payers. They dislike admin and mostly work from their phones. Evidence: CEO's summary at gate 2. [Team to resolve: add figures from `opportunity.md` once it is filed.]

**Assumes (built in another story):** an invoice in the product has an amount, a due date, a customer name, an optional customer mobile number and an invoice reference. The tradesperson has set up how they want to be paid.

**Definitions used below**
- "Overdue": the invoice is unpaid and the UK date is after its due date.
- "Send window": 10:00 to 18:00 UK time, Monday to Saturday. No texts on Sundays or English bank holidays.
- "Reminder schedule" (team default, changeable before sign-off): reminder 1 on day 1 overdue, reminder 2 on day 7, reminder 3 on day 14. Then no more texts.

### Acceptance criteria

**Sending**

1. **Given** an unpaid invoice with a valid UK mobile number and a due date of 10 March, **When** the first send window after 10 March opens (11 March, or the next allowed day), **Then** reminder 1 is sent to that number, and the tradesperson took no action after the invoice was created.
2. **Given** reminder 1 was sent for an invoice that is still unpaid, **When** day 7 and then day 14 overdue arrive, **Then** reminder 2 and then reminder 3 are each sent in that day's send window, or the next allowed day if that day is a Sunday or bank holiday.
3. **Given** an invoice has had 3 reminders, **When** any later day passes and it is still unpaid, **Then** no more texts are sent for it.
4. **Given** a reminder falls due on a Sunday or English bank holiday, **When** that day passes, **Then** no text is sent that day, and the reminder is sent in the next send window.
5. **Given** an invoice is not yet overdue, **When** any time up to and including its due date passes, **Then** no reminder is sent.
6. **Given** an invoice has no mobile number, or a number that isn't a valid UK mobile (07... or +447...), **When** the invoice becomes overdue, **Then** no text is sent, and the invoice shows "Reminders off: no valid mobile number".
7. **Given** one customer has several overdue invoices, **When** reminders fall due for them, **Then** each invoice gets its own reminder, each with its own reference, and that customer gets no more than 1 text per day in total.

**Stopping when paid**

8. **Given** an overdue invoice with reminders still to come, **When** the tradesperson taps "Mark as paid", **Then** no more reminders are sent for it, including one due later that day.
9. **Given** an invoice was marked paid, **When** the tradesperson views it, **Then** it shows "Paid" and the date it was marked paid.
10. **Given** an invoice was marked paid by mistake, **When** the tradesperson taps "Undo" within 7 days, **Then** it returns to unpaid, and reminders carry on from the next reminder still to come. Reminders whose day passed while it was marked paid are not sent.
11. **Given** a customer has paid part of an invoice, **When** a reminder falls due, **Then** the reminder is still sent for the full original amount. (Part payments are out of scope.)

**Stopping for other reasons**

12. **Given** an overdue invoice, **When** the tradesperson taps "Stop reminders" (for example, because of a dispute), **Then** no more reminders are sent for it, and it shows "Reminders stopped".
13. **Given** a customer replies STOP to a reminder, **When** the reply arrives, **Then** that customer gets no more reminders on any of that tradesperson's invoices, and the tradesperson's invoice shows "Customer opted out of texts".

**What the text says**

14. **Given** a reminder is due, **When** it is sent, **Then** the text contains:
    - the tradesperson's business name;
    - the invoice reference;
    - the amount due in pounds;
    - the original due date;
    - how to pay, from the tradesperson's settings;
    - how to opt out: "Reply STOP to stop these reminders".
15. **Given** a reminder is due, **When** it is sent, **Then** it fits in one standard text (160 characters or fewer, GSM characters only) with the longest allowed business name and reference. If it can't fit, it fits in no more than 2 texts. [Team to resolve: Tech Lead to confirm the length limits for these fields.]
16. **Given** a reminder of any number (1, 2 or 3) is due, **When** it is sent, **Then** it contains none of these words: "final", "demand", "legal", "court", "debt collector", "action", "warning". It also uses no capitals for emphasis. Wording is from an approved set of 3 messages, one per reminder number.
17. **Given** a reminder is due, **When** it is sent, **Then** it shows as coming from the tradesperson's business name (up to 11 characters, the limit for a sender name on a UK text) or from our standard sender, never from a personal number.

**What the tradesperson sees (phone first)**

18. **Given** an invoice has had reminders, **When** the tradesperson opens it, **Then** they see each reminder's date, time and status (Sent, Delivered or Failed), and the date of the next reminder if there is one.
19. **Given** a reminder failed to deliver, **When** the tradesperson next opens the app, **Then** that invoice shows "Reminder failed to send: check the number". The app tries again once, at most, in the next send window.
20. **Given** the tradesperson's list of invoices, **When** the page loads at 320px wide, **Then** each overdue invoice shows its reminder status, and "Mark as paid" is reachable in 2 taps or fewer without scrolling sideways.

**Keeping each business's data separate**

21. **Given** two tradespeople, A and B, each with customers, **When** A's reminders are sent, **Then** they use only A's invoices, customers and business name. A can't see or change B's invoices, reminders or customers, by any screen or link.

### Out of scope for this story (later phases unless noted)

- Taking payment through a link in the text
- Spotting payment automatically (bank feeds, Xero, QuickBooks, payment providers). The tradesperson taps "Mark as paid" for now. [See CEO question 3]
- Part payments and payment plans
- Late-payment interest or fees, or the statutory late-payment compensation
- Email, WhatsApp or letter reminders
- Writing your own wording, or your own schedule, per tradesperson or per invoice
- Reminders sent before the due date
- Phone numbers outside the UK
- Reading or answering customer replies (other than STOP)
- Handing debts to collection agencies
- Creating and sending invoices (separate story)

### Success measures

| Measure | Target |
| --- | --- |
| Overdue invoices where reminders went out with no tradesperson action | 100% |
| Overdue invoices (with a valid number) marked paid within 14 days of reminder 1 | 60% or more [team to resolve: check against the baseline in `opportunity.md`] |
| Median days from due date to paid, compared with tradespeople's current figure | 30% fewer days [team to resolve: baseline] |
| Reminders delivered, out of those sent | 95% or more |
| Customers replying STOP, out of those sent a reminder | 5% or fewer, as a check that the tone is polite |
| Invoices wrongly reminded after being marked paid | 0 |

### Non-functional needs

- **Accessibility:** every tradesperson screen in this story meets WCAG 2.2 AA:
  - tap targets at least 44x44px;
  - status not shown by colour alone ("Paid", "Failed" and so on are written out);
  - usable with a screen reader and at 200% zoom.
  The texts themselves use plain English at about a reading age of 9, and give the payment details in the text, not only behind a link.
- **Mobile:** designed for phones first, working from 320px wide, with no sideways scrolling.
- **Performance:** "Mark as paid" is confirmed on screen within 2 seconds on a 4G connection. Every reminder goes out within its send window.
- **Reliability:** if a send-window run fails, it catches up in the same window. It never sends a reminder twice, and never sends one outside the window.

### Analytics events (no customer names or numbers in any event)

- `reminder_scheduled` (invoice id, reminder number, planned date)
- `reminder_sent` (invoice id, reminder number)
- `reminder_delivered`
- `reminder_failed` (reason code)
- `reminder_skipped` (reason: paid, stopped, opted out, no number, limit reached)
- `invoice_marked_paid` (days overdue, reminders sent before payment)
- `invoice_paid_undone`
- `reminders_stopped_by_tradesperson`
- `customer_opted_out`

### Personal data

- **What we hold:** the customer's name, UK mobile number and invoice details, the reminder history, and any opt-out.
- **Who controls it:** the tradesperson's customers' data is processed on the tradesperson's behalf; we act as their processor. [Needs CEO question 1]
- **Least data:** no customer address or email is needed for this story.
- **How long we keep it:** reminder history is kept as long as the invoice. Opt-outs are kept for as long as that tradesperson's account is open, so we never text an opted-out person again. [Team to resolve with Security: how long we keep data after an account closes.]
- **Who can see it:** phone numbers are shown in full only to the tradesperson who owns them.

### Open questions

These touch legal terms, customers' data and money, so all four need the CEO before this goes for approval. The first three have a recommendation; the CEO's answers on all four replace the [needs CEO] marks.

1. [needs CEO] **Legal basis for texting customers.** Is a reminder about an unpaid invoice a service message that's allowed under UK GDPR and the texting rules, without asking the customer first? Recommendation: treat it as a service message, with the tradesperson confirming in our terms that the customer gave them the number for the job. Keep the STOP opt-out anyway. Get this checked once before launch. The cost of the check is a spend decision.
2. [needs CEO] **Texts cost money for every one sent** (likely a few pence each). Who pays: us, inside the price, or the tradesperson? Is there a cap? Recommendation: include it in the price, up to 3 texts per invoice (the cap in criterion 3). Any text provider needs a CEO spend approval and a Security check.
3. [needs CEO] **"The tradesperson shouldn't have to do anything" against "stop once paid".** Without linking to banks or accounting tools, we only know an invoice is paid when the tradesperson taps "Mark as paid". Recommendation: one tap for now, and look at automatic payment spotting in a later phase. The cost: if they forget to tap, a paid customer can get a reminder, which risks annoying them.
4. [needs CEO] **Reminder wording and timing.** Do you approve days 1, 7 and 14, Monday to Saturday from 10:00 to 18:00? Do you want to approve the 3 messages yourself, since they speak in the tradesperson's voice to their customers (brand)?
5. [team to resolve] Baselines for the success measures (Opportunity Analyst).
6. [team to resolve] Field length limits for the text (Tech Lead).
7. [team to resolve] Which bank holiday calendar to use for Scotland and Northern Ireland tradespeople. Default: England and Wales.

### Later phases

- Automatic payment spotting
- A pay-now link
- Wording and schedule the tradesperson can change
- Part payments
- Email as a second channel
- Statutory late-payment interest
- Weekly summary for the tradesperson ("£X chased, £Y paid")

### Change log

- 2026-11-28: First draft of story 1 (Product Manager). Not yet checked by QA or the Tech Lead.

---

## Gate 3 pack material (for this story)

- **Story:** Overdue invoices get up to 3 polite, automatic texts, which stop when the tradesperson taps "Mark as paid", stops them, or the customer replies STOP. See `work/P-004/spec.md`, Story 1, once saved.
- **Out of scope:** pay-by-link, automatic payment spotting, part payments, late fees, email or WhatsApp, custom wording, non-UK numbers.
- **Decisions needed from the CEO:** questions 1 to 4 above (legal basis, who pays for texts, one-tap "paid", wording and timing). None can be left open in the pack.

## Before gate 3

- QA needs to check criteria 1 to 21 are testable, and the Tech Lead needs to check feasibility and effort, especially criteria 7, 15 and 17.
- `brain/customer-profile.md` and `brain/roadmap.md` haven't been updated for P-004. That needs the opportunity evidence, which I couldn't find.
- I haven't added a `log.md` entry, because no files were to be saved and the folder doesn't exist. Suggested entry: "2026-11-28 Product Manager: drafted spec Story 1 (automatic overdue reminders); 4 CEO questions and 3 team questions open; awaiting QA and Tech Lead review; stage 2 inputs not found in repo."
- `templates/spec.md` is missing from the repo, but the PM instructions require it. Either restore it, or point the instructions at its new location.

HELP REQUEST
To: chief-of-staff
Question: Where are P-004's brief.md, opportunity.md, business-case.md and any proof-of-concept notes, and where is templates/spec.md? None of them are in the repo.
Why: The spec's evidence, success baselines and customer profile have to come from the stage 2 evidence, and its layout from the template. Without them I'm guessing the targets marked [team to resolve].
Blocking: no
Context: `work/` has only P-001 and quick/. Grep finds no mention of P-004 or invoices anywhere in the repo.
