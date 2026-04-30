---
name: finalize-work
description: Use when implementation work is believed complete and Codex needs to verify the full diff, reconcile the approved plan, update docs, close risks and follow-ups, prepare a concise handoff, or get work ready for commit, push, pull request, or user review. Trigger for final checks, final review, wrap up, finalize, prepare handoff, pre-commit review, pre-PR review, or completion of an execution plan.
---

# Finalize Work

## Core Rule

Finalize only. Do not add new product scope or start new implementation slices while using this skill.

Use this skill after planned implementation is believed complete or when the user asks for final review, wrap-up, handoff, pre-commit checks, or PR readiness. The goal is to prove what changed, keep docs true, surface remaining risk, and prepare the work for the next explicit action.

Commit, push, and open pull requests only when the user explicitly asks. If committing or pushing is requested, prefer the repository's dedicated commit/push workflow when available.

## Start Of Finalization

1. Read `AGENTS.md`, the approved plan, the repository planning policy, and related design/product/workflow docs when present.
2. Review `git status --short` and identify modified, added, deleted, untracked, and unrelated dirty files.
3. Do not overwrite, revert, stage, or clean up changes you did not make unless the user explicitly asks.
4. Confirm which plan or workstream is being finalized.
5. Confirm whether the user asked only for final review/handoff or also asked for commit, push, or PR preparation.

If the workstream is ambiguous, stop and ask which plan or diff to finalize.

## Finalization Loop

Work through these steps in order:

1. Scope the diff.
2. Review implementation against the approved plan.
3. Verify docs and plan truthfulness.
4. Run or confirm final checks.
5. Triage failures.
6. Perform final peer review when warranted.
7. Confirm residual risk status.
8. Prepare a human verification brief.
9. Update completion notes, risks, follow-ups, and indexes.
10. Prepare final handoff.
11. Stop before commit/push/PR unless explicitly instructed.

## Diff Scope Review

Inspect the diff before running final checks:

- Identify all changed files and group them by purpose.
- Separate intended changes from unrelated dirty work.
- Look for debug logs, temporary code, commented-out experiments, broad formatting churn, secrets, local paths, generated noise, and accidental config changes.
- Confirm tests and docs changed when behavior changed.
- Confirm generated files changed only when the source of truth and command are known.

If unexplained changes exist, resolve them if they are yours and clearly accidental. If they may belong to the user or another process, leave them alone and document the uncertainty.

## Plan Reconciliation

Compare the implementation to the approved plan:

- Every slice is complete, descoped, blocked, or explicitly deferred.
- Acceptance criteria are met or updated to match the shipped behavior.
- Out-of-plan changes are documented in `Decision Log`.
- Risks are resolved, deferred, or accepted with rationale and evidence.
- `Progress`, `Review Log`, `Test Matrix`, `Completion Notes`, and `Follow-ups` are current.
- Status header fields such as `Last Reviewed`, `Status`, `Current Slice`, `Blocked By`, and `Risk Level` are current.
- Related design docs, product specs, workflows, generated references, and indexes are updated when durable behavior changed.

Do not mark a plan complete if the implementation and docs disagree.

## Verification

Run the final verification set from the plan when feasible. If the plan lacks one, choose the smallest credible set based on the diff:

- Unit tests
- Integration tests
- End-to-end tests
- Typecheck
- Lint
- Docs lint
- Build
- Migration or generated-reference checks
- Permission and tenant boundary checks
- Manual UI/API verification

Record exactly what ran and the result. If a check cannot run, say why and describe the residual risk.

## Browser And UI Verification

For web app or UI changes, perform browser-based verification when feasible. Use Browser Use if installed, otherwise use Playwright, the available browser automation tool, or a manual browser workflow.

Verify that the feature can be reached from the app route/navigation, the primary workflow works, relevant states were checked, responsive behavior was checked when relevant, and visual output follows local design rules.

Record the route, account/test data used, observed result, screenshots or artifacts when useful, and any browser verification that could not be run.

Do not mark UI work ready for human verification without either browser verification or a clear explanation of why it could not be performed.

## Failure Triage

When a final check fails:

1. Rerun once when flakiness or environment failure is plausible.
2. Isolate the failing path.
3. Classify the failure as introduced by this work, pre-existing, environmental, or ambiguous.
4. Fix introduced failures when the fix is clear and does not add new scope.
5. Document pre-existing or environmental failures with evidence.
6. Stop when the failure is ambiguous, high-risk, or requires new scope.

Do not present the work as ready while unresolved introduced failures remain.

## Residual Risk Policy

At finalization, every meaningful risk must be one of:

- Resolved with verification evidence
- Accepted with rationale
- Deferred with owner or follow-up
- Reported as an unresolved blocker

If any unresolved blocker remains, say so plainly and do not mark the work ready for commit/PR.

Distinguish readiness states:

- `Ready for human verification`: the user can reasonably test the work now.
- `Ready for commit/PR`: checks, docs, plan status, and residual risk are clean enough to package the work.

It is acceptable to be ready for human verification while not yet ready for commit/PR, but the reason must be explicit.

## Final Peer Review

Use subagent review when available and warranted by diff size, risk, or user expectation. Keep it proportional:

- Small low-risk diff: primary-agent final review is enough.
- Normal multi-file diff: one reviewer for correctness/regression risk.
- High-risk diff involving auth, tenancy, schema/data migration, payment, security, frontend state, or cross-cutting architecture: two to four focused reviewers.

Use this compact reviewer prompt:

```text
Review this final diff from the angle of [angle]. Do not implement. Focus on blockers, accidental scope, missing tests, plan/doc drift, and handoff risks. Return: blockers, non-blocking concerns, suggested changes, and sign-off status.
```

Adjudicate feedback. Fix clear blockers within scope, document deferred concerns, and update `Review Log`, `Risks`, or `Follow-ups` when review changes the final state.

## Completion And Plan Movement

When the plan is fully complete:

- Add `Completion Notes` summarizing shipped behavior, checks run, unresolved follow-ups, and known risks.
- Mark all completed risks with verification evidence.
- Move unresolved follow-ups to `Follow-ups` or the repository's debt tracker when present.
- Move the plan to completed only when repository policy allows and all planned work is complete or explicitly descoped.
- Update active/completed indexes when moving a plan.
- Run docs lint when docs changed and the repository provides such a command.

If the work is partially complete, keep the plan active and update `Current Slice`, `Blocked By`, `Risk Level`, `Progress`, and `Follow-ups`.

## Handoff Output

End with a concise final handoff:

```markdown
## Finalization Status
- Plan:
- Scope:
- Completed:
- Files changed:
- Checks run:
- Result:
- Risks:
- Residual risks:
- Follow-ups:
- Docs updated:
- Review:
- App location:
- How to verify:
- Screenshots/artifacts:
- Ready for human verification:
- Ready for commit/PR:
```

Include check failures and skipped checks honestly. For human verification, include where to find the feature, what to click or do, expected results, test data or account context, known limitations, and what Codex already checked.

## Stop Conditions

Stop and ask for input when:

- The target plan or diff is ambiguous.
- Unrelated dirty files cannot be safely separated.
- The implementation and plan disagree in a material way.
- Final checks fail and the fix is ambiguous or new scope.
- A destructive cleanup, migration, data change, secret, credential, or production action is needed.
- Moving the plan to completed would hide unfinished work.
- The user has not explicitly requested commit, push, or PR actions.
