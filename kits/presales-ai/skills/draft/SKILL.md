---
id: draft
description: Drafts or updates a proposal or SOW from the requirements, architecture and estimate, and records in requirements.yaml where each requirement is met. Never freezes or sends.
when_to_use: When the solution and estimate exist and a customer-facing proposal or SOW is needed.
args: "<customer>/<opportunity> [proposal|sow] [--name <doc-name>]"
modes: [proposal, sow]
follows: [solution, estimate]
precedes: [consistency]
next:
  - skill: consistency
    label: Kiểm tra nhất quán
---

# Draft

Output: `customers/<customer>/<opp>/artifacts/<proposal|sow>/<name>/current.md` (default name `main`), `meta.yaml`, and `met_in` updates in `requirements.yaml`.

## Steps

1. Check `ai_allowed`; stop if `false` ({{ref:intake/references/extraction.md}}).
2. Read requirements, architecture, estimate, meeting notes and any template the customer or the project provides (`templates/` or the RFP's required format). Missing inputs: name them and suggest {{cmd:intake}}, {{cmd:solution}} or {{cmd:estimate}}.
3. Write the document: {{ref:draft/references/proposal-structure.md}}.
4. For every requirement the document addresses, add `<type>/<name>#<section>` to its `met_in`; list the requirements left unmet.
5. Run {{cmd:consistency}} on the result and report its findings. Do not freeze or mark sent; the user does that in the workspace.

## Rules

- Content comes from the repository's documents; nothing invented (prices, dates, capabilities, references).
- Keep prices and scope identical to the estimate and architecture; if they conflict, report it rather than choosing silently.
- Keep internal notes (margins, risks about the customer) out of customer-facing text.
- Edit only `current.*`, `meta.yaml` and `requirements.yaml`; never `versions/`.
