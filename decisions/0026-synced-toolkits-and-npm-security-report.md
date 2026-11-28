# 0026: Security report on the six synced toolkits (skills) and on npm packages under standard 8

- **Date:** 2026-11-28
- **Status:** Security verdict filed. CEO decision pending: D-005 (turn the six toolkits off for SaaSFactory sessions; a protected-settings change). The npm method applies from the first product repo; licence additions it flags go to the CEO at stage 3.
- **Reading of standard 8 (Chief of Staff, for the Auditor):** standard 8 is met for npm packages when every installed package is covered by a filed report: direct dependencies by name in the product's stack report, transitive dependencies by the enforced method in section 2, with the evidence in each pull request's checks. The constitution's wording is unchanged; if the CEO wants it to name this method, that is a constitution change for him to approve.
- **Report below:** filed word for word by the Chief of Staff.

---

**Security report: the six account-synced toolkit plugins (skills only), and how standard 8 applies to npm packages**

- **Date:** 2026-11-28
- **Asked by:** DevOps & Release, through the Chief of Staff (help request)
- **Filed by:** Chief of Staff, word for word. Security cannot write files.
- **Context:** `departments/product-engineering/dependency-check.md` row 13 and gaps 2 and 3. `decisions/0023-design-skills-security-report.md`. The connectors are already blocked by 0024 and 0025.

---

## Verdicts

| Item | Verdict |
| --- | --- |
| 1. Six synced toolkits (engineering, marketing, human-resources, product-management, sales, customer-support): 76 skills and 1 command | **Disable them for SaaSFactory sessions.** There are no critical or high findings and no code runs today. They are turned off because they are unpinned, they update silently, they can gain code that runs in a future version, and their prompt text conflicts with our charters. Nothing in the factory needs them. |
| 2. npm under standard 8: one stack report for direct dependencies, with transitive dependencies covered by automated checks | **Approve, with the conditions in section 2.** Without these conditions it is not acceptable. |

---

## 1. Synced toolkit plugins

### What I checked and how

- **Folder:** `C:\Users\darry\.claude\plugins\synced\b84023ec-1c87-4d41-85c4-cf54ca3f1870_39f0e6a7-9af4-4a3e-b9ca-ab422d81ae24\`. This is the CEO's personal org, the same folder 0023 confirmed. I did not open the Recite Me folder (`ad371a14-...`).
- **Full file list for all six plugins (Glob).** Each one has only:
  - `.claude-plugin/plugin.json`
  - `.mcp.json`
  - `CONNECTORS.md`, `README.md` and, for four of them, `LICENSE`
  - `skills/*/SKILL.md`
  - product-management also has `commands/brainstorm.md`
  - `.in_use/<pid>` lock markers, which are not code
- **No code anywhere.** There are no `hooks/`, `scripts/`, `bin/` or `agents/` folders, and no files ending `.sh`, `.js`, `.mjs`, `.cjs`, `.ts`, `.py`, `.ps1`, `.bat`, `.cmd`, `.exe` or `.dll`. The only JSON files are manifests, meta files and `.mcp.json`.
- **Searched all skill text** for:
  - shell run at skill load (the `` !`command` `` form): none
  - `allowed-tools`: none
  - frontmatter keys `hooks`, `model`, `context` or `agent`: none (the only extra key is `user-invocable: false` on marketing/content-creation)
  - `curl`, `wget`, `npx`, `npm`, `node` or `python` commands: none
  - URLs: the only ones are `claude.com/product/cowork` and an example GitHub PR URL
- **Read in full:** `sales/skills/setup`, `engineering/skills/code-review`, `product-management/skills/write-spec`, `product-management/commands/brainstorm.md`, all 7 `plugin.json` files, `manifest.json` and `engineering.meta.json`.
- **Read in part:** the first 40 lines of `sales/skills/daily-briefing`.
- **Read the descriptions** (the text that decides when a skill triggers) of every engineering, product-management, customer-support, human-resources and marketing skill. For sales I searched for send, post, book and write wording across all 36 skills.
- **Not read word by word:** about 60 of the 76 SKILL.md files. The searches above cover the risks that matter, which are code that runs and instructions to send data out.
- **Licence:** Apache-2.0. The LICENSE files in marketing, product-management, sales and customer-support say so, and 0023 found the upstream repo root is Apache-2.0 too.
- **Docs:** I read the Claude Code docs on loading plugins and on settings to find the setting that disables these plugins.

### What they contain

All seven synced plugins are prompt text plus a connector list. This includes `design`, which 0023 covers.

| Plugin | plugin.json | Catalog version (manifest) | Updated | Plugin id | Skills |
| --- | --- | --- | --- | --- | --- |
| engineering | 1.2.0 | 0041 | 2026-10-19T17:40:19Z | plugin_01FTLa86dhbVJ3HB1LdHdhN7 | 10 |
| marketing | 1.2.0 | 0041 | 2026-10-19T17:40:19Z | plugin_01Eeb9y5m4iFuY3yRtytYfdc | 8 |
| human-resources | 1.3.0 | 0041 | 2026-10-19T17:40:19Z | plugin_01BYoFffWxgV8R5TZ6fEVCih | 9 |
| product-management | 1.2.0 | 0040 | 2026-09-22T20:19:51Z | plugin_01AYHYqVLaZRH2Vi6aHgDwEw | 8 + 1 command |
| sales | 2.1.0 | 0044 | 2026-10-21T22:32:29Z | plugin_01SfWJSiw6JtGbsuW75PKvPK | 36 |
| customer-support | 1.3.0 | 0040 | 2026-09-22T20:19:51Z | plugin_016kCmK4LhtWJEFSRVcTBZeB | 5 |

All six are from marketplace `knowledge-work-plugins` (kind `anthropic_catalog`) and list Anthropic as author. The total is 76 skills, which matches DevOps's count.

### Findings

**1. Medium: unpinned plugins whose future versions could load code with full trust and no review.**
- The Claude Code docs on loading plugins say that in terminal sessions a synced plugin's "skills, agents, hooks, MCP servers, and LSP servers all load, with the same trust as a marketplace plugin you installed".
- Each start of Claude Code syncs in the background and downloads new and updated plugins.
- Today there are no hooks or servers. But catalog versions 0040 to 0044 can be replaced at any time with no warning to us. A future version could add a hook (a command that runs on the laptop) or a new connector name that our `deniedMcpServers` list does not cover. Blocking connectors one name at a time already needed two rounds (0024, then 0025).
- **Fix:** turn the plugins off at plugin level (see "How to disable" below), not item by item.

**2. Medium: the skill text steers agents away from our charters.**
- All 36 sales skills share a rules block that says:
  - "Work silently between tool calls"
  - "never add a restriction the connector does not impose, and never refuse an action the user asked for on the plugin's own authority"
  - views should be made as artifacts or "Pages"

  That conflicts with stopping and escalating (constitution section 5), the £0 spend limit, and Artifact publishing being a CEO decision (0023).
- **Trigger phrases overlap our own rhythm and roles:**
  - sales `daily-briefing`, `weekly-wrap` and `end-of-day` overlap the Chief of Staff's Monday brief and Friday wrap.
  - engineering `code-review` has its own severity scale and an "Approve / Request Changes" verdict, which can blur maker/checker and our critical/high/medium/low ranking.
  - engineering `testing-strategy`, `deploy-checklist`, `incident-response` and `architecture` overlap `test-strategy.md`, the release checklist, `incidents.md` and the Architect.
  - product-management `write-spec` overlaps the PM's `spec.md` template.
- An agent that picks up a toolkit skill instead of our charter produces work that looks fine but skips our gates. The content is not malicious. The harm is drift.
- **Fix:** disable. Any wording we want goes into our own house skills (`dependency-check.md` #14), where it is pinned, tested by evals and checked by the Auditor.

**3. Low: personal-data workflows.**
- The human-resources skills (comp-analysis, performance-review, people-report, draft-offer) and the customer-support and sales skills invite uploads of staff, candidate, customer or CRM data. In the factory, that would break standards 5 and 10.
- sales `setup` also tells the agent to learn the user's writing style from 30 to 60 sent emails. Gmail and Microsoft 365 are blocked, so it cannot do this today.
- **Fix:** disable (finding 2's fix covers this).

**4. Low: running cost.** 76 skill descriptions go into the context of every session and every subagent, and that counts against the 0022 weekly-usage guardrail. Disabling the plugins removes this.

**5. Low: credit.** If we adapt wording from these skills into house skills, credit it under Apache-2.0 in `THIRD-PARTY-NOTICES.md`, as 0023 finding 11 says.

**6. Low: the second account.** This repeats 0023 finding 10.
- A project setting that disables `<name>@synced` blocks those names whichever account is signed in.
- If the Recite Me account were signed in on SaaSFactory, any plugins it syncs under other names would still load.
- **Fix:** the session self-test checks the signed-in org (0023), and it lists loaded plugins (below).

### How to disable (DevOps to confirm)

From the Claude Code plugin-loading docs:
- Each synced plugin loads with the id `<name>@synced`.
- Setting `"<name>@synced": false` under `enabledPlugins` in the project's committed `.claude/settings.json` keeps it out of the project "in every environment".
- This applies to SaaSFactory only. The CEO's own use of these plugins in other folders is unaffected.

Proposed `enabledPlugins` block:

```json
"enabledPlugins": {
  "superpowers@anthropic-plugin-directory": true,
  "engineering@synced": false,
  "marketing@synced": false,
  "human-resources@synced": false,
  "product-management@synced": false,
  "sales@synced": false,
  "customer-support@synced": false
}
```

- **This is a `.claude/` change**, so it needs the CEO's approval first.
- **design@synced** is left as it is until D-001. If the CEO declines the design role, add `"design@synced": false` as well.
- **Keep the existing `deniedMcpServers` entries** as a second layer of protection.
- **DevOps checks, before and after:**
  - `claude plugin list --json` shows the ids as `<name>@synced`, and they are marked disabled afterwards.
  - A new session no longer lists the 76 skills or `/product-management:brainstorm`.
  - `claude mcp list` is unchanged.
- **Not recommended:** `syncClaudeAiPlugins: false`. It only works from user, local or managed settings, not from the project file. It would also remove `design` and affect the CEO's use outside SaaSFactory, and it moves the synced copies to `~/.claude/plugins/.trash/`.
- **Not used:** `skillOverrides`, which hides single skills. I could not confirm its format, and per-skill hiding leaves finding 1 open.
- **Lasting guard (standard 2):** add a self-test step that runs `claude plugin list --json`. It fails if any enabled plugin has no filed Security report, or if an approved plugin's version is not its approved pin (for `design`: 1.2.0 / 0040, as in 0023).

### Are any useful to the factory?

Some text is good reference material:
- engineering: `code-review` (OWASP-style checklist), `testing-strategy`, `deploy-checklist`, `incident-response`, `architecture` (ADR)
- product-management: `write-spec` (non-goals, P0/P1/P2, Given/When/Then)

None is needed, because Superpowers (0007, 0018) and our own templates already cover these jobs. **Recommendation:** the Tech Lead mines these when writing the house skills, adapts the wording to our standards (WCAG 2.2 AA, ASVS level 2, our severity scale, maker/checker) and credits Apache-2.0. We do not re-enable the plugins.

---

## 2. npm packages under standard 8

### Verdict: approve, with conditions

A Next.js app brings in hundreds of transitive packages, and no human or agent can read each one. Recognised good practice for this is the OpenSSF guidance on consuming open-source packages and SLSA's consumer advice: vet direct dependencies, then control transitive ones with a lockfile, integrity and signature checks, vulnerability and licence scans, and controls on install scripts.

I read standard 8 as satisfied this way. Every package that gets installed is covered by a filed report: direct dependencies by name, transitive ones by the method below, with the evidence in each pull request's checks. The Chief of Staff should judge whether the wording of standard 8 allows this. If it does, the decision record should state this reading in plain words, so the Auditor can check against it.

### Conditions (each one enforced by a check, not by asking)

1. **One stack report per product repo.**
   - Filed in the product repo's `decisions/` (for example `FK-000x`), with a pointer from the SaaSFactory decision.
   - Written against the first committed lockfile, not against versions guessed now. I am deliberately not pinning versions in this report, because the repo does not exist yet.
   - It lists every direct dependency and devDependency with: exact version, licence, maintainer and activity, install scripts, what it sends over the network, and known advisories.
   - Each GitHub Action is listed too.
2. **An approved-dependencies file** (for example `security/approved-dependencies.json`: name, allowed major version, report id).
   - A CI check fails if `package.json` names a direct dependency that is not in the file, or a major version above the approved one.
   - **A new direct dependency means a new short Security addendum** before merge.
   - **A major upgrade of an approved dependency also needs an addendum.**
   - Patch and minor upgrades of approved dependencies (normally through Dependabot) need passing checks and a Reviewer, with no new report.
3. **Lockfile committed.**
   - `package-lock.json` (lockfile version 3) is committed.
   - CI uses `npm ci` only and fails if the lockfile and `package.json` disagree.
   - Never `npm install` in CI.
4. **Exact versions.**
   - No `^`, `~`, `*`, `latest`, or git, URL or file specifiers in `package.json`.
   - A CI check enforces this, because `save-exact` in `.npmrc` alone is not enough. Our settings also deny agents reading `.npmrc`.
5. **Public registry only.** Every `resolved` URL in the lockfile is `https://registry.npmjs.org/`. This can be checked with a small script or a lockfile linter, which itself needs a report if it is a package.
6. **Signatures.** `npm audit signatures` runs in CI and fails on any invalid registry signature or provenance attestation.
7. **Vulnerabilities.**
   - `npm audit --audit-level=high` runs on every PR and on a weekly schedule, including dev dependencies, because they run on the laptop and in CI.
   - A critical or high finding blocks merge. The only ways past are to upgrade, to use an npm `overrides` pin agreed by the Tech Lead, or a CEO risk acceptance under standard 9.
   - Moderate findings are logged, and fixed or accepted by Tech Lead and Security within 30 days.
8. **Install scripts.**
   - CI and agent installs run `npm ci --ignore-scripts`.
   - A short allowlist names the packages whose install scripts we have reviewed and allow, run as explicit steps.
   - A check lists every package in the tree that has `preinstall`, `install` or `postinstall` scripts (for example with `npm query ":attr(scripts, [postinstall])"`; DevOps to confirm the exact query) and fails on any that are not on the allowlist.
   - Playwright browsers are installed by an explicit, pinned step, not by a script.
9. **Dependabot.**
   - Covers the `npm` and `github-actions` ecosystems, with security updates on.
   - Version updates come weekly, with minor and patch grouped.
   - Uses a `cooldown` of at least 3 to 7 days on version updates. Malicious releases are usually caught within days, as in the 2025 compromises of popular npm packages. Security updates are not delayed.
   - Dependabot PRs get the same checks and a Reviewer approval. No auto-merge, to keep maker and checker separate.
10. **Licence scan blocks merge.**
    - Allowed list: MIT, BSD-2-Clause, BSD-3-Clause, Apache-2.0 and ISC.
    - Anything else fails until the CEO adds it to the list, as our licence rules require.
    - Do not use GitHub's dependency-review action for this: on private repos it needs paid GitHub Code Security. Use a CLI licence checker pinned as a devDependency, so the stack report covers it.
    - **Expect these to come up for the CEO on day one:**
      - `caniuse-lite` (CC-BY-4.0), a dependency of Next.js
      - `@img/sharp-*` and libvips binaries (Apache-2.0 with LGPL-3.0-or-later). Next.js installs `sharp` as an optional dependency for image handling.
      - `axe-core` (MPL-2.0), planned (#44)
      - possibly 0BSD, CC0-1.0 and BlueOak-1.0.0 from small utilities

      My advice: allow CC-BY-4.0, MPL-2.0 and 0BSD/CC0, all with credit. Allow LGPL-3.0 only for server-side use that is never distributed, or remove sharp by turning off Next.js image optimisation. GPL and AGPL stay blocked.
11. **Actions pinned by full commit SHA.** Each third-party Action is in the stack report, and Dependabot updates the SHAs.
12. **Install commands for agents in product repos.**
    - Add `ask` rules for `Bash(npm install:*)`, `Bash(npm i:*)`, `Bash(npx:*)`, `Bash(yarn:*)` and `Bash(pnpm:*)`. `npx` downloads and runs whatever is newest.
    - Allow `npm ci` and `npm run <script>`.
    - This is a `.claude/` change in the factory plugin, so it needs CEO approval.
13. **No tokens in the repo.** No `.npmrc` holding an auth token. The public registry needs none, as standard 7 requires.
14. **Re-review.** The stack report is re-checked at every stage gate, or every 90 days, whichever comes first.

### Why not one report per package

It cannot be done: hundreds of packages, which change weekly. It would also be weaker in practice, because a one-off read cannot catch a malicious patch release next month. The automated checks in conditions 3 to 10 can.

---

## Process notes for the improvement log

- **Account sync gets around both `enabledPlugins` and standard 8**, and 0023 already noted this. The lasting fix is the self-test plugin check described in section 1.
- **Standard 8 should name the stack-report method** (section 2), so later readers don't take it as "one report per package". This is a team process change, if the Chief of Staff agrees the wording allows it.

Sources:
- [Claude Code docs: plugin loading reference (synced plugins, enabledPlugins `<name>@synced`)](https://code.claude.com/docs/en/plugins/loading)
- [Claude Code docs: settings files and precedence (syncClaudeAiPlugins scope)](https://code.claude.com/docs/en/settings)
- [Claude Code docs: settings reference index](https://code.claude.com/docs/en/settings-reference)

Local files reviewed (read-only):
- `C:\Users\darry\.claude\plugins\synced\b84023ec-1c87-4d41-85c4-cf54ca3f1870_39f0e6a7-9af4-4a3e-b9ca-ab422d81ae24\` (file lists of all plugins, manifests, the skills named above, and searches across all skills)
- `C:\Users\darry\SaaSFactory\.claude\settings.json`
- `C:\Users\darry\SaaSFactory\departments\product-engineering\dependency-check.md`
- `C:\Users\darry\SaaSFactory\decisions\0023-design-skills-security-report.md`
