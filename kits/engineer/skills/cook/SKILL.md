---
id: cook
description: Implements an approved plan (or a small task) phase by phase, keeping plan status current and finishing with fresh passing checks and an evidence-backed report. Commits only when allowed.
when_to_use: After a plan is approved, or for a small well-defined task; also when a board task asks to be cooked.
args: "[task | plan-path | phase-path] [--fast] [--auto] [--interactive] [--tdd] [--no-test] [--yagni] [--advice]"
modes: [default, fast, auto, interactive]
suggested_alias: c
follows: [plan]
precedes: [test, review]
next:
  - skill: test
    label: Chạy test
  - skill: review
    label: Review
---

# Cook

Turn approved scope into working code, one phase at a time.

## Route

| Input | Do |
| --- | --- |
| Plan folder or `plan.md` | Run every phase not yet `done`, in order |
| One `phase-NN-*.md` | Run only that phase (a board task points here) |
| Free-text small task | Make a one-phase mini plan in the conversation, no plan folder |
| No plan and the task is large | Stop and suggest {{cmd:plan}} |
| `--fast` | Skip research and scouting beyond named files |
| `--auto` | Do not pause for approval between phases |
| `--interactive` | Pause after every major step |
| `--tdd` | Write failing tests first for each task |
| `--no-test` | Skip test runs and say plainly what is therefore unverified |
| `--advice` | Ask {{agent:counsel}} at checkpoints and after each failed verify |

Procedure per phase: {{ref:cook/references/phase-execution.md}}.
Briefing subagents: {{ref:cook/references/subagent-brief.md}}.
Post-cook simplification thresholds: {{ref:cook/references/simplify-gate.md}}.

## Rules

- Reuse the delivery contract; never ask again what it already answers ({{ref:brainstorm/references/delivery-contract.md}}).
- Mark task and phase status in the plan files as work moves (`doing` when started, `review` when ready for review, `done` only with passing evidence).
- No claim of "done", "fixed" or "passing" without a command run and its fresh output read ({{ref:test/references/evidence.md}}).
- Never weaken a check to get green: no deleted tests, lowered assertions, disabled lint, fake mocks.
- Deliver the full phase scope, add nothing else. `--yagni` goes to every subagent.
- Commit only if the user already authorised it; then use {{cmd:git}}.
- Finish with a short report: files changed (+/- lines), commands run with results, limits. Then offer {{cmd:test}} and {{cmd:review}}, and journal ({{cmd:journal}}) unless skipped.
