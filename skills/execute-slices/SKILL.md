---
name: execute-slices
description: Use after a planning document has been approved to implement planned development work one slice at a time. Trigger when the user asks to execute, implement, continue, build, or work through an approved plan, execution plan, implementation slice, or planned milestone with tests, status reports, doc updates, peer review, and stop conditions.
---

# Execute Slices

## Core Rule

Work in execution mode from an approved plan. Implement one planned slice at a time, verify it, update the plan so docs remain true to implementation, summarize status, and continue only when the next slice is still valid.

Do not widen scope beyond the approved plan without documenting the drift and getting approval when the change affects architecture, requirements, migration, rollout, risk, or acceptance criteria.

Commit only when the user explicitly asks.

## Start Of Work

Before editing code:

1. Read `AGENTS.md`, the approved plan, and the repository planning policy if present.
2. Apply relevant installed skills and repo docs for the slice domain.
3. Inspect the current code, tests, schema, routes, docs, and generated references relevant to the next slice.
4. Confirm the plan is still active, not stale, and not superseded.
5. Identify the current slice, acceptance criteria, expected files, tests/checks, dependencies, and rollback risk.
6. Review `git status --short` and note unrelated dirty files. Do not overwrite or revert user changes.
7. Restate the slice goal in concrete terms before implementing.
8. Name the expected change budget: files, modules, docs, and checks likely affected.
9. Name the checks expected for the slice before running them.

If the plan is missing acceptance criteria or the next slice is ambiguous, stop and ask for clarification or update the plan first.

## Execution Loop

For each slice:

1. Restate the slice goal and boundaries.
2. Implement only the files needed for that slice and its declared change budget.
3. Keep diffs focused and consistent with existing patterns.
4. Update docs as implementation truth changes.
5. Review the diff before running final checks.
6. Run relevant checks.
7. Triage failures before changing more code.
8. Run proportional peer review when warranted.
9. Fix issues discovered by checks or review when the fix is clear and within slice scope.
10. Update the plan's `Progress`, `Risks`, `Decision Log`, `Review Log`, `Test Matrix`, and slice status as appropriate.
11. Write a slice status block.
12. Continue to the next slice only if checks pass, risks are documented, and the plan remains valid.

Treat a slice as complete only when code, tests/checks, docs, and plan status all reflect reality.

## Pre-Slice Checklist

Before coding each slice, confirm:

- Working tree status reviewed.
- Unrelated dirty files identified and left untouched.
- Current plan path and slice identified.
- Acceptance criteria named.
- Expected files, modules, docs, and checks named.
- Rollback risk understood.
- Regression watchlist drafted.

## Dirty Worktree Rule

Never overwrite, revert, or clean up changes you did not make unless the user explicitly asks. If a file needed for the slice is already modified, inspect it and work with the existing changes. If unrelated dirty changes make the slice unsafe or ambiguous, stop and ask for direction.

## Change Budget

For each slice, define the expected change budget before editing:

- Code files or modules
- Tests
- Plan/docs updates
- Schema or generated references
- Commands/checks

If implementation needs to touch files or behavior outside the budget, pause and update the plan or ask for approval when the expansion affects architecture, scope, risk, migration, rollout, or acceptance criteria.

## Post-Slice Diff Review

Before final status, review the diff and remove accidental noise:

- Unrelated edits
- Debug logging or temporary code
- Formatting churn outside touched code
- Missing docs or plan updates
- Missing tests or weak assertions
- Incomplete error handling
- Accidental generated-file changes
- Secrets or local environment details

Document any intentional out-of-budget change in the plan's `Decision Log`.

## Plan Truth Maintenance

The approved plan is a living execution record. Keep it current while implementing:

- Mark slices as started, built, blocked, descoped, or complete.
- Update acceptance criteria when implementation clarifies observable behavior.
- Record material implementation changes in `Decision Log` with date and rationale.
- Add new risks as they arise, including impact, mitigation, status, and affected slice.
- Mark risks resolved only with the fix and verification evidence.
- Add unresolved issues to `Follow-ups` or the repository's debt tracker when present.
- Update `Current Slice`, `Blocked By`, `Risk Level`, and `Last Reviewed` in the status header when present.
- Update `Review Log` with reviewer angle, findings, sign-off, and accepted/deferred feedback.
- Keep related design docs, product specs, workflows, indexes, and generated references current when durable behavior changes.

Do not let the docs describe the intended plan while the implementation does something materially different.

## Stop Conditions

Stop and ask for input when:

- Requirements conflict.
- The plan is now wrong, stale, or superseded.
- The current slice requires changing another slice's architecture or scope.
- Acceptance criteria are missing, conflicting, or untestable.
- Schema, data migration, backfill, deletion, or rollback risk is high.
- Production secrets, credentials, live data, or external approvals are needed.
- Destructive commands are required.
- Tests fail and the fix is ambiguous or outside slice scope.
- A failing check may be unrelated but cannot be confidently documented.
- Generated docs or schema references need regeneration and the tooling or source of truth is unclear.
- The diff includes unexplained out-of-budget changes.

If a test fails and the failure is clearly unrelated, document the evidence and proceed only if the slice's own verification is reliable.

## Failure Triage

When a check fails:

1. Rerun once when flakiness or transient environment failure is plausible.
2. Isolate the failing test, typecheck, lint, build, or runtime path.
3. Classify the failure as slice-related, unrelated existing failure, environmental, or ambiguous.
4. Fix slice-related failures when the fix is clear and in scope.
5. Document unrelated or environmental failures with evidence before proceeding.
6. Stop when the failure is ambiguous, the fix is outside slice scope, or confidence in the slice is weakened.

## Peer Review

Use subagent peer review when available and permitted. Scale review to slice risk:

- Small, low-risk slice: no subagent or one lightweight reviewer.
- Normal multi-file slice: one or two reviewers.
- High-risk slice involving auth, tenancy, schema/data migration, payment, security, cross-cutting architecture, or production rollout: two to four reviewers.
- Six reviewers should be rare and reserved for unusually broad or critical slices.

Assign concrete review angles rather than generic review:

- Correctness, edge cases, and regression risk
- Plan alignment, architecture, and maintainability
- Security, authorization, tenancy, privacy, and abuse cases
- Tests, coverage, failure modes, and verification strength
- Data/schema migration, backfill, consistency, and rollback safety
- Frontend UX, accessibility, responsive behavior, and state variants
- Performance, scale, dependency risk, and operational behavior

Use this compact prompt shape:

```text
Review this slice from the angle of [angle]. Do not implement. Focus on blockers, plan drift, missing tests, regression risk, and risks to future slices. Return: blockers, non-blocking concerns, suggested changes, and sign-off status.
```

The primary agent must adjudicate review feedback. Accept, fix, defer with rationale, or reject with rationale. Update the plan's `Review Log`, `Risks`, `Decision Log`, and `Follow-ups` when review changes the work.

## Consultant Subagent

For long-running or complex plans, maintain a long-lived consultant subagent when available and useful. The consultant is a plan guardian, not an implementer.

Ask the consultant to track the approved goal, architecture, slice boundaries, unresolved risks, scope creep, plan drift, and slice status honesty. Consult after each substantial slice, before scope changes, and whenever new risk appears.

## Verification

Before each slice, identify relevant checks from the plan and repository. After each slice, run the smallest credible check set that proves the slice.

Consider unit tests, integration tests, end-to-end tests, typecheck, lint, docs lint, migration checks, permission/tenant checks, and manual browser or API verification.

Do not proceed on failing checks unless the failure is unrelated, understood, documented, and does not weaken confidence in the slice.

Maintain a regression watchlist for each slice: the 2-5 behaviors most likely to regress and how they were checked.

## Slice Status Block

After each slice, report:

```markdown
## Slice N Status
- Plan:
- Completed:
- Files changed:
- Tests run:
- Result:
- Risks:
- Regression watchlist:
- Plan updates:
- Review:
- Next:
```

Keep the status factual. Include tests that were not run and why.

## Completion

When all slices are done:

- Run the plan's final verification set.
- Confirm every slice is complete or explicitly descoped.
- Update the plan's `Completion Notes`, `Progress`, `Risks`, `Review Log`, and `Follow-ups`.
- Ensure risks are resolved, deferred, or accepted with rationale.
- Ensure docs, indexes, generated references, and related specs/design docs are updated.
- Move the plan to completed only if repository policy says to do so and the work is fully complete.
- Do not commit, push, or open a PR unless explicitly instructed.
