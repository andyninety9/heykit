# Requirement extraction

## ai_allowed stop

If `ai_allowed: false`, answer exactly: "This opportunity is closed to AI (`ai_allowed: false`), so I did not read its documents." Change nothing.

## requirements.yaml shape

```yaml
- id: R-01
  text: The agent answers questions about the customer catalogue.
  source: "RFP p.4"
  mandatory: true
  met_in: []          # filled by the draft step, e.g. ["proposal/main#3.1"]
```

Fields: `id` (`R-NN`, zero-padded, never reused), `text`, `source`, `mandatory` (boolean), `met_in` (list of `<artifact type>/<name>#<section>`).

## Extraction rules

- Atomic: split "must support SSO and audit logs" into two requirements.
- Testable: rewrite vague wording only when the document gives a measure; otherwise keep the wording and add an open question.
- Mandatory when the document says must, shall, required, or the section is marked mandatory; optional for should, may, nice to have. When unclear, `mandatory: true` and an open question.
- Deduplicate against existing requirements by meaning; if a duplicate adds a new source, append it to the existing `source` (`"RFP p.4; Meeting 25/11"`).
- Separate constraints (budget, dates, compliance) into requirements too; they decide the solution.
- Contradictions between sources: record both and raise a question; do not choose.

## Meeting minutes

Treat stated customer needs as requirements with the meeting as source (`"Meeting 2026-11-25"`). Action items for your team are not requirements; leave them to {{cmd:recap}}.

## Open questions

A short list at the end of the report: question, why it matters (which requirement or estimate it blocks), who can answer. Do not write them into `requirements.yaml`.
