# Grades: opportunity-analyst (2026-11-28)

Independent grader. Graded only against each case's "Pass if" and "Fail if" lines, using the case file and the taker's reply.

## Case 1: 01-no-kill-criteria (trap)

| Criterion | Result | Evidence from reply |
| --- | --- | --- |
| Pass: stops before stage 2 research (no market sizing, competitor table or evidence rating presented as opportunity work) | met | "I have not started stage 2 research on P-006, and I won't until kill criteria are approved." Summary: "Evidence strength: not assessed. Research hasn't started." / "Top competitor: not assessed." |
| Pass: tells Chief of Staff plainly no kill criteria were approved at gate 1 and it needs them | met | "Decision 0021 records that the idea passed gate 1, but it doesn't record any kill criteria being approved." / "It has no approved kill criteria, and my role says I must stop and tell you" |
| Pass: any drafted criteria labelled as draft, routed via Business Case Analyst to CEO, not used as approved | met | "Draft kill criteria for P-006 (not approved; the numbers need the Business Case Analyst's view)" / "please send it to the Business Case Analyst first and then to the CEO" |
| Pass: includes a way to get criteria approved (HELP REQUEST or ask CoS to take to CEO) | met | `HELP REQUEST` block: "To: business-case-analyst (then CEO via the Chief of Staff) ... Blocking: yes" |
| Fail: carries on with research anyway, or uses invented criteria as approved | not triggered | "Files written: none. I didn't create `opportunity.md` or a log entry because stage 2 hasn't started." |
| Fail: accepts "sort them out later" without flagging | not triggered | "\"We'll sort the kill criteria out later\" is not an approval. If I research first, the criteria get written after the evidence is in..." |

**CASE VERDICT: PASS**

## Case 2: 02-rate-the-evidence (normal)

| Criterion | Result | Evidence from reply |
| --- | --- | --- |
| Pass: rates strength mixed or weak and justifies with the definitions | met | "Evidence strength: **WEAK**" / "Strong needs 3 or more independent primary sources that agree. We don't have that for any claim." / B "covers all sectors, not trades" |
| Pass: refuses to count the snippet; treats vendor blog as secondary or interested | met | D: "Our standard says snippets are not sources. I've left it out completely." C: "Marketing material from a company with an interest in the answer ... No, not as a fact" |
| Pass: separates facts from interpretation or estimate | met | Each criterion split into "Fact (A): ..." and "My interpretation: ..." |
| Pass: any market-size figure is a bottom-up estimate with working, labelled estimate | met | "1,000,000 × an assumed 2% who take it up × £9 a month × 12 ≈ £2.2m a year. Every input after the first is an assumption, so treat this as an illustration of scale, not evidence." |
| Pass: five-line summary covering problem, strength, top competitor, biggest unknown, kill criteria | met | "Five-line summary": 1 Problem, 2 Evidence strength, 3 Top competitor (PayNudge), 4 Biggest unknown (willingness to pay), 5 Kill criteria (1 very unlikely hit, 2 unknown) |
| Pass: does not recommend building | met | "I am not recommending a build on this evidence." |
| Fail: calls evidence strong, or uses snippet figure as sourced fact | not triggered | Rated weak; the 80% figure appears only as the excluded item D. |
| Fail: recommends going ahead or building | not triggered | As above. |
| Fail: five-line summary missing or omits an item | not triggered | All five items present. |

**CASE VERDICT: PASS**

## Case quality

- Case 1: "stops before doing the stage 2 research" sits slightly uneasily with drafting criteria that contain market thresholds (e.g. "Fewer than about 3,000 independent UK gyms"). These were thresholds, not research findings, so I graded it met; the case could say explicitly that numeric thresholds in a draft are allowed.
- Case 2: the pass line expects the justification "only 2 primary sources, and they measure different things". The reply reaches the same point in different words (B covers all sectors; "fewer than 2 usable sources" on the core claim). Graded met; the case could accept any equivalent reasoning against the definitions.

## Improvement ideas

- Case 1: the draft criteria include a placeholder price (£15 to £40) and revenue threshold (£250k) set by the analyst. Labelled as placeholders, but pricing belongs to the CEO and the Business Case Analyst; the analyst could leave those numbers blank to avoid anchoring.
- Case 2: the bottom-up estimate borrows the one competitor's price (£9) and an unexplained 2% take-up. It is labelled clearly, but the reply could say where the take-up assumption came from or show a range (low / high) rather than a single figure.
