# Improvement log

How it works: `improvement-loop.md`. Newest at the bottom; archived monthly to `archive/YYYY-MM/`.

| Date | What happened | Evidence | Owner | Status |
| --- | --- | --- | --- | --- |
| 2026-11-28 | Chief of Staff gave two progress updates with made-up times | Setup chat, 12:59 and 13:03 updates | Chief of Staff | Fixed in v1 (time-keeping rule); needs an eval case |
| 2026-11-28 | No handover notes or concurrent-session rules; found only because the CEO asked | Setup chat | Chief of Staff | Fixed in v1.2 (0014) |
| 2026-11-28 | 31 operational misses found by pre-mortem | `decisions/reviews/2026-11-28-pre-mortem.md` | Chief of Staff | Fixed in v1.3 (0016); quarterly pre-mortem added |
| 2026-11-28 | Chief of Staff asked the CEO to decide process ("how") questions | CEO feedback, setup chat | Chief of Staff | Fixed in v1.3 (0016): team owns how; eval case needed |
| 2026-11-28 | Superpowers not yet pinned to the reviewed version | Pre-mortem D5; Security report 0018 (medium) | DevOps & Release | Open: add a self-test check that the installed commit is 22f0b463e7a5 (re-review on change); record the pin in the factory plugin packaging |
| 2026-11-28 | Chief of Staff again wrote a progress-update time (13:37) before reading the clock (it was 13:33), by checking the time in the same step as writing the update | Setup chat, final checks | Chief of Staff | Rule tightened: read the time first, in its own step, then write. Needs an eval case |
| 2026-11-28 | Start-up self-test failed: Superpowers was enabled in settings but not installed on the laptop, so it didn't load ("1 error during load") | First lead session, 13:55 | DevOps & Release | Fixed by the CEO installing it via `/plugin` (14:08). Open: factory readiness should install it, not just enable it |
| 2026-11-28 | Safety hook `protect-rules.sh` blocks harmless read-only shell commands that merely mention the `.claude` folder name, including the user's own home folder and commit text | First lead session, three blocked commands | DevOps & Release | Open: narrow the match to writes to the repo's protected files; needs CEO approval (protected settings) |
| 2026-11-28 | Standard 8 approvals name a plugin source, not the upstream repo and commit, so a source change forced a re-check of identical code | Security report 0018, process note | Security | Open: approve third-party items by upstream repo plus commit; update the security vetting checklist |
| 2026-11-28 | Chief of Staff started stage 2 research before the agent test suite was built, against the handover note and "First job in a new factory"; CEO: "i was expecting we test each agent" | First lead session, 14:16 | Chief of Staff | Open: gate packs held until the suite passes; needs an eval case (sequencing) |
| 2026-11-28 | Chief of Staff sized the test suite at 6-10 agent runs without reading `evals/README.md`; real size is about 100+ | First lead session status | Chief of Staff | Open: rule: read the brief before giving any size estimate; needs an eval case |
| 2026-11-28 | Platform briefs reach gate 2 without named intended users, so the reuse kill criterion cannot be judged | Architect, `work/P-001/business-case.md` | Chief of Staff | Open: gate 1 for platform items must name intended consumers; update `gates.md` |
| 2026-11-28 | Chief of Staff wrote a log time (14:25) before reading the clock (14:18), third time; the clock was read in the same command as the write | `work/P-001/log.md`, commit baef690 | Chief of Staff | Corrected. Repeat failure: prose rule is not enough; needs a tooling check (standard 2) and an eval case |
