---
id: fix
description: Fixes a bug at its proven root cause, adds a regression test where it makes sense, and shows the original failing command now passing. Stops and asks after three failed attempts.
when_to_use: When a bug, failing check or issue needs a code fix; after a diagnosis from the debug skill.
args: "[bug | issue | diagnosis] [--quick] [--review] [--yagni]"
modes: [default, quick, review]
suggested_alias: f
follows: [debug]
precedes: [test, review]
next:
  - skill: test
    label: Chạy test
  - skill: review
    label: Review
---

# Fix

## Route

| Situation | Do |
| --- | --- |
| Cause unknown | Run {{cmd:debug}} first; do not guess a fix |
| Local, obvious cause (one file, clear line) | `--quick`: skip broad scouting, still reproduce and verify |
| Default | Full loop in {{ref:fix/references/iron-law.md}} |
| `--review` | Stop for approval after the root cause, after the patch, after the verify |
| Security flaw | Threat-model it before editing ({{cmd:security}}); do not reopen recorded decisions ({{ref:review/references/decision-guard.md}}) |

## Rules

- Iron law: prove the root cause (file:line) before changing code; record the failing command as before-evidence.
- Fix the cause, not the symptom: no try/catch that swallows, no special-casing the failing input.
- Never weaken a check: no deleting or skipping tests, lowered assertions, disabled lint.
- Smallest diff that removes the cause. No drive-by refactors; deliver the full scope of the bug, nothing more.
- Add a regression test that fails before and passes after, unless it would be meaningless; say why when skipped.
- Done only when the original failing command is now green, plus the narrowest relevant wider check ({{ref:test/references/evidence.md}}).
- Three failed attempts: stop, summarise what each attempt taught, question the architecture, and ask the user ({{agent:counsel}} under `--advice`).

## Output

```markdown
## Fix report
- Before: `<command>` -> <failing output>
- Root cause: <statement> at src/x.ts:42
- Change: <files, +/- lines>
- After: `<same command>` -> <passing output>
- Regression test: <path> | not added because <reason>
- Wider checks: <commands and results>
```

Then suggest {{cmd:review}} for multi-file fixes and journal the outcome ({{cmd:journal}}). If the work came from an issue, say which issue is ready to close; closing is the user's call.
