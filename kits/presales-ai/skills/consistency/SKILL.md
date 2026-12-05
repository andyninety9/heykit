---
id: consistency
description: Compares two versions of a document and checks that every requirement is met and that scope, numbers and dates agree across proposal, estimate, architecture and SOW. Reports only; changes nothing.
when_to_use: Before a version is frozen or sent, and after any substantial edit.
args: "<customer>/<opportunity> [<type>/<name>] [--from vX.Y] [--to vX.Y|current]"
modes: [default]
follows: [draft]
---

# Consistency

Read-only. Output: a report in the conversation (save to `customers/<customer>/<opp>/consistency-<date>.md` only if the user asks).

## Steps

1. Check `ai_allowed`; stop if `false` ({{ref:intake/references/extraction.md}}).
2. Pick the document (default: the proposal) and the two sides to compare (default: latest frozen version vs `current.*`).
3. Run the checks in {{ref:consistency/references/checks.md}}.
4. Report: what changed between versions (grouped by section), requirement coverage, contradictions, and a verdict (ready to freeze, fix first).

## Rules

- Do not edit any file. Fixes are proposed with the exact location and replacement; applying them is a separate, user-approved step ({{cmd:draft}}).
- Never read or alter frozen versions beyond reading them for comparison.
- Cite section and file for every finding; no vague "may be inconsistent".
- Binary formats you cannot read (for example docx): say the comparison is unsupported and stop for that file.
