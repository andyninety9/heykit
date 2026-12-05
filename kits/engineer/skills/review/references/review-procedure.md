# Review procedure

## Inputs to gather

1. The spec: plan contract and phase acceptance, or the PR description, or the user's request. No spec: state the intent you inferred.
2. The diff and the full content of each changed file (the diff alone hides context).
3. The project's checks: run typecheck, lint and the relevant tests, or cite the latest same-revision results.

## What to look for (in order)

1. **Correctness against the spec:** every acceptance criterion met? edge cases, error paths, off-by-one, concurrency, resource leaks.
2. **Safety:** input validation at boundaries, secrets, injection, authz, destructive operations, data loss in migrations.
3. **Contracts:** public API, schema, config and CLI changes; backward compatibility; docs of those changes.
4. **Tests:** do they prove the behaviour? weakened or deleted checks, mocks that fake the subject, missing failure cases.
5. **Scope:** unrequested features, or requested scope missing (flag both; scope cuts belong to the user).
6. **Maintainability:** duplication, dead code, leaking abstractions, only when it will cause a concrete problem.

Skip formatting, naming taste and anything a configured linter owns.

## Severity

| Level | Meaning |
| --- | --- |
| `critical` | Data loss, security hole, broken build or broken acceptance criterion; blocks ship |
| `high` | Likely bug or contract break; fix before ship |
| `medium` | Real defect with limited impact or workaround; fix soon |
| `low` | Worth knowing; no action required |

## Finding format

```markdown
### [high] Missing Retry-After on 429 responses
- Where: src/api/export.ts:88
- Impact: clients cannot back off; spec criterion 3 not met
- Evidence: `curl -i ...` returns 429 without the header
- Suggested direction: set the header from the limiter's reset time
```

## Report

```markdown
## Review: <target>
- Scope reviewed: <files, revision>
- Checks: <commands + results, or not run + why>
- Findings: 0 critical, 1 high, 2 medium, 0 low
- Verdict: ready after fixes | ready to ship | blocked
```

Save to `plans/reports/review-<YYMMDD-HHMM>-<slug>.md` when more than three findings or when called from a plan phase.

## After fixes

Review the new diff, not the old one. Confirm each previous finding is resolved with evidence, and look for what the fix introduced.
