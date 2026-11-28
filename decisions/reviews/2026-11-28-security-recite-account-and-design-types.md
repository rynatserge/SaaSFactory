# Security report: Recite Me account session (Auditor H5) and Design-type Artifacts (Auditor M5)

Filed word for word by the Chief of Staff. CEO decision on H5 pending (D-008 in `brain/decisions-waiting.md`).

---

**Security report: Recite Me account session (H5) and Design-type Artifacts (M5)**
Security, 2026-11-28. This answers the Auditor's help request in `decisions/reviews/2026-11-28-auditor-lead-session-changes.md`. It is returned to the Chief of Staff so it can be filed word for word (suggested location: `decisions/` alongside 0023, or `decisions/reviews/`). Anything marked **[unverified]** I could not confirm.

---

## Part 1: H5, the 13:55 session that ran on Recite Me's Claude account

**Verdict: changes needed.**
- **Data exposure:** low. I found no sign that Recite Me data entered SaaSFactory, or that SaaSFactory content reached anyone at Recite Me.
- **Ownership and contract exposure:** low to moderate. Only the CEO can judge it, because it depends on the wording of his contract.
- **Risk of it happening again:** high until a tool blocks it. Today nothing does. The access register line is a written rule only, which breaks standard 2.

### What I verified myself
- **The session is identifiable.** The local transcript `C:\Users\darry\.claude\projects\C--Users-darry-SaaSFactory\25a36e25-9b6e-45f8-ad71-3c7417115409.jsonl` covers 13:54 to 14:40 UTC on 2026-11-28 and has 44 subagent transcripts.
- **No connector was used.** I counted tool calls by tool name only and did not read their content. Across the main session and all subagents there were about 784 tool calls. **None was a connector (MCP) call and none was an Artifact publish.** 14 web searches or fetches ran, in two subagents (normal research).
- **One connector was loaded but never called.** The definitions for a claude.ai "Claude Docs" connector were loaded under that account. It was not called. So nothing was published or written into Recite Me's claude.ai workspace through a connector or as an Artifact.
- **The missing chat can be recovered.** The handover note says chat between 14:34 and 14:38 may be missing. It is in this transcript, which runs to 14:40, so it can be recovered.
- **What I did not read:** Recite Me's synced plugin folder, any Recite Me settings cache, and the contents of tool results.

### Where the conversation data sits now
1. **On the CEO's laptop.** The full transcript is stored as plain text in the folder above. Claude Code deletes these after 30 days by default, so this one goes around 2026-12-28 unless `cleanupPeriodDays` was changed. The laptop is the CEO's as far as the files show. **[unverified]** whether it is a Recite Me-issued or Recite Me-managed device. If it is, Recite Me IT may be able to reach these files.
2. **At Anthropic, under Recite Me's business contract.** Team and Enterprise accounts use Anthropic's Commercial Terms. Those terms say:
   - Retention is 30 days as standard. Anthropic's copy should therefore expire by about 2026-12-28 without anyone acting.
   - Anthropic "may not train models on Customer Content".
   - The one exception is if a Recite Me admin has opted the organisation into Anthropic's Development Partner Program. **[unverified]**
3. **Not in claude.ai chat history.** The session ran in the local Claude Code app, not in the web or cloud version. Local sessions do not show up as chats in Recite Me's claude.ai workspace. The CEO has no button to delete them on Anthropic's side; that only exists for cloud sessions. They simply expire.

### Who at Recite Me could see what
- **Usage figures: yes, very likely.**
  - Owners and Admins on Team and Enterprise plans have a Claude Code analytics page. It shows each user's email, sessions and lines of code accepted.
  - Organisations can also export a spend report showing each user's token use and estimated cost.
  - So a burst of activity on the CEO's seat on a Saturday afternoon could be visible, but not what it was about.
- **Conversation content: probably not, with two exceptions to check.**
  - **Monitoring.** If Recite Me has set up Claude Code monitoring (sending activity to its own logging service, which can include prompts and tool details) or organisation-wide settings, those would have applied to this session. **[unverified]** The CEO, as Chief Revenue Officer, can ask whoever runs Recite Me's Claude account whether monitoring is switched on. I did not read the settings cache, as instructed.
  - **Compliance records.** On an Enterprise plan, Owners have compliance tools covering chats and Artifacts. **[unverified]** whether these include local Claude Code conversations. No Artifacts were published, so there is nothing of that kind to find.
- **Plan type:** I don't know whether Recite Me is on Team or Enterprise. **[unverified]**

### Did Recite Me pay for it?
- **Yes, in the sense that it used the CEO's paid Recite Me seat.** About 45 minutes of heavy agent work (an eval run with many subagents) came out of that seat's allowance.
- **Extra money:** only if Recite Me's plan bills by usage or has extra usage switched on. **[unverified]**, and the amount would be small.
- **Our own usage readings are understated.** This usage also never counted against our weekly usage limit in decision 0022, so our usage readings for today understate the true work.

### Does it affect the ownership position in 0015?
- **0015 rests on the contract.** It says side ventures belong to the CEO because his contract allows them. Many employment contracts also claim work made "using the employer's time, equipment or resources". **[unverified]** whether his does. If it does, using a company-paid AI seat is a small but real foothold for a claim. That claim would cover only what was produced in that window, not SaaSFactory as a whole.
- **Under Recite Me's Anthropic contract, those outputs are Recite Me's.** The Commercial Terms say the customer "owns its Outputs", and that customer content is the customer's confidential information. The customer is Recite Me. This is a contract between Anthropic and Recite Me and does not by itself override his employment contract. But it does create a paper record that the 13:55 outputs were Recite Me's customer content.
- **What was produced in that window:**
  - eval run 1 replies and grades;
  - the DevOps, Architect and Product Manager instruction fixes (290971c);
  - the P-001 reuse case;
  - the records for 0018 and 0019;
  - the self-test findings (6dac4e3).
- **The practical stake is small.** This is process text and is easy to redo. Much of it is being rewritten anyway (Auditor H1 and M1).
- **This is not legal advice.** If the contract wording is unclear, a lawyer would cost money, so that is the CEO's call.

### Options for the CEO
| Option | What it means | Cost | Leaves open |
| --- | --- | --- | --- |
| A. Record only | Log it as an incident and in the risk register, and fix the check | Nothing | It was never mentioned to Recite Me; the paper record stays |
| B. Delete | The only copy he can delete is the transcript on his laptop. Anthropic's copy expires by itself around 28 Dec. Recite Me's usage figures can't be deleted by him | Nothing | Little benefit. Do not delete before deciding: the file is the evidence and holds the missing 14:34 to 14:38 chat |
| C. Redo the affected work | Re-create the outputs listed above on his personal account, then log that they are superseded | A few hours of agent time, much of it already planned | Removes the paper record from the work SaaSFactory keeps |
| D. Mention it to Recite Me | One line to whoever manages the account, for example: "I accidentally ran about 45 minutes of personal side-project work on my work Claude seat on Saturday. No Recite Me data was involved, and I've put a check in place so it can't happen again." | A short, possibly awkward conversation | Nothing. It removes any surprise if someone later spots the usage in the analytics page |

**Recommendation:**
- Do **A and C** now.
- The CEO rereads the contract clause on "company time, equipment or resources".
- Add **D** if the clause exists or he is unsure. Telling them is cheap, and the usage is probably visible to Recite Me's admins anyway.
- Keep the local transcript until he has decided. If the 30-day clean-up will run first, copy it to a private location outside the repo. It contains no Recite Me data, but it does not belong in git.

**Cost of waiting:** low. Nothing gets worse with time, except that the local evidence copy auto-deletes around 2026-12-28. The recurrence risk is what matters: every new session started on the wrong account adds to the exposure.

### What the session self-test should check (team-owned; the hook part needs CEO approval because it changes `.claude/`)
1. **Signed-in account check (mandatory, before any work).**
   - Run `claude auth status`, which returns JSON and exits 1 if not signed in.
   - Check that the sign-in method is `claude.ai` and that the organisation and account match the CEO's personal organisation.
   - Record the expected organisation ID (an identifier, not a secret) in `brain/access-register.md`.
   - If it doesn't match: stop, work read-only, tell the CEO.
   - **[unverified]** the exact field names in the JSON. DevOps must confirm them on the laptop before writing the check.
2. **Enforce it with a tool, not a sentence.**
   - Add a project hook that runs the same check when a session starts and on each prompt, and blocks prompts on a mismatch.
   - The `forceLoginOrgUUID` setting is only enforced through machine-wide managed settings. It would therefore also block the CEO's legitimate Recite Me work on the same laptop, so I don't recommend it unless he does Recite Me work elsewhere.
3. **Separate the two accounts on the laptop.**
   - Run Recite Me work under its own Claude Code configuration folder (`CLAUDE_CONFIG_DIR`, for example a desktop shortcut called "Claude - Recite Me").
   - The default profile, which SaaSFactory uses, then never holds the Recite Me sign-in.
   - The self-test checks `configDirectory` in the `auth status` output is the default one.
   - This costs nothing and turns a "remember to switch" habit into a separation the setup enforces.
4. **List synced plugins and loaded connectors** and fail on anything from an unexpected organisation or without a filed report. This is the open process note in 0023, and finding 10 there is the same issue.
5. **Record the account and Claude Code version in every eval results file** (also closes part of Auditor M2).

---

## Part 2: M5, do 0023's Artifact conditions cover the Design canvas and Design System?

**Verdict: changes needed (approve with extra conditions).**

0023's **content** rules carry over unchanged: made-up data only, no personal data, no Recite Me material, no secrets, never public, source kept in the work folder, deleted within 90 days. But 0023 assessed plain HTML Artifact pages. The Design canvas and Design System have extra features that 0023 never looked at: browser editing, exports to other services, sources pulled in from connectors and code repos, and organisation-wide defaults. Those need their own conditions.

The Chief of Staff's extension at 15:12 was a reasonable reading for the content rules. It was not a Security verdict for the rest. M5 closes once the conditions below are written into `product-designer.md` and `handoffs.md` (the `.claude/agents/` file goes through the approval route in Auditor H4).

### What the current docs say (read 2026-11-28)
- **Design canvas.** This is the Claude Design Artifact template.
  - It is started with `/design` in Claude Code (version 2.1.265 or later) or by naming the template.
  - It produces artboards on a canvas. The owner can edit elements in the browser, and edits "save automatically". There is no version history yet.
  - Export options: .zip, PDF, PPTX, Google Slides, standalone HTML and PNG.
  - "Send to" integrations: Canva, Adobe, Gamma, Miro, Netlify, Vercel, v0 and Wix.
  - "Handoff to Claude Code" goes to the local app or to the web version.
  - Sharing lets the owner choose who can view, comment or edit.
  - It uses the same usage limits as the rest of Claude.
- **Design System.** This is a Claude Design feature, in beta. It is not a separate template in Anthropic's list of Artifact templates.
  - It is built "from connected apps, uploaded files, Figma files, decks, logos, and fonts", or from a code repo via `/design-sync` in Claude Code.
  - It lives in the organisation's settings. If it is "Published", new Claude Design projects in that organisation use it by default.
  - Design systems moved from the old standalone claude.ai/design (which closes on 2026-12-14) can be permanently deleted if nobody opens them for the retention period.
- **On the CEO's individual plan**, the "organisation" is his personal one, so nobody else can see these. On that plan the only sharing route beyond him is a public link (finding 5 in 0023).
- **[unverified]** what a "type link" does. If it opens the Artifact in claude.ai's web chat rather than in Claude Code, our project permission rules (including the `Artifact` publish confirmation) **do not apply at all**.

### Findings
1. **Medium: one-click exports and integrations bypass standard 8.** "Send to" Canva, Adobe, Gamma, Miro, Netlify, Vercel, v0, Wix or Google Slides, and handoff to the web version of Claude Code, each send our designs to a third party or a cloud session that has had no Security report.
   - **Fix:** forbidden. Export only to local files (.zip, PDF, HTML, PNG), saved into the product's work folder. Each integration needs its own report before use.
2. **Medium: the publish confirmation is unproven for these types.** M4 is still open, and template and `/design` publishes may not go through the same check as a plain page. A web-chat start would skip it entirely.
   - **Fix:** DevOps tests one `/design` publish and one Design System creation with made-up content and records whether the `Artifact` confirmation appears. Until that is proven, the Chief of Staff starts design Artifacts only from Claude Code (not web chat) and confirms the content by hand before each publish.
3. **Medium: a Design System built in the wrong account mixes the businesses.** Projects automatically pick up the signed-in organisation's published design system. In a session signed in to Recite Me, Recite Me's brand could flow into our designs, and our designs would land in Recite Me's organisation.
   - **Fix:** the Part 1 account check must pass before any design publish.
4. **Low: design system sources.** The fix is to build the system only from our own repo:
   - Build it only from tokens and files in the SaaSFactory product repo (Foundation Kit), by local upload or `/design-sync` run in that repo.
   - Never from connected apps, Figma, or uploaded third-party or Recite Me brand assets.
   - Never by migrating any non-SaaSFactory system from claude.ai/design.
   - Set "Published" or the default only on purpose, and log it.
5. **Low: browser edits create a second, unlogged version.** The CEO's direct edits on the canvas exist only on claude.ai, with no history (standard 3). This also bears on Auditor M8.
   - **Fix:** before any gate decision, export the canvas to the work folder. The gate record names the export (date and file) the CEO approved. The work-folder file is the version of record.
6. **Low: sharing.** Treat any use of the Share control (view, comment or edit) as a CEO decision each time, as finding 5 in 0023 says.
7. **Low: retention.** Delete with `/artifacts` then `d`, or on claude.ai. Design systems can also be auto-deleted after inactivity, so the source must live in the repo. Keep a register of design links with an owner (Auditor L8).
8. **Note: other templates are out of scope.** Docs and Sheets need the Claude Docs connector, which is blocked under 0025. They stay out until they have their own report.
9. **Note: cost.** £0 extra, but canvas work counts against the same usage limits. Record it under the 0022 usage limit. The Design System feature is in beta, so re-review if the docs change materially.

### Process note for the improvement log
A Security approval was extended by the role that needed it, without Security. Rule proposal: only Security extends or reinterprets a Security verdict. The Chief of Staff routes a help request instead. This is a small cost and would have caught M5 at 15:12.

---

## What I checked and how
- **Read:**
  - the Auditor report (H5, M5);
  - the 13:55 recovered handover note;
  - the Recite Me client pack;
  - decision log entries around 0015;
  - 0023 in full;
  - the access register;
  - `sessions.md` (self-test);
  - `product-designer.md` lines 28 to 41;
  - the handoffs and proposal-log references;
  - `.claude/settings.json`.
- **Transcript check:**
  - Identified the 13:55 session transcript by its timestamps.
  - Counted tool calls by name only (connector, Artifact and web tools) across the main session and its 44 subagent files.
  - Grepped the repo for Artifact links (none found).
  - Did not read tool results, the Recite Me synced plugin folder or any Recite Me settings cache.
- **Online, read 2026-11-28:** Claude Code docs on Artifacts, data usage, CLI reference and settings reference; Anthropic Commercial Terms; Claude help-centre articles on Claude Design, design systems, Artifact templates, Team data export and usage analytics.
- **Not verified:**
  - Recite Me's plan type, usage billing, monitoring, organisation-wide settings or Development Partner Program status;
  - whether the laptop is Recite Me-managed;
  - the field names in `auth status`;
  - whether Enterprise compliance tools cover local Claude Code conversations;
  - what a "type link" triggers;
  - whether the `Artifact` confirmation fires for Design publishes;
  - the wording of the CEO's employment contract.

## Sources
- [Claude Code docs: Artifacts](https://code.claude.com/docs/en/artifacts)
- [Claude Code docs: Data usage](https://code.claude.com/docs/en/data-usage)
- [Claude Code docs: CLI reference](https://code.claude.com/docs/en/cli-reference)
- [Claude Code docs: Settings reference](https://code.claude.com/docs/en/settings-reference)
- [Anthropic Commercial Terms](https://www.anthropic.com/legal/commercial-terms)
- [Get started with Claude Design](https://support.claude.com/en/articles/14604416-get-started-with-claude-design)
- [Set up your design system in Claude Design](https://support.claude.com/en/articles/14604397-set-up-your-design-system-in-claude-design)
- [What are artifacts and how do I use them](https://support.claude.com/en/articles/17153992-what-are-artifacts-and-how-do-i-use-them)
- [Export your organization's data](https://support.claude.com/en/articles/13346720-export-your-organization-s-data)
- [Claude Code usage analytics](https://support.claude.com/en/articles/12157520-claude-code-usage-analytics)

## Files relevant to this report
- C:\Users\darry\SaaSFactory\decisions\reviews\2026-11-28-auditor-lead-session-changes.md
- C:\Users\darry\SaaSFactory\decisions\0023-design-skills-security-report.md
- C:\Users\darry\SaaSFactory\brain\sessions\2026-11-28-1355-lead-company-recovered.md
- C:\Users\darry\SaaSFactory\brain\access-register.md
- C:\Users\darry\SaaSFactory\departments\office-of-ceo\sessions.md
- C:\Users\darry\SaaSFactory\.claude\agents\product-designer.md
- C:\Users\darry\SaaSFactory\departments\product-engineering\handoffs.md
- C:\Users\darry\.claude\projects\C--Users-darry-SaaSFactory\25a36e25-9b6e-45f8-ad71-3c7417115409.jsonl (the 13:55 transcript; keep it until the CEO decides, and never commit it)
