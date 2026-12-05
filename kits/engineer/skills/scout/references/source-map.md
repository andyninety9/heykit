# Source map cache

For repeated scouting on a large repo, keep one reusable map at `plans/reports/source-map.md`.

## Format

```markdown
---
revision: 3f1c2ab          # git rev-parse --short HEAD, or "no-git:<newest mtime>"
generated: 2026-12-04T09:12:00+07:00
---
## <area>
- path: role (one line)
```

## Use

1. Read the frontmatter `revision`. Compare with the current revision.
2. Same revision: answer from the map and verify only the lines you will cite.
3. Different revision: if `git diff --name-only <old> HEAD` touches few files, patch those entries; if many, regenerate the affected areas only.
4. Write the map only when it saved or will save real effort (repo large enough that a scan takes more than a few searches). Small repos: skip the map.

## Parallel scouting

Split by independent areas (for example `packages/core`, `packages/cli`, `docs`). Give each explorer a disjoint scope and the same output format. Merge by area; do not let two explorers report the same file.

## Verification

An entry is "verified" only if you opened the file (or a window of it) this session. Mark unverified entries `(unverified)`.
