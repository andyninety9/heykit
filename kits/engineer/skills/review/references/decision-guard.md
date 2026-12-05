# Decision guard

Decisions already verified by evidence, chosen by the user, or recorded in an ADR are not reversed because of an abstract worry ("this might not scale", "I would prefer X").

## When a reversal seems necessary

Only with concrete evidence the decision is wrong now (a failing test, a measured limit, a security flaw, a violated constraint). Then stop and present, and wait for the user:

```markdown
## Decision to reconsider
- Previous decision: <what, where recorded, who chose it>
- Concern: <concrete evidence, not speculation>
- Trade-off: <what changes in cost, risk, scope if reversed>
- Options: A) keep as is  B) reverse  C) mitigate in place
- Recommendation: <one option and why>
```

Do not change the code until the user answers. If the user keeps the decision, carry on and note it in the report; do not raise it again.

## Related

- Security fixes: build a short threat model first (asset, actor, path) so the change addresses a real attack, see {{cmd:security}}.
- Long-lived decisions belong in an ADR, not only in a journal entry ({{cmd:journal}}).
