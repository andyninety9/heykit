---
id: plan
description: Turns a request or accepted contract into a written multi-phase plan with acceptance criteria, verify commands and rollback notes, validated and ready to approve. Never implements.
when_to_use: When work spans several steps, modules, a schema or a public contract.
args: "[task] [--fast|--hard|--parallel] [--tdd] [--yagni] | validate | red-team | archive"
modes: [fast, hard, parallel]
suggested_alias: p
follows: [brainstorm]
precedes: [cook]
next:
  - skill: cook
    label: Duyệt và cook
---

# Plan

Output: `plans/<YYMMDD-HHMM>-<slug>/plan.md` plus `phase-NN-<name>.md`. A plan skill never writes product code.

## Route

| Input | Do |
| --- | --- |
| Task text, no contract yet | Pull the four fields from {{ref:brainstorm/references/delivery-contract.md}}; ask only what the repo cannot answer |
| `--fast` | Skip research; scout only the files the task names |
| default | Scout ({{cmd:scout}}), then write the plan |
| `--hard` | Scout deeply, then red-team the draft: {{ref:plan/references/validate-and-red-team.md}} |
| `--parallel` | Every phase gets an exclusive file-ownership list: {{ref:plan/references/plan-layout.md}} |
| `--tdd` | Each phase starts with the failing tests it must turn green |
| `validate` / `red-team` | Run only that step on an existing plan |
| `archive` | Mark the plan archived, touch nothing else: see the end of {{ref:plan/references/validate-and-red-team.md}} |

## Steps

1. Create the folder `plans/<YYMMDD-HHMM>-<slug>/` (Asia/Saigon time, lowercase kebab slug).
2. Write `plan.md` (at most 80 lines: contract, phase table, key decisions, rollback summary) and one `phase-NN-<name>.md` per phase. Phase numbers are plain integers, no letter suffixes. Exact layout and task metadata: {{ref:plan/references/plan-layout.md}}.
3. Validate (rules in the second reference). Fix what it finds.
4. Stop. Print the absolute plan path and offer: cook / validate / edit / stop. On approval set `status: approved` in the `plan.md` frontmatter and suggest {{cmd:cook}} with the plan path.

## Rules

- Evidence first: name real files and commands you checked. No invented paths.
- Deliver the whole requested scope across phases; `--yagni` is the only thing allowed to cut it, and it must be passed to every subagent.
- Task checklists use the metadata comment format so the board can read them.
- Journal the plan when done ({{cmd:journal}}) unless `--skip-journal`.
