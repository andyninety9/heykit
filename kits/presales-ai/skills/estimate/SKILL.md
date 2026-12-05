---
id: estimate
description: Produces an effort and cost estimate from the requirements and architecture, as a work breakdown with ranges, assumptions and exclusions, ready to paste into a proposal.
when_to_use: After solution, when the proposal needs effort, team size, timeline or price.
args: "<customer>/<opportunity> [--name <doc-name>]"
modes: [default]
follows: [solution]
precedes: [draft]
next:
  - skill: draft
    label: Viết hồ sơ
---

# Estimate

Output: `customers/<customer>/<opp>/artifacts/estimate/<name>/current.md` (default name `main`) with `meta.yaml`.

## Steps

1. Check `ai_allowed`; stop if `false` ({{ref:intake/references/extraction.md}}).
2. Read `requirements.yaml` and the architecture document. Missing architecture: suggest {{cmd:solution}} first.
3. Build the estimate with {{ref:estimate/references/estimation-method.md}}.
4. Cross-check totals: sum of lines equals the total; timeline fits the team; every mandatory requirement is covered by at least one line or listed as excluded.
5. Do not freeze or mark sent. Suggest {{cmd:draft}} next.

## Rules

- Estimate as ranges (best, likely, worst) with the assumption behind each wide range.
- Rates and prices come from what the user or repository provides; never invent a rate card. If missing, give effort only and list the missing input.
- State exclusions explicitly (what is not included) and dependencies on the customer.
- Edit only `current.*` and `meta.yaml`; never `versions/`.
