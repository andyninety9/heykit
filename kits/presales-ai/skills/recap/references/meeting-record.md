# Meeting record format

File: `meetings/<YYYY-MM-DD>-<slug>.md`; slug is lowercase kebab, two to four words (`discovery-call`, `pricing-review`).

```markdown
---
date: 2026-11-25
attendees: [Minh Anh (Nova Bank), Presales lead, Solution architect]
---

## Summary
Three sentences at most: purpose, outcome, mood or risk.

## Decisions
- Decision, who made it.

## New customer requirements
- Statement as the customer said it (candidate for the requirements list).

## Open questions
- Question, who must answer, needed by when.

## Todo
- [ ] Send the data access checklist (owner: Solution, due: 2026-11-28)
- [ ] Confirm pilot scope with the customer (owner: ?, due: ?)
```

## Rules

- Attendees: full names with company in parentheses for the customer side.
- Todo items are Markdown checkboxes so the workspace can show and tick them; one owner each.
- Keep each section short; no verbatim transcript. Quote only a sentence that carries a commitment.
- Sensitive remarks (prices discussed internally, opinions about people) go to an `## Internal` section, clearly marked, or are left out.

## Report after writing

Counts: decisions, requirements, open questions, todos; list todos with `owner: ?` and the candidate requirements for intake.
