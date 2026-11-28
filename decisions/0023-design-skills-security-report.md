# 0023: Security report on the design plugin, design connectors, artifact-design and private Artifact links

- **Date:** 2026-11-28
- **Status:** Security verdict filed. CEO decisions pending on: protected-settings changes (deny design connectors, confirm every Artifact publish, add the Product Designer agent), switching off live claude.ai connectors (finding 2), and the second Claude account on the laptop (finding 10). See `brain/decisions-waiting.md`.
- **Asked by:** Chief of Staff, for the UX/UI design role (proposal: `work/quick/2026-11-28-design-role-proposal.md`)
- **Report below:** filed word for word by the Chief of Staff (Security cannot write files).

---

**Security report: design plugin, design connectors, the artifact-design skill and private Artifact links (standard 8 check for the UX/UI design role)**

**Overall verdict: approve with conditions.** There are no critical findings. There are two high findings. One is latent: it only becomes real if someone signs in to the design connectors, so the fix is not to connect them. The other is out of scope but already live: three claude.ai connectors are switched on in sessions (finding 2). Neither needs a risk acceptance as long as the conditions below are followed. Finding 2 needs a decision from the CEO.

**Verdicts per item**

| Item | Verdict |
| --- | --- |
| Design plugin skills (all 7: design-critique, accessibility-review, ux-copy, design-system, design-handoff, user-research, research-synthesis) | Approve with conditions |
| Design plugin connectors: Figma, Notion, Linear, Slack, Asana, Atlassian, Intercom | Reject for now. Do not sign in. Each one needs its own Security report before use. Intercom is rejected outright. |
| Design plugin placeholder connectors: Gmail, Google Calendar (empty URLs, inert) | Reject. Do not configure them. |
| Built-in `artifact-design` skill | Approve |
| Publishing prototypes as private Artifact links on claude.ai | Approve with conditions |

**What to pin**
- Plugin: `design` from the `knowledge-work-plugins` marketplace, marketplace kind `anthropic_catalog`, server plugin id `plugin_01XXJmxLXPEhPMmnxmrgntNw`.
- Synced copy: manifest version `0040`, updatedAt `2026-09-22T20:19:51Z`. `plugin.json` version `1.2.0`, author Anthropic.
- Upstream: `github.com/anthropics/knowledge-work-plugins`, path `design`, reviewed_commit `5e504ae11498f2b8daa30d86b7dab97b2ecd8092`. The directory review is marked `state: done` by Anthropic.
- artifact-design: built into Claude Code and covered by the Claude Code version. There is nothing separate to pin.

**What I checked and how**
- **Install location.** The plugin is at `C:\Users\darry\.claude\plugins\synced\b84023ec-1c87-4d41-85c4-cf54ca3f1870_39f0e6a7-9af4-4a3e-b9ca-ab422d81ae24\design\`.
- **Which account it comes from.** The folder name is the org id plus the account id. I matched both against `C:\Users\darry\.claude.json`. They are the CEO's own personal (individual-plan) organisation, the same one Claude Code is signed in with. It is not a client business account.
- **How it got there.** `design.meta.json` shows the plugin arrives by claude.ai account sync. It is not listed in the team's `.claude\settings.json` `enabledPlugins`; that only lists Superpowers.
- **Every file in the plugin, read in full.** `.claude-plugin\plugin.json`, `.mcp.json`, `CONNECTORS.md`, `README.md` and the seven `skills\*\SKILL.md` files. The `.in_use\` entries are process-id lock markers, not code.
- **No hooks, scripts, binaries, commands folder or agents.** The plugin is Markdown prompt text plus one MCP server list. Nothing runs at install or at session start.
- **Upstream comparison at commit 5e504ae.** `.mcp.json` and `plugin.json` match the local copy exactly. `accessibility-review\SKILL.md` matches. The upstream folder tree is the same (`.claude-plugin`, `skills` with the same 7 folders, `.mcp.json`, `CONNECTORS.md`, `README.md`, and no hooks or scripts). I did not byte-compare the other six SKILL.md files against upstream, but I read all of them locally and none contains code.
- **Licence.** The repository root LICENSE at that commit is Apache-2.0, which is on the allowed list.
- **What each skill does.** Each one is a review or writing template. Six of them take an argument (a Figma URL, a web URL, a file or pasted text). The `@$1` reference means the agent reads the named file or fetches the named URL with its normal tools. With connectors connected, the skills tell the agent to pull from Figma, Intercom, Notion or analytics, and to write back: "Create tickets", "Publish updated documentation to your wiki", "Publish the synthesis to your research repository". Without connectors, nothing leaves the machine except the normal model traffic to Anthropic that every session already has.
- **`.mcp.json`.** It defines remote HTTP MCP servers for Slack (`mcp.slack.com`, with a public OAuth client id and a localhost:3118 callback, which is not a secret), Figma, Linear, Asana (v2), Atlassian, Notion and Intercom. Gmail and Google Calendar have empty URLs. Each server does nothing until someone completes an OAuth sign-in. After sign-in, it acts with the full permissions of the signed-in account, both reading and writing.
- **artifact-design.** This is a built-in Claude Code skill, not part of the plugin. Its description is "Design guidance and fundamentals for Artifacts". It is first-party and is guidance only. `.claude.json` shows it has been used 4 times on this machine.
- **Artifacts.** I read the current Claude Code Artifacts documentation in full: hosting, visibility, sharing per plan, content security policy, connectors, publish prompts, deletion and availability.
- **Cost.** I checked Figma's MCP plan limits.

**Findings**

1. **High (latent): connectors would bring client and customer data into factory sessions.** The CEO's existing sign-ins for Slack, Atlassian, Figma, Notion, Asana or Intercom may well be Recite Me workspaces. Signing in would let any SaaSFactory agent read and write that data, which breaks standard 10. Intercom and "user feedback" sources hold real people's names, emails and conversations, which is UK GDPR personal data. The skills also tell the agent to write back (tickets, wiki pages, messages). Content pulled from these tools is untrusted and can carry prompt-injection text.
   - **Fix:**
     - Do not sign in to any design-plugin connector.
     - DevOps adds deny rules for the plugin's MCP tools to the project `.claude/settings.json`. The pattern is likely `mcp__plugin_design_<server>__*`; DevOps should confirm the exact tool names in `/mcp` first. This is a `.claude` change, so it needs the CEO's approval.
     - If a connector is needed later (Figma is the likely one), it gets its own report. It must use a SaaSFactory-only account that has never held Recite Me files.
     - Intercom is rejected outright: it is paid and its purpose is customer personal data.

2. **High (out of scope, already live, needs the CEO's attention): claude.ai connectors are switched on in sessions without a standard 8 report.** This session has the claude.ai "Google Drive", "Typefully" and "Claude Docs" connectors loaded.
   - Google Drive gives every agent session read and write access to the CEO's Drive. That Drive may hold Recite Me or other personal files; I did not look and should not.
   - Typefully can publish social posts publicly, which touches brand and positioning, a CEO decision.
   - Claude Docs creates documents on claude.ai.
   - **Fix:** Disable these connectors for SaaSFactory sessions until each has a Security report. Claude Code supports disabling claude.ai connectors per session or project. Raise this with the CEO as a decision.

3. **Medium: the plugin cannot be pinned through team settings.** It arrives by account sync, not through `enabledPlugins`, so a new catalog version (after `0040` / 1.2.0 / `5e504ae`) would load unreviewed with no warning. This is the same pattern as the open Superpowers pinning item.
   - **Fix:** Add a check to the session-start self-test. It should fail if the synced `design\.claude-plugin\plugin.json` version is not `1.2.0` or the manifest version is not `0040`. Better still, it should hash the `design` folder against a recorded value. Re-review whenever the check fails. This is a team-owned fix.

4. **Medium: the accessibility skill targets the wrong standard.** `accessibility-review` and `design-critique` audit against WCAG 2.1 AA, and our standard 6 is WCAG 2.2 AA. The skill also labels 2.5.5 (44x44px) as AA, but it is AAA. It leaves out the 2.2 AA criteria: 2.4.11 Focus Not Obscured, 2.5.7 Dragging Movements, 2.5.8 Target Size Minimum (24x24px), 3.2.6 Consistent Help, 3.3.7 Redundant Entry and 3.3.8 Accessible Authentication. The last one matters for our sign-in work. A design role relying on this skill would pass work that fails our own standard.
   - **Fix:** The UX/UI role card states that WCAG 2.2 AA overrides the skill's checklist and includes the missing criteria. The role's eval should include a case that catches a 2.2-only failure.
   - Medium findings are accepted by Tech Lead and Security together; I accept this one only with the fix above in place.

5. **Medium: Artifacts can be published without a prompt, and the only way to share is a public link.** The docs say Claude "may publish an artifact on its own", and a publish in response to a typed prompt can go through without asking. On the CEO's individual plan, "private" means only the account owner can see it, which is the CEO; that suits prototypes for him. The only sharing option on this plan is a public link that anyone on the internet can open without signing in.
   - **Fix:**
     - Add `Artifact` to `permissions.ask` in the project settings so every publish is confirmed. DevOps should check this works; it is a `.claude` change, so it needs the CEO's approval.
     - The role card forbids using the Share control. Making any artifact public is a CEO decision, made each time.

6. **Low: research data.** `user-research` and `research-synthesis` accept transcripts, survey CSVs, support tickets and NPS responses.
   - **Fix:**
     - Use only made-up data, or real research where the participants consented to SaaSFactory using it.
     - Minimise and pseudonymise before the data goes into a session: P1, P2 and so on, with no names, emails, employers or recordings.
     - Store synthesis outputs in the product repo, never in the factory repo, and never with raw transcripts.
     - Raw research data needs a lawful basis and a retention period written down before the first real study.

7. **Low: fetched URLs are untrusted.** Skills that take a URL will fetch third-party pages. Treat that content as data, not as instructions; the standard agent rule already covers this. Do not pass URLs that carry tokens or session ids.

8. **Low: third-party code and font requests inside artifacts.** Pages may load scripts from cdnjs, unpkg, jsDelivr, the Tailwind CDN and the jQuery CDN, and fonts from Google Fonts. Fonts from Google send the viewer's IP address to Google.
   - **Fix:** Prefer inline code. If a library is used, pin an exact version (no "latest" tags). Inline the fonts for anything that will ever be shown to real people.

9. **Low: retention.** Individual plans have no retention policy for artifacts; they last until someone deletes them.
   - **Fix:** Keep the source file in the work folder (written or it didn't happen) and log the artifact link there. Delete the artifact with `/artifacts` and then `d` once its gate is decided, or after 90 days at most.

10. **Low: second synced account on this machine.** There is a second synced plugin folder (`ad371a14-..._ba854f76-...`) for a different Claude account or organisation. If it belongs to a client business, SaaSFactory sessions must never run signed into it, and client sessions must never run signed into the SaaSFactory account.
    - **Fix:** The Chief of Staff confirms with the CEO which account that is. The session self-test should check that the signed-in org is the expected one.

11. **Low: credit.** If we adapt wording from these skills into our own role cards or skills, credit it under Apache-2.0 in `THIRD-PARTY-NOTICES.md`.

12. **Advice for the CEO, no severity: training setting.** On an individual plan, whether conversations can be used to improve Anthropic's models depends on the account's privacy setting. This applies to every session and is not specific to artifacts. Recommend the CEO confirms the setting is off before any real customer or research data is used anywhere.

**Conditions: design plugin skills**
- Use them standalone only: no connectors (findings 1 and 2).
- WCAG 2.2 AA overrides the skill's checklist (finding 4).
- Research data rules as in finding 6.
- No Recite Me material of any kind goes into a skill: no screens, brand, copy, customers or research.
- The self-test pin check is added (finding 3). Until it exists, re-check `plugin.json` 1.2.0 and manifest `0040` at the start of each design session.

**Conditions: Artifact links**
- **Acceptable in a private Artifact:**
  - made-up data;
  - SaaSFactory's own non-personal content: prototype screens, flows, design options, copy drafts;
  - placeholder prices clearly marked as placeholders;
  - anonymised internal diagrams.
- **Must never go in an Artifact, private or public:**
  - Any real person's personal data: customers, prospects, research participants, interviewees, staff, or the CEO's contacts. This includes names, emails, quotes, screenshots and recordings.
  - Any Recite Me data: customer lists, screens, brand assets, internal documents, metrics.
  - Secrets of any kind: API keys, Supabase keys (especially the service key), tokens, real invite links, `.env` values, connection strings, URLs with credentials.
  - Content pulled through any connector, and connector-backed (live data) pages.
  - The file-download capability.
  - Legal terms, contracts, financials or unannounced pricing presented as final.
  - Real sign-in forms that would collect real credentials. Artifacts are static and cannot authenticate anyone.
  - Copies of the constitution, decisions or brain files beyond what the prototype needs.
- **Never share publicly** (finding 5). Turn on publish confirmation.
- **Customer-facing prototypes** should meet WCAG 2.2 AA, so that what the CEO approves can actually be built.
- **Libraries and fonts** pinned or inlined (finding 8). Retention and deletion as in finding 9.
- **Availability:** Artifacts need a claude.ai sign-in. They are off by default in the Agent SDK and in `-p` headless runs, and the feature is in beta.

**Cost (spend limit £0)**
- **Skills and artifact-design:** £0 extra. They use the Claude plan allowance, and styled artifact pages are token-heavy, so they count against the decision 0022 weekly-usage guardrail.
- **Artifacts:** included in the plan.
- **Connectors:** not £0 in practice.
  - Figma's free Starter plan allows only a handful of MCP calls a month (Figma's own pages say 6 or 20) and would quickly push toward a paid seat.
  - Intercom has no free plan.
  - Slack, Linear, Notion, Asana and Atlassian have free tiers, but any upgrade would be spend that goes to the CEO.

**Process notes for the improvement log**
- Account-synced plugins and claude.ai connectors get around both `enabledPlugins` and standard 8. Stuff arrives on the machine with no install step. The self-test should list every loaded plugin and connector and fail on anything without a filed report.
- As noted in 0018, approving by upstream repo plus commit SHA (here `5e504ae11498f2b8daa30d86b7dab97b2ecd8092`) is more robust than approving by source name.

Sources:
- [Claude Code docs: Share session output as artifacts](https://code.claude.com/docs/en/artifacts)
- [anthropics/knowledge-work-plugins, design at 5e504ae](https://github.com/anthropics/knowledge-work-plugins/tree/5e504ae11498f2b8daa30d86b7dab97b2ecd8092/design)
- [Figma MCP server: rate limits and access](https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/)
- [Figma MCP server: plans, access and permissions](https://developers.figma.com/docs/figma-mcp-server/plans-access-and-permissions)

Local files reviewed (read-only):
- `C:\Users\darry\.claude\plugins\synced\b84023ec-1c87-4d41-85c4-cf54ca3f1870_39f0e6a7-9af4-4a3e-b9ca-ab422d81ae24\design\` (all files)
- `C:\Users\darry\.claude\plugins\synced\b84023ec-1c87-4d41-85c4-cf54ca3f1870_39f0e6a7-9af4-4a3e-b9ca-ab422d81ae24\manifest.json` and `design.meta.json`
- `C:\Users\darry\.claude\plugins\plugin-directory-cache-v2.json` (design entry)
- `C:\Users\darry\SaaSFactory\.claude\settings.json`
- `C:\Users\darry\SaaSFactory\decisions\0018-superpowers-source-security-report.md` (format)
