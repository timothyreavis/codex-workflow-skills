# Codex Workflow Skills

Reusable Codex skills for a plan-first, slice-by-slice development workflow.

## Skills

- `planning-workshop`: deep planning, architecture, risks, test strategy, review rounds, and approval gate before implementation.
- `execute-slices`: implements an approved plan one slice at a time with checks, status reports, plan updates, and stop conditions.
- `finalize-work`: verifies the final diff, reconciles the plan, updates docs, reports residual risks, and prepares a handoff.

## Install

Clone this repository, then run:

```bash
./scripts/install.sh
```

By default, skills are copied to:

```bash
${CODEX_HOME:-$HOME/.codex}/skills
```

To install somewhere else:

```bash
./scripts/install.sh /path/to/skills
```

## Suggested Use

Planning:

```text
Use $planning-workshop to plan this feature. Do not implement yet.
```

Execution:

```text
Use $execute-slices with the approved plan at docs/exec-plans/active/example.md.
```

Finalization:

```text
Use $finalize-work to verify the finished work and prepare the handoff.
```

## Recommended Repository Layout

These skills work best when a repository has a lightweight docs structure:

```text
AGENTS.md
docs/
  PLANS.md
  exec-plans/
    active/
    completed/
  design-docs/
  product-specs/
  workflows/
```

The skills do not require that exact layout. They first follow the target repository's own instructions and fall back to `docs/exec-plans/active` and `docs/exec-plans/completed` when no local planning policy exists.

## Public-Safety Notes

This repository is intentionally generic:

- No private project names
- No client data
- No credentials
- No machine-local paths
- No repository-specific architecture details

Before publishing your own fork, run:

```bash
rg -n "secret|token|client|customer|/home/|TODO_PRIVATE|PASSWORD|API_KEY" .
```

## License

MIT
