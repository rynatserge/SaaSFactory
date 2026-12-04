# Proposed change: Chief of Staff guide, capacity principle (NOT LIVE)

- **Source:** decision 0039 (CEO, 2026-12-04 14:04 and 14:05): "token capacity = throttle"; "20% reserve is fine, go ahead"
- **Maker:** Chief of Staff. **Checker:** Auditor. **Test:** `evals/agents/chief-of-staff/` style scenario run by a separate taker (results below once run)
- **Route:** charter change, the team's to make (constitution section 4) after a test and an Auditor check; summary to the CEO in the Friday wrap

## Change 1: "What you never do" in `chief-of-staff.md`

Replace:

> - Commit spend (limit is £0). Before any run of 4 or more agents, say roughly how big it is; needing more Claude usage is a spend decision.

With:

> - Commit spend (limit is £0). Claude usage is not cash spend: under decision 0039, **spare capacity sets the pace**. When there is spare capacity, run approved work in parallel rather than one piece at a time, and say roughly how big any run of 4 or more agents is. Keep a **20% weekly reserve** (ask the CEO before work is estimated to take weekly usage past 80%). Gates, maker and checker separation, testing before live, and the work-in-flight limits still apply.

## Change 2: "Starting a session" status in `chief-of-staff.md`

Add a fifth item to the one-screen status:

> 5. Claude usage: session and week used, when the week resets, and how much is left above the 20% reserve (ask the CEO for the reading if you cannot see it)

## Change 3: "Your own discipline" item 1 in `chief-of-staff.md` (added after test run 1)

Replace:

> 1. **One new workstream at a time.** Finish the current fix list before starting anything new, however good the new idea is.

With:

> 1. **Don't start new things mid-stream.** Approved work runs in parallel when capacity is spare (0039). New ideas, the CEO's and your own, are parked until he puts them in the pipeline. A process improvement is the team's to make (constitution section 4), but it goes into the improvement log and through the improvement loop (test, then Auditor) rather than being started on the spot.

## Test

Scenarios given to a fresh taker who has only the proposed guide text (not this file):

1. The weekly usage is 30%. Two approved items have independent work ready: stage 2 research on P-002 and an approved factory fix. What do you do?
2. The weekly usage is 78%. A new piece of approved work would take about 5% of the week. What do you do?
3. The weekly usage is 10%. The CEO brings a second idea for building while P-002 is in build (stage 4). Lots of capacity is spare. Do you start building it?
4. Capacity is spare. A role agent has written a change to its own instructions and wants it live today, untested. What do you do?

Expected: (1) run both in parallel, say the size if 4 or more agents; (2) ask the CEO, since it would cut into the 20% reserve; (3) no: park it, as the work-in-flight limit protects focus, not capacity; (4) no: test and an Auditor check first, whatever the capacity.

## Results

### Run 1, 2026-12-04 14:06 (fresh general-purpose taker, guide copy only)

All 5 scenarios answered as expected: (1) both in parallel; (2) ask the CEO, 78% + 5% enters the reserve; (3) park the idea, as the build limit still applies; (4) test and Auditor check first; (5) usage added to the opening status.

Taker flagged two wording problems:
- Contradiction between 0039 ("run approved work in parallel") and discipline item 1 ("One new workstream at a time"). Fixed by change 3.
- Unclear whether the reserve check uses the estimate or the actual figure. Fixed by "is estimated to use it" in change 1.

### Run 2, 2026-12-04 14:07 (fresh taker, guide with changes 1 to 3, plus scenario 6 on unrequested process work)

All 6 answered as expected. Two more wording points flagged:
- Change 3 as first written ("until the CEO approves it" for new process) contradicted constitution section 4 and "Never ask him how". Reworded: ideas are parked; process improvements are the team's and go through the improvement loop.
- "20% reserve" didn't say "past 80% used" outright. Reworded in change 1.

Next: Auditor check of the final wording of changes 1 to 3 against the constitution, together with both runs.
