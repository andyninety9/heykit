---
id: review
description: Reviews pending changes, a PR, a commit or the codebase in a clean context and returns evidence-backed findings by severity. Read-only unless told to fix.
when_to_use: After cook or fix and before ship; when asked to review a PR, a commit or the current diff.
args: "[--pending | #PR | <commit> | codebase] [--fix] [--yagni]"
modes: [pending, pr, commit, codebase]
suggested_alias: rv
follows: [cook, fix, test]
precedes: [ship]
next:
  - skill: ship
    label: Ship
  - skill: security
    label: Kiểm tra bảo mật
---

# Review

## Route

| Target | Diff source |
| --- | --- |
| `--pending` (default) | `git diff` plus staged changes; git-less project: files changed since the plan started |
| `#<n>` | The pull request diff (`gh pr diff <n>`) and its description |
| `<commit>` | `git show <commit>` |
| `codebase` | A named area, read in full; ask for the area if none is given |

Procedure, severity scale and report format: {{ref:review/references/review-procedure.md}}.
Reversing earlier decisions: {{ref:review/references/decision-guard.md}}.

## Rules

- Multi-file diffs go to {{agent:reviewer}} in a clean context: it receives only the spec (plan or contract), the diff and the changed files, never this conversation ({{ref:cook/references/subagent-brief.md}}).
- Findings need file:line, severity, impact and evidence (a failing command, a traced path, a spec line). Drop style nits and taste.
- Never overturn a verified or user-made decision on abstract concern; follow the decision guard.
- Review-only by default: do not edit, post comments, approve or merge.
- With `--fix` (or explicit permission): fix accepted findings, rerun checks ({{cmd:test}}), then review the new diff again. Stop after two rounds and report what remains.
- Do not claim "no issues" without having read the full diff and run the project checks, or saying what you could not run.

## Output

A findings list, highest severity first, ending with a verdict: ready to ship, ready after fixes, or blocked. Suggest {{cmd:security}} for risky changes and {{cmd:ship}} when clean.
