# Plan layout

## Folder

`plans/<YYMMDD-HHMM>-<slug>/` with `plan.md`, `phase-01-<name>.md`, `phase-02-<name>.md`, ... Reports go to `plans/reports/`, journals to `plans/journals/`.

## plan.md (at most 80 lines)

```markdown
---
title: M0.4 Install, snapshot, rollback
outcome: One sentence, user-visible result.
status: draft            # draft | approved | in-progress | done | archived
created: 2026-12-04
priority: P1
---

## Delivery contract
Outcome / Constraints / Non-goals / Acceptance criteria (copy from brainstorm).

## Phases
| # | Phase | Goal | Status |
| --- | --- | --- | --- |
| 1 | [State](phase-01-state.md) | state.json written atomically | pending |

## Key decisions
- decision: why (link an ADR if long-lived)

## Rollback
How to undo the whole plan.
```

The frontmatter is YAML and must parse, or the plan drops out of the board. Put a value in single quotes when it starts with a quote, `[`, `{`, `*`, `&` or `!`, or contains `: ` or ` #`; double any single quote inside it: `outcome: '"a b" selects both; it''s done.'`

The phase `Status` column and the frontmatter `status` are kept in sync by {{cmd:cook}}.

## phase-NN-<name>.md

```markdown
# Phase 01: State

## Context
Why this phase exists, links to the contract and earlier phases.

## File ownership
- packages/core/src/state/*.ts (create)
Only these files may change in this phase. Mandatory with `--parallel`; list parallel phases it must not overlap.

## Tasks
- [ ] Write state.json atomically <!-- task: {id: M0.4.1, status: todo, priority: P1, assignee: agent, estimate: 3} -->
- [ ] Recover from a half-written file <!-- task: {id: M0.4.2, priority: P2, estimate: 2} -->

## Acceptance
1. Observable, checkable statements.

## Verify
- `bun test packages/core/test/state` (narrowest command first, then wider ones)

## Rollback
How to revert only this phase.
```

## Task metadata

One task per checklist line. Metadata is a YAML flow map in an HTML comment on the same line (or the line right after):

`<!-- task: {id: M0.4.1, status: doing, priority: P1, assignee: agent, estimate: 3} -->`

| Key | Values |
| --- | --- |
| `id` | stable id, unique in the plan (`M<milestone>.<n>`), never reused |
| `status` | `backlog`, `todo`, `doing`, `review`, `done` |
| `priority` | `P0` to `P3` |
| `assignee` | `me` or `agent` |
| `estimate` | hours, number |

Rules: a checked box means `done` and an unchecked one without `status` means `todo`; keep the box and `status: done` in agreement. Edit only the line you change; do not reformat neighbours. Keep tasks small enough to finish in one sitting.

## Phase quality

Every phase has at least one task per acceptance criterion and a verify command that can fail. A phase that cannot be verified is not a phase; merge it or split the verification out.
