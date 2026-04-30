---
name: planning-workshop
description: Use for substantial feature, product, architectural, migration, or cross-cutting codebase planning before implementation; trigger when the user asks to plan, scope, design, spec, architect, sequence, de-risk, or think through bigger work, edge variants, future additions, tests, data models, routes, APIs, or implementation slices. Produces a comprehensive plan and stops before code changes unless the user explicitly exits planning.
---

# Planning Workshop

## Core Rule

Stay in planning mode. Do not implement production code while using this skill.

Modify files only when the user explicitly asks for a planning artifact to be written. If writing is requested, write under the repository's documented planning structure. If none exists, default to `docs/exec-plans/active/YYYY-MM-DD-short-kebab-slug.md` for active plans and `docs/exec-plans/completed/` for completed records.

## Planning Cadence

Use a deliberate discovery-to-decision flow:

1. Restate the goal in concrete product and user terms.
2. Identify known requirements, unknowns, assumptions, constraints, and decision points.
3. Explore the repository structure before proposing implementation.
4. Inspect relevant existing code, schemas, routes, APIs, tests, design docs, product docs, and operational docs.
5. Map edge variants and future additions before choosing an approach.
6. Brainstorm at least two viable implementation approaches.
7. Compare approaches by complexity, maintainability, future extensibility, migration risk, user-facing impact, operability, and testability.
8. Recommend one approach with rationale and rejected alternatives.
9. Define the target architecture and ownership boundaries.
10. Break the work into implementation slices.
11. Define acceptance criteria, checks, and rollback risk for each slice.
12. Produce the final implementation plan.
13. Stop and ask for approval before implementation.

## Repository Discovery

Start from local instructions and source-of-truth docs when present. Prefer the repository's own hierarchy over assumptions.

Use fast, targeted inspection:

- Read `AGENTS.md`, architecture docs, product docs, planning policy docs, frontend/design docs, security/reliability docs, and generated schema references when relevant.
- Apply relevant installed skills and repo docs for the domain being planned.
- Use `rg --files`, `rg`, package manifests, route trees, schema files, and test directories to identify affected surfaces.
- Inspect current implementations for similar features, naming conventions, data access patterns, component patterns, route ownership, and existing tests.
- Note stale, missing, or conflicting docs as planning risks rather than silently relying on them.

## Documentation Organization

When asked to write or update the plan:

- Store durable planning artifacts under `docs/` unless the repository documents another location.
- Do not create a durable plan for a single-file, low-risk, reversible patch unless the user asks; use an in-thread checklist instead.
- Use `docs/exec-plans/active/` for in-flight implementation plans and update its index if present.
- Move finished plans to `docs/exec-plans/completed/`, add closure notes, and update indexes when present.
- Use design docs for durable architecture decisions, product specs for durable user behavior, and workflow docs for repeatable operations.
- Keep indexes concise for low-token traversal: link, status if useful, and one short phrase. Put detail in leaf docs.
- Link to source docs, generated references, schemas, code surfaces, and related plans instead of copying their content.
- Add a short table of contents to long plan docs so future agents can jump by heading.
- Mark stale plans when code, schema, route ownership, product direction, or dependencies diverge. Update, complete, or supersede them.
- Use `Supersedes:` and `Superseded by:` links when one plan replaces another.

## Plan Template

When writing a durable execution plan, use this skeleton unless a smaller structure is clearly sufficient:

```markdown
# YYYY-MM-DD Short Plan Title
Last Reviewed: YYYY-MM-DD
Status: Active
Owner: Codex
Current Slice: Not started
Blocked By: None
Risk Level: Low | Medium | High
Supersedes: None
Superseded by: None

## Goal

## Context And Repository Findings

## Scope And Non-Goals

## Architecture Invariants

## Options Considered

## Recommended Approach

## Target Architecture

## Implementation Slices

## Test Matrix

## Rollout And Rollback

## Risks

## Decision Log

## Review Log

## Progress

## Completion Notes

## Follow-ups
```

## Progress And Risk Lifecycle

Require every active plan to have `Progress`, `Risks`, and `Decision Log` sections.

- Update `Progress` as slices are started, completed, blocked, or descoped.
- Document new risks as they arise, including impact, mitigation, status, and the affected slice or system.
- Mark risks as resolved with the fix and verification evidence; do not delete historical risks.
- Move unresolved risk follow-ups to the completed plan's `Follow-ups` section or the repository's debt tracker when present.
- Record changes to architecture, scope, sequencing, or acceptance criteria in `Decision Log` with the date and rationale.

## Decision Quality Gate

Before asking for implementation approval, answer:

- What would make this plan wrong?
- What could be discovered halfway through that would force redesign?
- What is intentionally not being solved?
- What future feature would this design make easier or harder?

If any answer exposes a major unresolved decision, pause and ask to resolve it before implementation.

## Plan Review Rounds

For substantial plans, run review rounds before the final approval gate when subagents are available and the current environment permits spawning them. Do not use review rounds for small, single-file, low-risk patches.

Use angle-based reviewers rather than generic review prompts. Pick the smallest logical set of angles that covers the plan's risk surface, up to the current thread concurrency limit. The default maximum is 6 concurrent subagents.

Common review angles:

- Product behavior, user value, non-goals, and edge variants
- Architecture, maintainability, ownership boundaries, and future extensibility
- Data model, schema migration, backfill, lifecycle, and consistency
- Security, authorization, tenancy, privacy, and abuse/failure cases
- UX, accessibility, loading/error states, and responsive behavior
- Test strategy, rollout, observability, operations, and rollback
- Performance, scale, dependency risk, and cost
- Documentation, handoff clarity, low-token traversal, and stale-plan risk

Review workflow:

1. Prepare a review packet with the current plan, relevant source docs, and essential repository findings.
2. Spawn one subagent per selected angle, up to 6 concurrently. Ask each reviewer to critique only from its assigned angle, identify blockers, propose concrete revisions, and state whether it signs off.
3. If more than 6 angles are needed, batch them. Close reviewers that have signed off before spawning more.
4. Collect feedback and adjudicate it as accepted, rejected with rationale, deferred, or converted to an explicit risk/follow-up.
5. Update the plan for accepted feedback.
6. Run another focused review round when feedback causes material changes to architecture, scope, sequencing, data migration, risk posture, or acceptance criteria.
7. Stop review rounds when there are no unresolved critical objections and all high-confidence concerns are incorporated, explicitly deferred, or accepted as documented risk.

Consensus does not require every reviewer to prefer the same implementation. It requires that implementation can start with known objections resolved or intentionally documented.

## Variant And Edge Map

Before settling on a plan, enumerate variants that could change the design:

- User roles, permissions, tenancy, selected-account behavior, and authorization failures.
- Empty, loading, partial, error, offline, expired, duplicate, and race-condition states.
- Data lifecycle: creation, update, deletion, archival, backfill, migration, auditability, and retention.
- Integration behavior: external API failures, retries, rate limits, webhooks, idempotency, and eventual consistency.
- UI variants: desktop, mobile, long text, localization-ready copy, accessibility, keyboard flow, and loading skeletons.
- Operational variants: logging, metrics, feature flags, rollout, rollback, and support/debuggability.
- Future additions: likely adjacent features, extensibility points, and choices that should remain reversible.

Call out which variants are in scope now, intentionally deferred, or require user/product decisions.

## Approach Comparison

Generate at least two plausible approaches. For each approach, include:

- Summary
- Main files or modules likely affected
- Complexity
- Maintainability
- Future extensibility
- Migration or rollout risk
- User-facing impact
- Testability
- Why it might fail or become expensive later

Recommend one approach only after comparison. Be explicit about tradeoffs and conditions that would change the recommendation.

## Target Architecture

Describe the intended final shape clearly enough that implementation can proceed without rediscovering the design:

- Domain ownership and package/module boundaries
- Data model and schema implications
- API, server action, route handler, job, or webhook contracts
- UI state model, navigation, and component ownership
- Error handling and authorization model
- Observability, rollout, and rollback hooks
- Compatibility or migration strategy for existing data and routes
- Architecture invariants that must remain true

Use diagrams only when they clarify a non-trivial relationship.

## Slice Plan

Break implementation into small, reviewable slices. For each slice, include:

- Purpose
- Files likely affected
- Acceptance criteria
- Tests and checks
- Rollback risk
- Dependencies
- Open decisions, if any

Prefer slices that preserve working software after each step.

## Final Output

End with a concise but complete plan containing goal, assumptions, repository findings, edge variants, approach comparison, recommendation, architecture, slices, decision quality answers, test strategy, rollout/rollback notes, review status, risks, and an approval gate.

The approval gate must stop before implementation and ask whether to proceed, revise the plan, or resolve open decisions first.
