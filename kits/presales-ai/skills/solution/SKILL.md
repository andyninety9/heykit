---
id: solution
description: Designs a solution architecture for an opportunity from its requirements, with components, key decisions, explicit assumptions and risks, saved as an editable architecture document.
when_to_use: After intake, when the customer needs a proposed architecture or approach.
args: "<customer>/<opportunity> [--name <doc-name>]"
modes: [default]
follows: [intake]
precedes: [estimate, draft]
next:
  - skill: estimate
    label: Ước lượng
  - skill: draft
    label: Viết hồ sơ
---

# Solution

Output: `customers/<customer>/<opp>/artifacts/architecture/<name>/current.md` (default name `hld`), created or updated; `meta.yaml` lists the requirements it addresses.

## Steps

1. Check `ai_allowed` in `opportunity.yaml`; stop if `false` ({{ref:intake/references/extraction.md}}).
2. Read `requirements.yaml` and prior meeting notes. If there are no requirements, suggest {{cmd:intake}} first.
3. Write the document using {{ref:solution/references/architecture-doc.md}}.
4. Trace each mandatory requirement to a section; list any you cannot satisfy as gaps, not silently dropped.
5. Do not freeze or mark anything sent. Suggest {{cmd:estimate}} next.

## Rules

- Prefer the customer's platform and constraints stated in requirements; justify any deviation.
- Every assumption is explicit and numbered; every risk has an owner-side mitigation.
- No invented product capabilities or prices. Unknowns go to open questions.
- Edit only `current.md` and `meta.yaml`; never `versions/`.
