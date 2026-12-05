---
id: intake
description: Reads an RFP, brief or meeting minutes and produces a numbered, sourced requirements list in the opportunity's requirements.yaml, with open questions for anything unclear.
when_to_use: When a customer document arrives and its requirements must be extracted before solutioning.
args: "<customer>/<opportunity> [document path]"
modes: [default]
precedes: [solution, estimate]
next:
  - skill: solution
    label: Thiết kế giải pháp
  - skill: estimate
    label: Ước lượng
---

# Intake

Output: `customers/<customer>/<opp>/requirements.yaml` updated, plus a short list of open questions.

## Steps

1. Resolve the opportunity and read its `opportunity.yaml`. If `ai_allowed` is `false`, stop: do not read documents ({{ref:intake/references/extraction.md}} explains the stop message).
2. Read the named document (or every unprocessed file under `artifacts/rfp/` and `artifacts/minutes/`).
3. Extract requirements following {{ref:intake/references/extraction.md}}: one atomic, testable statement each, with source and mandatory flag.
4. Merge into `requirements.yaml`: keep existing ids and `met_in` values, append new ones, never renumber or delete.
5. Report counts (new, duplicate, mandatory) and the open questions; suggest {{cmd:solution}} next.

## Rules

- Every requirement cites its source (file, page or section). No source, no requirement.
- Quote or closely paraphrase the customer's text; do not add requirements the customer did not state. Put your inferences in open questions.
- Never touch `versions/` files. Do not guess `met_in`; that is set by {{cmd:draft}} and checked by {{cmd:consistency}}.
- Customer data stays in the repository; do not paste it into external services.
