# 0008: Ratify v1

- **Date:** 2026-11-28
- **Status:** accepted
- **Decided by:** CEO

## Context

Eight role reviewers reviewed v0 and raised 62 findings, merged into 28 proposed changes in `reviews/2026-11-28-v0-team-review.md`. Auditor verdict: concerns, with four pilot blockers.

## Decision

All 28 changes approved as a package (option A). The constitution, charters, agents and templates become **v1**.

Two changes were adjusted during implementation, with reasons:

- **B7 (checker shell access):** Security loses shell access as proposed. Reviewer and Auditor keep it, because both must re-run tests and checks themselves rather than trust a maker's claim. They are still unable to merge (branch protection), every file they change shows in git, and their instructions forbid edits. Accepted as a medium risk by the Tech Lead and Security roles, per B5.
- **A3 (packaging SaaSFactory as a plugin)** and **B2 (pinning Superpowers)** are added to the factory readiness list for DevOps, not done now, because both need the product repo to exist and need testing.

## Plain-English summary for the CEO

The team's suggested fixes are all in. Two are scheduled as setup jobs before building starts, rather than done today.
