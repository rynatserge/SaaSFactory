# Definition of Done (v1.3)

Applies to every feature from the MVP stage onward. A feature is done only when every box is true **with evidence in the story log**. The Tech Lead owns this list; the Reviewer and Auditor check it.

## Full route

- [ ] Meets every acceptance criterion in the CEO-approved spec
- [ ] Builder's unit and integration tests written before the code; all pass
- [ ] QA's acceptance and end-to-end tests pass against the change
- [ ] Test coverage at or above the threshold in the product's `CLAUDE.md` (set by the Tech Lead at plan approval, enforced by the checks)
- [ ] Lint, type checks, dependency scan, licence scan and secret scan pass in GitHub Actions
- [ ] Approved by the reviewer identity (an agent that did not write it)
- [ ] No secrets in the code; keys only in the named secret stores (constitution standard 7)
- [ ] Each organisation can only see its own data, proved by automated cross-customer tests
- [ ] Accessibility: automated scan passes, **and** QA's manual checks recorded (keyboard only, screen reader smoke test, 200% zoom, visible focus)
- [ ] Screens match the approved design and wording (or a logged, agreed design change), checked by the Product Designer on the preview link at 320px and desktop widths, with screenshots in the story log
- [ ] Screens use only design-system tokens and components; any new component was added to the design system first
- [ ] Works on latest Chrome, Safari and Firefox, plus one mobile screen size
- [ ] Pages meet the Core Web Vitals "good" thresholds on the preview link
- [ ] Analytics events in place for every user action in the spec
- [ ] Errors are logged and visible in monitoring
- [ ] Docs updated; any decisions sent to the Chief of Staff for the log
- [ ] Live on a preview link the CEO can click through

## Quick lane (`Q-NNN`)

- [ ] The story's acceptance criteria are met
- [ ] Bug fixes include a test that failed before the fix
- [ ] All automated checks pass
- [ ] Approved by the reviewer identity
- [ ] No secrets; data separation tests pass if any data is touched
- [ ] If a screen changed: Product Designer confirms it uses the design system and approved wording

## Checks that enforce this

Built and proven before any story starts: see `factory-readiness.md`.

| Check | Runs when | Blocks |
| --- | --- | --- |
| Lint, type checks, unit tests | Before every commit and in GitHub Actions | Commit and merge |
| End-to-end and cross-customer tests | GitHub Actions on every pull request | Merge |
| Dependency and secret scans | GitHub Actions on every pull request | Merge |
| Accessibility scan | GitHub Actions on every pull request | Merge |
| Reviewer identity approval | Pull request (needs GitHub Pro, decision 0009) | Merge |
| CEO go-live sign-off recorded | Before production deploy | Deploy |
