# 0018: Superpowers source change, Security report

- **Date:** 2026-11-28
- **Decided by:** CEO (option A, lead session)
- **Decision:** Team settings load Superpowers only from `superpowers@anthropic-plugin-directory`; the failing `superpowers@claude-plugins-official` entry removed.
- **Security verdict:** approve with conditions (report below, filed word for word by the Chief of Staff).

---

**Security report: Superpowers source change (standard 8 check for decision 0018)**

**Verdict: approve with conditions.** I found no critical or high findings.

**What I checked and how**
- I read decision 0007, which reviewed v7.0.2 at commit 22f0b46.
- Installed copy: `C:\Users\darry\.claude\plugins\installed_plugins.json` shows `superpowers@anthropic-plugin-directory`, version `7.0.2-22f0b463e7a5`, gitCommitSha `22f0b463e7a5e579904dd6211a520321035526f7`, repository key `github.com/obra/superpowers#`. `plugin-directory-bindings.json` binds the name to that same repo.
- Plugin manifest (`...\cache\anthropic-plugin-directory\superpowers\7.0.2-22f0b463e7a5\.claude-plugin\plugin.json`): author Jesse Vincent, repo github.com/obra/superpowers, MIT licence.
- The old source (`marketplaces\claude-plugins-official\.claude-plugin\marketplace.json`) pins the exact same SHA, `22f0b463...26f7`. **Same upstream, same commit, byte-for-byte the code 0007 reviewed.**
- The directory listing (`plugin-directory-cache-v2.json`) shows `reviewed_commit` equal to that SHA, with `checks.review.state: done`, done by a partner.
- Hook re-read: `hooks/hooks.json`, `session-start` and `run-hook.cmd`. There is still one SessionStart hook. It reads the local SKILL.md file and prints it, with no network calls. This matches 0007.
- `.claude\settings.json` enables only the new source and keeps `SUPERPOWERS_DISABLE_TELEMETRY=1`.
- Source trust: Anthropic's docs say "Anthropic's directory" is the claude.ai catalog, run by Anthropic and separate from the marketplaces, and that it reaches Claude Code through account sync. So the catalog is first-party. The plugin code is still third-party (obra), which was equally true under the old source.

**Findings**
1. **Medium: not pinned.** `enabledPlugins` names the plugin but not a version. If the directory raises its reviewed commit, an update could install code nobody here has reviewed. Fix: add a tooling check, for example in the session-start self-test, that fails if `gitCommitSha` in installed_plugins.json is not `22f0b463e7a5e579904dd6211a520321035526f7`. Re-review whenever the SHA changes. This finding is the same as the open improvement-log item. The check is a team-owned fix, so it needs no risk acceptance.
2. **Low: install isn't reproducible.** The install record lives in the CEO's home folder, so other machines and cloud agents won't get the same copy. Fix: DevOps records the pinned SHA in the factory plugin packaging (factory-readiness).
3. **Low: look-alike names.** The directory also lists a "fork of obra/superpowers". Fix: install only the entry bound to `github.com/obra/superpowers`, as is the case now.
4. **Low: missing record.** Decision 0018 only has a log line and no file in `decisions/`. Standard 8 needs this report filed in `decisions/`. Fix: file this report as the 0018 security record.

**Process note for the improvement log:** standard 8 ties approval to a source name. Approving the upstream repo plus commit SHA would have made this re-check unnecessary.

Sources:
- [Anthropic's marketplaces (Claude Code docs)](https://code.claude.com/docs/en/plugins/anthropic-marketplaces)
- [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official)
