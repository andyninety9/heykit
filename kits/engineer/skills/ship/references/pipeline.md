# Ship pipeline

Each step has a gate. A failed gate stops the pipeline; report the step, the evidence and what to do next.

## 1. Pre-flight

- `git rev-parse --abbrev-ref HEAD` is not the target branch. If it is: stop ("create a feature branch first").
- `git status --short`: list files to ship (this task) and files to leave alone. Unknown changes: ask which are in scope.
- Remote reachable (`git ls-remote --exit-code origin` or equivalent); `gh auth status` when a PR will be opened.
- Secret scan of the shipped diff (see {{ref:git/references/commit-rules.md}}).
- No project git repo: stop; this skill needs one.

## 2. Merge target branch

`git fetch` then merge `origin/<target>` into the branch. On conflict: abort (`git merge --abort`), list the conflicted files and stop. The user decides how to resolve them; afterwards run the pipeline again from the start.

## 3. Test

Run the project's typecheck, lint and test commands on the merged tree. All must pass. `--skip-tests` only with a recorded pass for the identical revision (same HEAD sha, tree unchanged); say which run you are relying on.

## 4. Review

Call {{cmd:review}} on the full branch diff against the target. Fix critical/high findings (then rerun step 3), or stop and report if they need the user.

## 5. Version and changelog

Bump the patch version in the project's version source (not major/minor unless told). Add a changelog entry grouped by type from the commits. Beta channel: use the project's pre-release suffix convention.

## 6. Journal

Write the entry per {{ref:journal/references/journal-format.md}}.

## 7. Commit

Conventional commits via {{cmd:git}}, only the task's files, no AI mention in messages.

## 8. Push

`git push -u origin <branch>`. Never use `--force` or `--force-with-lease`, on any branch. If the push is rejected, stop and report.

## 9. Pull request

`gh pr create` against the target with: summary, what changed by area, test and review results with the commands, risks and rollback. Print the PR URL.

## Dry run

Execute steps 1 and 3 read-only (running tests is fine), then print steps 2 and 4 to 9 as the plan with the exact commands, and stop.
