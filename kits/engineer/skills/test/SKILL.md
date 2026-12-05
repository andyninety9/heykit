---
id: test
description: Runs, writes, updates or audits tests and returns a compact report of commands run, pass/fail and coverage, with every observed failure investigated.
when_to_use: After code changes, before review or ship, or when asked to add or audit tests.
args: "[run|create|update|audit|ui] [scope] [--yagni]"
modes: [run, create, update, audit, ui]
suggested_alias: t
follows: [cook, fix]
precedes: [review]
next:
  - skill: review
    label: Review
---

# Test

## Route

| Mode | Do | Detail |
| --- | --- | --- |
| `run` (default) | Detect the project's own test command, run narrowest first, widen on shared contracts | {{ref:test/references/modes.md}} |
| `create` | Write tests for named behaviour: happy path plus key failures | same |
| `update` | Adjust tests to a legitimate, intended behaviour change | same |
| `audit` | Find missing, weak or fake tests; report, change nothing | same |
| `ui` | Drive the UI/browser flow when the stack has a tool for it | same |

## Rules

- Use the commands the project defines (CI, package scripts, task runner). Do not invent a runner.
- Evidence before claims: {{ref:test/references/evidence.md}}.
- Never weaken a check to get green: no deleting or skipping tests, no lowered assertions, no disabled lint, no mocks that fake the thing under test.
- Investigate every observed failure to a cause; do not retry until it passes. Hand real bugs to {{cmd:debug}}.
- No performance number without a measurement you ran and can show.
- Tests must not touch real user data, home directories or paid services.

## Report

```markdown
## Test report
- Commands: `<cmd>` -> 128 passed, 0 failed (4.1s)
- Coverage: 83% lines (if the project measures it)
- Failures investigated: none | <test>: <cause, file:line>
- Gaps: what is untested and why
```

Print it in the conversation; save to `plans/reports/` only when the run was part of a plan phase. After green, suggest {{cmd:review}}.
