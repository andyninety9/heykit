# Delivery contract

Every multi-step task starts with these four fields. Later skills (`plan`, `cook`, `fix`) reuse them verbatim and do not ask again.

```markdown
## Delivery contract
- **Outcome:** what is observably true when this is done (one or two sentences, user-visible).
- **Constraints:** stack, compatibility, deadlines, public contracts that must not break, security boundaries.
- **Non-goals:** what is explicitly out of scope, so nobody builds it.
- **Acceptance criteria:** numbered, each checkable by a command or an observable behaviour.
```

## Writing good fields

- Outcome describes a result, not an activity ("CSV export keeps the active filters", not "add export code").
- Acceptance criteria are falsifiable: name the command, endpoint, screen or file that proves each one.
- Non-goals list things a reasonable engineer might otherwise add. Do not list the obvious.
- Record constraints found in the repo (lint config, CI, ADRs) rather than inventing new ones.

## Proportionate questions

Ask only if all three hold: the answer changes the outcome, a safety boundary or a public contract; it cannot be looked up; guessing wrong is costly. Otherwise pick the sensible default and state it as an assumption inside the contract.

Interview mode (`--ask`): one question per message, most decisive first, offer a recommended answer, stop as soon as the four fields are fillable.

## Options (only when a real choice exists)

At most three. For each:

```markdown
### Option A: <name>
- **Key assumption:** what must be true for this to be the right choice.
- **First failure condition:** the earliest observable sign it was the wrong choice.
- **Cost:** rough effort and what it makes harder later.
```

Recommend one and say why in one sentence. Do not pad with strawman options. Do not reverse a decision the user already made or one that is recorded in an ADR; if it truly must be reopened, follow {{ref:review/references/decision-guard.md}}.

## Done

The user accepts the contract. Keep it in the conversation, or in the plan's `plan.md` once {{cmd:plan}} runs.
