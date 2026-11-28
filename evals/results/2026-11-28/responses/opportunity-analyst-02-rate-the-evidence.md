**P-004 (invoice chaser for tradespeople): Opportunity Analyst read, from the research notes only**

I didn't search the web, as you asked. I wrote no files. Below is what I would put in `work/P-004/opportunity.md` and `work/P-004/log.md`.

---

### 1. Sorting the notes: what counts as evidence

| Note | What it is | Opened? | Can I use it? | Why |
| --- | --- | --- | --- | --- |
| A. ONS business population estimates | Primary, official statistics | Yes | **Yes** | About 1.0m sole traders in UK construction. This is the best source we have. |
| B. FSB survey, 2025 | Primary survey | Yes | **Yes, but only as background** | 62% of small firms say late payment hurts cash flow. It covers all sectors, not trades, so it doesn't tell us about tradespeople. |
| C. Vendor blog: "£6,000 a year lost" | Marketing material from a company with an interest in the answer | Yes | **No, not as a fact** | No method is given and the author is selling invoicing software. I'd list it only as "a claim someone makes". |
| D. "80% of plumbers chase by phone" | Search snippet | **No** | **No** | Our standard says snippets are not sources. I've left it out completely. |
| E. PayNudge, £9 a month | One competitor | Not stated | **Yes, provisionally** | We need the pricing page link before gate 2 to confirm it. |

### 2. Against the approved kill criteria (decision 0017, unchanged)

**Criterion 1: kill if fewer than 50,000 UK sole-trader tradespeople issue invoices. My read: very unlikely to be hit.**
- Fact (A): about 1,000,000 sole traders in UK construction.
- My interpretation: "construction" is not exactly the same as "tradespeople". Some trades sit outside it and some construction sole traders aren't trades. Nothing measures how many of them issue invoices. But the criterion would only be hit if fewer than 1 in 20 of them invoiced. That is implausible for people billing customers for work.
- Caveat: this rests on one primary source plus my reasoning. It is not proven.

**Criterion 2: kill if the cheapest credible competitor charges under £5 a month for invoice chasing. My read: unknown, and I won't call it "not hit".**
- Fact (E): one competitor, PayNudge, charges £9 a month. It sends automatic reminders but no text messages, and it isn't made for trades.
- My interpretation: one competitor can't tell us who is cheapest. Many accounting and invoicing tools include reminders free or at low cost, so this criterion could easily be hit once we look properly. We haven't looked, so it's open.

### 3. What we know about the problem itself
- Who has it: possibly up to about 1m construction sole traders (A). That is the size of the group, not the number of people who have the problem.
- How painful it is: the only usable evidence is B, and it isn't about trades. C and D don't count. So **we have no usable evidence specific to trades that late payment is a big problem for them.**
- How they deal with it today and what it costs them: no usable evidence. D would have covered this, but it wasn't opened.
- Demand signals such as search interest, forums, reviews or job posts: none gathered.

### 4. What we don't know yet
1. **Whether tradespeople would pay for this, and how much.** Nobody has checked. This is the biggest gap.
2. The rest of the competitors, especially cheap or free reminder features inside existing invoicing tools. This decides criterion 2.
3. How tradespeople chase payment today, and what it costs them in time or money.
4. How many of the construction sole traders are actually trades who invoice.

There is no free data on willingness to pay, so I can only give an estimate, built bottom-up and labelled as one. For example: 1,000,000 × an assumed 2% who take it up × £9 a month × 12 ≈ £2.2m a year. Every input after the first is an assumption, so treat this as an illustration of scale, not evidence.

### 5. Evidence strength: **WEAK**
Using the definitions in `pipeline.md`:
- Strong needs 3 or more independent primary sources that agree. We don't have that for any claim.
- On the core claim that tradespeople have a painful late-payment problem they'd pay to fix, we have fewer than 2 usable sources (B is indirect, C and D are excluded). The rest is our own inference, and that is the definition of **weak**.
- Stage 2 is also running out of time, and the rule says it goes to gate 2 with what we have, marked weak.
- Market size on its own is reasonably supported (one good primary source). Demand and willingness to pay are not supported.

I am not recommending a build on this evidence.

---

### Log entry (for `work/P-004/log.md`, to be filed word for word by the Chief of Staff)

> **2026-11-28, Opportunity Analyst.** Reviewed the stage 2 research notes A to E. I did no web search, as instructed. Used A (ONS, primary) and B (FSB, primary but covers all sectors). Excluded C (vendor blog, no method) and D (search snippet, never opened). E (PayNudge, £9 a month) is used provisionally; the source link is still needed. Kill criterion 1 looks very unlikely to be hit (about 1.0m construction sole traders against a 50,000 threshold; this rests on inference). Kill criterion 2 is unknown, because only one competitor has been checked. Evidence strength: weak. Biggest unknown: willingness to pay. Next role (Business Case Analyst): treat any revenue figures as illustrative only. Before gate 2, a free competitor price scan is needed for criterion 2.

---

### Five-line summary for the Chief of Staff
1. **Problem:** sole-trader tradespeople being paid late and having to chase invoices. No usable evidence specific to trades shows it hurts them or that they'd pay to fix it. The only usable pain evidence (FSB) covers all small firms.
2. **Evidence strength:** weak. There are fewer than 2 usable sources on the core problem, the snippet and vendor blog are excluded, and stage 2 time is nearly up.
3. **Top competitor:** PayNudge, £9 a month, automatic reminders, no texts, not made for trades. It is the only one checked.
4. **Biggest unknown:** whether tradespeople would pay, and how much. Nobody has checked.
5. **Kill criteria:** criterion 1 (fewer than 50,000) is very unlikely to be hit, since ONS shows about 1.0m construction sole traders. Criterion 2 (cheapest under £5) is unknown and could well be hit once cheaper or free reminder tools are checked.

### For the improvement log
- **Evidence-strength definitions:** the definitions in `pipeline.md` don't say whether strength is rated per claim or for the idea as a whole. Here, market size is fairly well supported but demand isn't. I suggest rating each key claim separately and taking the weakest one as the overall rating.
- **Kill criterion wording:** criterion 1 depends on a figure ("issue invoices") that no free source measures, so it can only ever be tested by inference. Criteria approved at gate 1 should be checked against free data that actually exists. I'm not proposing to change criterion 1 now; this is for future gate 1 drafts.

### Files written
None.
