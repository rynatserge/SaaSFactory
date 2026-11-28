# Definition of Done (v0)

Applies to every feature from the MVP stage onward. A feature is done only when every box is true. The Tech Lead owns this list; the Reviewer and Auditor check it.

- [ ] Meets every acceptance criterion in the CEO-approved spec
- [ ] Tests written before the code; all tests pass
- [ ] Lint, type checks and security scans pass in GitHub Actions
- [ ] Reviewed and approved by an agent that did not write it
- [ ] No secrets in the code; all keys in the hosting secret store
- [ ] Each customer can only ever see their own data (tested)
- [ ] Meets WCAG 2.2 AA and works on mobile
- [ ] Analytics events in place for every customer action in the spec
- [ ] Errors are logged and visible in monitoring
- [ ] Docs and `decisions/log.md` updated
- [ ] Live on a preview link the CEO can click through

## Checks that enforce this (to be built)

| Check | Runs when | Blocks |
| --- | --- | --- |
| Lint, type checks, unit tests | Before every commit and in GitHub Actions | Commit and merge |
| End-to-end tests | GitHub Actions on every pull request | Merge |
| Dependency and secret scans | GitHub Actions on every pull request | Merge |
| Accessibility scan | GitHub Actions on every pull request | Merge |
| Independent review approval | Pull request | Merge |
| CEO go-live sign-off | Before production deploy | Deploy |
