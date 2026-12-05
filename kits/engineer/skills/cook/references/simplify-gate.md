# Simplify gate

After implementation, measure the diff (`git diff --stat` against the starting revision; for a git-less project, compare against what you recorded before starting).

Default thresholds (the project may override them in its heykit config):

| Metric | Threshold |
| --- | --- |
| Total changed lines | more than 400 |
| Changed files | more than 8 |
| Changed lines in one file | more than 200 |

If any threshold is exceeded, run {{agent:implementer}} in simplify mode on exactly the files that crossed it (all files if the total or file-count threshold tripped). Brief it with {{ref:cook/references/subagent-brief.md}} and add:

- Behaviour must not change. No new features, no renamed public API.
- Remove duplication, dead code and needless indirection; keep names and structure idiomatic for the repo.
- Re-run the phase verify commands afterwards and report them.

Under the threshold, do nothing. Do not simplify code you did not change.
