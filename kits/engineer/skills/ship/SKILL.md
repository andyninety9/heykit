---
id: ship
description: Takes finished work to a ready pull request through pre-flight, merge of the target branch, tests, clean-context review, version bump, changelog, journal, commit and push. Never force-pushes.
when_to_use: When the task's work is complete and verified and should become a PR.
args: "[stable|beta] [--dry-run] [--skip-tests] [--yagni]"
modes: [stable, beta, dry-run]
suggested_alias: s
follows: [review]
---

# Ship

Pipeline and failure handling: {{ref:ship/references/pipeline.md}}.

## Route

| Input | Do |
| --- | --- |
| `stable` / `beta` | Use that release channel; target branch from channel config |
| none | Detect the target branch (remote default, or `develop` for beta flows when it exists) and say which was chosen |
| `--dry-run` | Run every check, print what each later step would do, change nothing |
| `--skip-tests` | Allowed only with a passing test result for this exact revision; otherwise refuse |

## Hard rules

- Refuse to run when the current branch is the target branch. Tell the user to branch first.
- Never force-push, never rewrite pushed history, never skip hooks.
- Ship only the files that belong to the task; leave unrelated changes untouched and name them.
- Pre-flight must pass: clean enough tree, upstream reachable, no secrets in the diff ({{cmd:git}}).
- No claim of "tests pass" without a fresh run on the merged result ({{ref:test/references/evidence.md}}).
- Review in a clean context via {{cmd:review}} ({{agent:reviewer}}); critical or high findings stop the pipeline.
- Diffs over the simplify thresholds go through {{ref:cook/references/simplify-gate.md}} first.
- Stop and report on the first failed step; do not skip ahead.

## Steps

1. Pre-flight  2. Merge target branch  3. Test  4. Clean-context review  5. Version patch bump + changelog  6. Journal ({{cmd:journal}})  7. Commit ({{cmd:git}})  8. Push  9. Open the PR with summary and check results.

Finish with the PR link, summary and the exact checks that passed.
