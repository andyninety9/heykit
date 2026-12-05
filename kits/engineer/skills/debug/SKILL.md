---
id: debug
description: Finds the confirmed root cause of a bug, failing test, CI failure, slow path or UI defect and returns a diagnosis with file:line, ruled-out hypotheses and a verify step. Changes no code.
when_to_use: When something is broken and the cause is unknown, before any fix is attempted.
args: "[symptom | issue | log path] [--trace|--ci|--perf|--ui]"
modes: [bug, trace, ci, perf, ui]
suggested_alias: d
precedes: [fix]
next:
  - skill: fix
    label: Sửa lỗi
---

# Debug

Diagnose only. The output is a proven cause handed to {{cmd:fix}}.

## Route

| Symptom | Branch |
| --- | --- |
| Wrong behaviour, exception, failing test | default: {{ref:debug/references/diagnosis.md}} |
| Error deep in a call chain | `--trace`: walk the stack backwards to where the bad value first appears |
| CI or deployment failure, log files | `--ci`: read logs from the first error, not the last; compare with the last green run |
| Slow or memory-heavy | `--perf`: measure first, then locate the hotspot; no guesses without numbers |
| Visual or interaction bug | `--ui`: reproduce in the running app; capture screenshot/console output |
| Source is a tracked issue | Read the issue first, then pick a branch above |

## Rules

- Reproduce first and record the exact failing command and output. No reproduction, no diagnosis; say what you tried.
- Scout before asking ({{cmd:scout}}); ask the user only for facts you cannot observe.
- Read-only: instrumentation must be temporary and removed; never edit product code here.
- Every claim cites file:line or command output. Mark the rest as hypothesis.
- Done only when the cause is confirmed by new evidence (a probe, a minimal repro, a failing assertion that flips with the suspected change in a scratch copy).
- Hand off to {{cmd:fix}} with the diagnosis; for a hard design fork or after repeated dead ends use {{agent:counsel}}.

## Output

```markdown
## Diagnosis
- Symptom / repro: `<command>` -> <output>
- Root cause: <statement> at src/x.ts:42
- Evidence: <what confirmed it>
- Ruled out: <hypothesis> because <evidence>
- Blast radius: other callers/features affected
- How to verify the fix: `<command>`
```
