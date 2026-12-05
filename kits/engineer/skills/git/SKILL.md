---
id: git
description: Makes clean conventional commits split by type and scope, scans for secrets first, and can push, open a PR or merge safely. Never mentions AI in messages and never commits secrets.
when_to_use: When changes should be committed, pushed, turned into a PR or merged.
args: "cm | cp | pr | merge [target]"
modes: [cm, cp, pr, merge]
suggested_alias: g
---

# Git

## Route

| Sub-command | Do |
| --- | --- |
| `cm` | Commit the intended changes, no push |
| `cp` | `cm`, then push the current branch |
| `pr` | Push and open a pull request with summary and check results |
| `merge [target]` | Merge a branch into the current one, only when safe |

Message format, splitting, secret scan and merge gates: {{ref:git/references/commit-rules.md}}.

## Rules

- Commit only when the user asked for it (directly, or through a pipeline they started such as {{cmd:ship}}).
- Stage explicit paths; never `git add -A` blindly. Leave unrelated changes alone.
- Secret scan the staged diff before every commit; stop on a hit (no `.env`, keys, tokens, credentials).
- Conventional Commits: `type(scope): subject`, imperative, at most 72 characters; body explains why.
- Split unrelated changes into separate commits by type and scope.
- Messages contain no mention of AI or tooling, and no plan or phase codes.
- Never force-push, never `--no-verify`, never amend a pushed commit.
- `merge` refuses on conflicts or red CI; report instead of resolving blindly.
- Run the project's checks ({{cmd:test}}) before pushing when they have not run since the last edit.
