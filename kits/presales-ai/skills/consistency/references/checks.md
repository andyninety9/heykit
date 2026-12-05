# Consistency checks

## 1. Version diff

Compare the two sides paragraph by paragraph, grouped under the nearest heading. For each section list: added, removed, changed (before and after, one line each). Flag changes that touch scope, price, dates or commitments as significant.

## 2. Requirement coverage

From `requirements.yaml`:

- Requirements with empty `met_in`: list them, mandatory first, with source.
- `met_in` entries pointing at a section that does not exist in the current document: broken reference.
- Requirements marked met whose section does not actually answer them (read the section): weak coverage.
- Coverage figure: `met / total`, and mandatory `met / mandatory`.

## 3. Cross-document agreement

Compare these across proposal, estimate, architecture and SOW; each mismatch is a finding with both locations:

| Item | Check |
| --- | --- |
| Scope | Same deliverables and exclusions everywhere |
| Numbers | Effort, price, users, volumes, SLA targets identical |
| Dates | Milestones, go-live, validity, due date vs `opportunity.yaml` |
| Names | Customer, product, component and role names spelled the same |
| Assumptions | Same ids, same content; none dropped in the customer-facing text |
| Commitments | Nothing promised in the proposal that the estimate excludes |

## 4. Hygiene

Leftover `[NEEDED: ...]` placeholders, internal notes in customer-facing sections, references to a customer other than the right one.

## Report shape

```markdown
## Consistency: <doc> <from> -> <to>
- Coverage: 18/20 requirements met (mandatory 17/18); unmet: R-07, R-12
- Changes: 3 sections changed (1 significant: pricing in 5.1)
- Contradictions: proposal 5.1 says 62 days, estimate total is 58 days
- Hygiene: 1 [NEEDED] left in 4.2
- Verdict: fix first
```
