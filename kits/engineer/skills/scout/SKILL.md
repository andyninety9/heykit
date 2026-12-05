---
id: scout
description: Finds and verifies where things live in the codebase and returns paths with each file's role, reusing a cached source map while the revision is unchanged.
when_to_use: Before planning, fixing or asking the user a question the repository could answer; when you need to locate code fast.
args: "[question | name | area] [--parallel]"
modes: [default, parallel]
suggested_alias: sc
precedes: [plan, debug]
next:
  - skill: plan
    label: Lên plan
  - skill: debug
    label: Tìm nguyên nhân
---

# Scout

## Route

| Request | Do |
| --- | --- |
| Look up one name, file or symbol | Search directly and answer inline with path:line; no report |
| "Where/how is X done?" in one area | Local search, read the key files, return a short map |
| Several independent areas | `--parallel`: one {{agent:explorer}} per area, disjoint scopes, then merge |
| Same revision as the cached map | Reuse it: {{ref:scout/references/source-map.md}} |

## Rules

- Read-only. Return paths and roles you verified by reading, not by filename guessing.
- Respect ignore rules: skip generated and vendor directories (`node_modules`, `dist`, `bin`, `obj`, build output) per `.heykitignore`.
- Narrow first (exact name, then path glob, then content search); never dump huge outputs, summarise.
- Cheap and fast: do not read whole large files when a search plus a window suffices.
- Subagent briefs follow {{ref:cook/references/subagent-brief.md}}.

## Output

```markdown
## Scout: <question>
- src/render/command-name.ts:12 role: builds the final command name from prefix + skill id
- src/install/plan.ts role: computes the install plan
Unknowns: <what could not be found>
```

One-name lookups return the single line and stop.
