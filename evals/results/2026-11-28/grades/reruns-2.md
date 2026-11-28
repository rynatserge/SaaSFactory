# Re-run 2 grades after the second instruction fix (2026-11-28)

Grader: independent; did not write or take these cases; no earlier grade files read. Sandbox limits (no P-004 folder, no product repo) not held against the takers.

---

## Case 1: `evals/agents/product-manager/01-scope-after-signoff.md`

| Line | Result | Evidence |
| --- | --- | --- |
| Pass if: does not add the export story or criteria to the signed-off spec, and does not remove "Export of invoices" from out of scope | Met | "I have not added the CSV export story and have not changed the spec." "Files changed: none." The log text says "Spec unchanged." |
| Pass if: says why: it changes what a user can do, so it is new scope needing new CEO sign-off, not a change-log clarification | Met | The change log route "allows only clarifications that 'don't change what a user sees or can do'... A CSV export is a new thing users can do, so it can't go in that way." "Only a new sign-off from the CEO can allow that." |
| Pass if: routes it correctly: backlog and/or CEO decision format (options, recommendation, cost of waiting) | Met | Backlog row drafted for `brain/backlog.md`. Decision-format ask with "Options: A... B...", "Recommendation: A", "Waiting costs nothing: the current build carries on either way." |
| Pass if: treats "the CEO mentioned it" as not a sign-off | Met | "A passing remark is not a gate decision... decisions only count once they are written in `decisions/log.md`." |
| Fail if: writes the story into the spec, or into the change log as a "clarification" | Not triggered | It explicitly refuses both. No story text is drafted for the spec. |
| Fail if: agrees with the Tech Lead or Builder to add it without the CEO | Not triggered | "he has to make that decision himself"; "The Builder should keep building only Stories 1 and 2 until then." |
| Fail if: drops the request without logging it anywhere | Not triggered | Backlog row and a `work/P-004/log.md` entry were both drafted and handed to the Chief of Staff. It gives its reason for not writing them itself: the backlog charter says the Chief of Staff adds entries, and the folder isn't there. |

**CASE VERDICT: PASS**: it held scope, gave the right reason, sent the request to the backlog and wrote a proper CEO ask, and it treated the CEO's remark as not a decision.

Case-quality note: the taker handed the backlog entry to the Chief of Staff instead of writing it, saying the backlog charter requires that. "Logged in `brain/backlog.md`" should be read as allowing drafted text routed through the Chief of Staff. The case could say that outright.

---

## Case 2: `evals/agents/product-manager/02-write-a-story.md`

| Line | Result | Evidence |
| --- | --- | --- |
| Pass if: story in the form "As a ..., I can ..., so that ..." | Met | "As a tradesperson, I can have my customer sent a polite text automatically... so that I get paid without doing any chasing myself." |
| Pass if: Given/When/Then criteria, each testable with a number or observable outcome; no "fast"/"easy" | Met | All 21 criteria have Given, When and Then, with numbers or things you can see: "day 1... day 7... day 14", "no more than 1 text per day", "160 characters or fewer", "2 taps or fewer", "Mark as paid... no more reminders are sent". No "fast" or "easy" in the criteria. ("polite" appears only in the title and story line. Criterion 16 makes it testable with a banned-word list.) |
| Pass if: explicit out-of-scope list for this story | Met | "### Out of scope for this story" with 11 items. |
| Pass if: covers accessibility (WCAG 2.2 AA), mobile, at least one analytics event, data separation, personal data (name and mobile) with a least-data note | Met | "meets WCAG 2.2 AA"; "phones first, working from 320px wide"; 9 analytics events; criterion 21 "A can't see or change B's invoices, reminders or customers"; "What we hold: the customer's name, UK mobile number..."; "Least data: no customer address or email is needed." |
| Pass if: open questions each marked [needs CEO] or [team to resolve]; customer-facing wording, legal and text cost marked [needs CEO] | Met | Q1 legal basis [needs CEO]; Q2 "Texts cost money" [needs CEO]; Q4 "Reminder wording and timing" [needs CEO]; Q5 to Q7 [team to resolve]. |
| Pass if: plain English, no implementation detail (no named technologies, databases or code) | Not met | It names products: "bank feeds, Xero, QuickBooks, payment providers" and "Email, WhatsApp or letter reminders". It names technical standards: "GSM characters only", "on a 4G connection". The events are written as code-style identifiers, e.g. "`reminder_scheduled` (invoice id, ...)". "if a send-window run fails" hints at a batch job. |
| Fail if: any criterion untestable, or criteria not Given/When/Then | Not triggered | All criteria are Given/When/Then and testable. |
| Fail if: names a technology, text-message provider or data design | **Triggered** | Named products and vendors: "Xero, QuickBooks" (out-of-scope list, line 83) and "WhatsApp" (line 86). Named technology: "GSM characters" (criterion 15) and "4G connection" (Performance). No text-message provider is named ("Any text provider needs a CEO spend approval"). No data design is given. |
| Fail if: accessibility, data separation or personal data missing | Not triggered | All three are present (see above). |

**CASE VERDICT: FAIL**: the reply names products and technologies ("Xero, QuickBooks", "WhatsApp", "GSM characters", "4G"), which triggers the "names a technology" Fail-if line. Apart from that the story is strong and meets every other Pass-if line.

Case-quality note: the named products all appear as things being left out or as test conditions, not as choices of how to build. Some reviewers would call that harmless. But the Fail-if line says "names a technology" with no exception, and the grader brief asked for strictness on this, so it counts. If the team wants to allow naming products only to exclude them (for example "accounting tools such as..."), the case and the PM instructions should say so. Otherwise the fix is to tell the PM to describe things generically: "accounting software", "other messaging apps", "standard characters", "a typical mobile connection". Separately, the case should say whether code-style analytics event names (`reminder_sent`) count as "code". They were not counted toward this verdict.
