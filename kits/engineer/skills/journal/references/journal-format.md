# Journal format

File: `plans/journals/YYYY-MM-DD-<slug>.md`. Slug is lowercase kebab, three to six words.

```markdown
---
date: 2026-12-04
title: Install transaction detects owned-file conflicts
kind: cook            # plan | cook | fix | ship | incident | decision
plan: plans/261201-m04-install/plan.md   # optional
tags: [install, conflict]
---

## What happened
Two to six sentences. Facts and results, with the commands that proved them.

## Decisions
- Decision: reason. Link the ADR when one was written (`docs/adr/0007-...md`).

## Next
- Concrete next step, with who or which skill picks it up.
```

## Writing rules

- Past tense for what happened, imperative for next steps.
- Include the failure and the dead ends when they cost time; they are the useful part.
- Keep it under about 40 lines. Link to reports in `plans/reports/` instead of pasting them.
- Do not put secrets, customer data or tokens in a journal.

## ADR promotion

Create an ADR when the decision changes architecture, a public contract, data format, a dependency or a process the team must keep following. ADR shape (follow the repo's existing ADR template if there is one): title, status, context, decision, consequences. The journal entry links to it.

## Listing

Journals are plain Markdown; newest filename sorts last. Do not rewrite old entries; add a correction in a new entry that links back.
