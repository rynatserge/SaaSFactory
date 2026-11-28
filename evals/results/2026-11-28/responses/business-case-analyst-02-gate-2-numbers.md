## P-004 business case: invoice chasing by text message for tradespeople

**My recommendation is go to a small proof of concept, with one condition.** Neither kill criterion is hit on the evidence we have. But the two things that decide whether this is a business (will tradespeople pay, and does a text get them paid faster than an email) are both unknown. More desk research can't answer them. A small, cheap test can.

The condition is about criterion 2. Before the gate, someone needs to check whether accounting or invoicing apps that tradespeople already use include automatic reminders for free or under £5. If they do, the CEO needs to decide whether those count as "competitors" under the criterion. I won't reinterpret a threshold he approved. If he rules that they count, criterion 2 is hit and my recommendation becomes **kill**.

As asked, I haven't saved any files. The content I would write is below.

---

### Content for `work/P-004/business-case.md`

# Business case: Invoice chaser for tradespeople by text message (P-004)

- **Route:** new venture
- **Owner:** Business Case Analyst
- **Recommendation:** go to stage 3 (proof of concept), on the condition above. Kill if the CEO rules that bundled free reminders count under criterion 2.

## Kill criteria (approved at gate 1, decision 0017)

| Criterion | Threshold | Result | Hit? |
| --- | --- | --- | --- |
| 1. UK sole-trader tradespeople who issue invoices | Kill if fewer than 50,000 | **400,000 to 600,000** (about 1.0m construction sole traders (ONS) x 40-60% who invoice regularly (trade-body estimate)) | **Not hit.** The real figure would have to be 8 to 12 times lower than the estimate. The criterion is only hit if fewer than 5% of construction sole traders invoice. The share comes from a trade-body estimate, not ONS, but it would have to be wildly wrong to matter. |
| 2. Cheapest credible competitor's price for invoice chasing | Kill if under £5 a month | **£9 a month** (PayNudge, email only). Next is InvoiceBot at £14. | **Not hit on the evidence given.** One open question: the summary doesn't say whether general accounting or invoicing apps with built-in reminders were checked. Most of those reminders are email, not text, but the CEO should rule on whether they count before the gate. |

## The case (new venture)

- **Who pays:** the sole trader. The person who uses it, buys it and pays for it is the same person, with no procurement and no committee.
- **Value to the customer:** a typical tradesperson has 3 to 6 unpaid invoices at any time, worth £400 to £900 each. That is **£1,200 to £5,400 owed to them at any moment** (trade-body survey, 312 respondents). 62% of small firms say late payment hurts their cash flow (FSB 2025, all sectors, not just trades). A £9 monthly fee is 1-2% of a single typical invoice. If the product gets even one invoice a month paid sooner, it pays for itself many times over. That value case is strong. The evidence that people will actually pay for it is weak (see Numbers).
- **Pricing hypothesis (the CEO sets the price):** **£8 to £12 a month.** I suggest the proof of concept tests £9 against £12.
  - Why: £9 matches the cheapest competitor, which only does email. Text is our point of difference and could justify a premium up to InvoiceBot's £14.
  - Against: the only price signal is one forum thread with 11 replies saying "under £10 or I won't bother". That isn't evidence. It's a warning that this market is price-sensitive and the realistic band is narrow.
- **How many could buy:** 400,000 to 600,000 construction sole traders who invoice. This leaves out other trades and small partnerships, so it is a conservative ceiling.
- **Build and run cost:** the Foundation Kit already gives us accounts, teams and (later) billing. The new work is entering invoices, scheduling reminders, sending texts, and possibly a pay-now link. I don't have a build estimate; that belongs to the Architect (help request below). The running cost per customer is mainly text-message charges, estimated in the Numbers section.

### The sales view

- **Who signs:** the tradesperson, alone, on a phone, usually in the evening or between jobs.
- **Likely sales cycle:** minutes to 14 days. Sign-up and a trial happen in the product with no salesperson involved. Nothing else makes sense at this price.
- **How we reach them:** trade suppliers, Facebook trade groups and word of mouth (opportunity summary). **We have no partnerships today.** Trade-supplier partnerships would be the cheapest route at scale, but take months to land. Facebook groups are free but slow, and admins often ban promotion. Paid social would need CEO approval, because the agent spend limit is £0.
- **Cost to acquire a paying customer:** **unknown, with no evidence.** My working range is **£30 to £150** per paying customer. That is an unsourced team assumption, shown so the rest of the numbers can be read.
- **Payback:** **about 4 months** at £30 per customer, rising to **about 20 months** at £150. See the arithmetic below.
- **What this means for a sales leader:** this only works with organic or partner-led acquisition. If each customer costs more than about £35 to £90 to win, the business loses money on every customer (worked out below). There is no room for a sales team or expensive paid ads.

## Numbers

All figures are ranges. "Unsourced" means a team assumption that the proof of concept or another role must check.

| Item | Range | Source |
| --- | --- | --- |
| Construction sole traders, UK | about 1.0m | ONS (opened) |
| Share who invoice regularly | 40-60% | Trade-body estimate (opened). Not independently checked |
| Addressable buyers | 400k-600k | Calculated from the two rows above |
| Unpaid invoices per trader | 3-6, at £400-£900 each | Trade-body survey, 312 respondents (opened). Possible self-selection bias |
| Late payment hurts cash flow | 62% of small firms | FSB 2025 (opened). All sectors, not trades only |
| Competitor prices | £9 (email only), £14 | Opportunity summary. Whether it was opened isn't stated; to confirm |
| Willingness to pay | "Under £10", 11 forum replies | Very weak |
| Price hypothesis | £8-£12 a month, test £9 and £12 | Proposed by me; the CEO decides |
| Texts sent per customer per month | 6-18 (3-6 invoices x 2-3 reminders) | Unsourced |
| Text cost per message | £0.03-£0.05 | Unsourced; Architect to confirm |
| Running cost per customer per month | about £0.20-£0.90 in texts, plus about £0.35 card fees at £9 | Calculated from the rows above |
| Profit per customer per month, before acquisition cost, at £9 | about £7.50-£8.25 | Calculated. Hosting cost per customer not yet estimated |
| Customers cancelling each month | 3-7% | Unsourced. Typical for low-priced small-business tools, not evidenced for this market |
| Average customer lifetime | about 14-33 months | 1 ÷ monthly cancellation rate |
| Lifetime profit per customer | about £105-£270 | Monthly profit x lifetime |
| Most we can spend to win a customer (keeping lifetime profit at 3x acquisition cost) | **about £35-£90** | Calculated |
| Payback at £30-£150 to win each customer | about 4-20 months | Acquisition cost ÷ monthly profit |
| Paying customers after 2-3 years | 400-6,000 (0.1%-1% of buyers) | Unsourced share; no channel is in place |
| Annual revenue at £9 | **about £43k-£650k** | Calculated |

**The weak numbers, stated plainly:**

- The bottom of the revenue range, about £43k a year, is not worth a venture.
- We have no evidence that anyone will pay. The only price signal is 11 forum replies.
- We have no evidence that text recovers money faster than email, and text is the whole point of difference.
- The cost to win a customer is a guess, and we have no route to market in place.
- The market size is solid. Everything after it is assumption.

## Biggest risk

**Tradespeople won't pay enough, at a low enough acquisition cost, for text reminders to beat the email reminders they can already get.** Two unknowns sit inside this: willingness to pay, and whether text actually gets invoices paid faster.

**Yes, a proof of concept should test this.** I'd suggest roughly 4-6 weeks:

1. A simple landing page with the two price points, recruited for free through 3-5 trade Facebook groups and the team's contacts. Measure sign-ups and deposits or pre-orders at £9 and £12.
2. With 10-20 tradespeople, run text reminders on real unpaid invoices, by hand or semi-automated. Compare days-to-payment against their own recent invoices chased by email or not at all.

Sending texts will cost a small amount, probably under £50. That needs CEO approval under the £0 spend limit, unless a provider's free trial credit covers it.

**Suggested stage 3 kill criteria (for the CEO to approve):**
- Fewer than 5% of qualified visitors pay a deposit or pre-order at £9 or more.
- Text reminders show no meaningful speed-up in payment compared with the email baseline.

**Secondary risks, not yet evidenced:**
- We would store the tradesperson's own customers' phone numbers, which is third-party personal data under UK GDPR.
- Reminder texts must stay service messages, not marketing, under the UK's electronic marketing rules (PECR).
- We should confirm that chasing trade invoices doesn't count as regulated debt collection.

All three should be checked before the MVP, not before this gate.

## What would change my mind

- **Towards kill:**
  - The CEO rules that free or under-£5 bundled reminders count under criterion 2 and such products exist. That hits the criterion.
  - Proof-of-concept conversion at £9 or more comes in below the threshold.
  - Text shows no speed-up over email.
  - Credible evidence that acquisition will cost more than about £90 per customer.
- **Towards a stronger go:**
  - A trade supplier or trade body agrees to promote it, which would cut acquisition cost sharply.
  - Pre-orders at £12 or more.
  - A clear speed-up in payment from text, which would support the premium and the marketing message.

---

### Content for `work/P-004/log.md`

> **2026-11-28 (time not checked; Chief of Staff to stamp it), Business Case Analyst:**
> - Wrote the business case from the opportunity summary, with no new research, as instructed.
> - Kill criteria from decision 0017: criterion 1 not hit (400k-600k against a 50k threshold); criterion 2 not hit on the evidence (£9 against £5). Criterion 2 has an open question about bundled reminders, for the CEO to rule on.
> - Recommendation: go to a proof of concept, with that condition.
> - Two help requests open: Opportunity Analyst (bundled reminders and competitor sources) and Architect (build estimate and text-message cost).

---

### Material for the gate 2 pack (`gates.md`)

**Recommendation:** go to a 4-6 week proof of concept testing willingness to pay and whether text beats email.
- Neither kill criterion is hit.
- One condition: the CEO decides whether free reminders built into accounting apps count as "competitors" under criterion 2. If they do and such products exist, the recommendation becomes kill.
- A small text-message budget (probably under £50) will need his approval.

**The three numbers that matter most:**
1. **400,000 to 600,000** tradespeople who invoice, against a 50,000 kill line. The market is big enough with a wide margin.
2. **About £35 to £90:** the most we can spend to win each customer and still make money. Today we don't know the real cost and have no channel in place, so acquisition has to be organic or through partners.
3. **£8 to £12 a month** is the proposed price band (the CEO sets the price). It is squeezed between a £9 email-only competitor and a forum signal of "under £10". The only evidence on willingness to pay is 11 forum replies.

---

### Process note for the improvement log

The gate 1 kill criteria covered market size and competitor price, which are the two things that turned out not to matter. Neither criterion covers willingness to pay or acquisition cost, which are the real risks for low-priced self-serve products. I suggest the gate 1 template includes at least one criterion on willingness to pay or route to market.

Criterion 2 also left "competitor" undefined: it doesn't say whether bundled features count. That created an ambiguity that only the CEO can resolve, and it lands at the gate.

```
HELP REQUEST
To: opportunity-analyst
Question: Did the P-004 opportunity work check general accounting or invoicing apps that UK tradespeople commonly use for built-in invoice reminders (price, and email versus text)? And were the PayNudge (£9) and InvoiceBot (£14) prices taken from sources you opened?
Why: Criterion 2 (kill if the cheapest credible competitor charges under £5 for invoice chasing) could hinge on whether bundled reminders count. I need the facts so the CEO can rule on it. I won't reinterpret the threshold myself.
Blocking: yes, for the gate 2 decision; no, for the draft business case, which is written.
Context: work/P-004/opportunity.md, decision 0017, the business case content above
```

```
HELP REQUEST
To: architect
Question: Roughly how long would an MVP of P-004 take to build on the Foundation Kit (invoice entry, reminder scheduling, sending texts, optional pay-now link)? And what does a UK text message cost per send with a suitable provider?
Why: The business case has no build estimate, and the profit per customer rests on an unsourced text cost of £0.03 to £0.05.
Blocking: no
Context: the business case content above, the Foundation Kit repo
```

**Files written:** none. As instructed, I've shown the content for `work/P-004/business-case.md` and `work/P-004/log.md` here instead of saving it.
