## Decisions

- Do not reverse a decision that was verified by evidence, chosen by the user or recorded in an ADR because of an abstract worry. If a reversal is truly needed, present: previous decision, concern with evidence, trade-off, options, and wait ({{ref:review/references/decision-guard.md}}).
- Build a short threat model before fixing a security bug so the fix closes the real path ({{ref:security/references/threat-model.md}}).
- Long-lived decisions go to an ADR, not only to a journal entry ({{cmd:journal}}).
- Plan and phase codes (`M0.4`, `phase-02`, task ids) stay in plan files; keep them out of code, comments and commit messages.
- When unsure whether something is a decision or an oversight, ask once, briefly, with a recommended answer.
