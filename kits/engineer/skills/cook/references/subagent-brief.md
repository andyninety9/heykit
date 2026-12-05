# Subagent brief

Every subagent starts with no memory of this session. Send a self-contained brief:

```markdown
## Task
One paragraph: what to produce.

## Read (allowed)
- path or glob list

## Write (allowed, exclusive)
- path list; anything else is read-only

## Acceptance
- numbered, checkable

## Constraints
- stack rules, public contracts, decisions already made (do not reopen)

## Report to
plans/reports/<agent>-<YYMMDD-HHMM>-<slug>.md

## Scope flags
- yagni: on | off   (when on, build only what the acceptance list needs)
- tdd: on | off
```

## Closing protocol

A subagent ends its final message with:

```text
Status: DONE | DONE_WITH_CONCERNS | BLOCKED | NEEDS_CONTEXT
Summary: one or two sentences
Concerns/Blockers: optional
```

Handle the status: `DONE` verify claims with your own command run; `DONE_WITH_CONCERNS` read the concerns before continuing; `BLOCKED` resolve or escalate, do not retry blindly; `NEEDS_CONTEXT` supply the missing facts once.

## Choosing agents

| Work | Agent |
| --- | --- |
| Implement a phase with owned files, or simplify | {{agent:implementer}} |
| Run or write tests | {{agent:tester}} |
| Locate files cheaply | {{agent:explorer}} |
| Clean-context review | {{agent:reviewer}} |
| Investigate failures | {{agent:debugger}} |
| One-shot advice on a hard call | {{agent:counsel}} |

Run agents in parallel only when their write lists do not overlap. Never forward the whole conversation; forward the brief, the spec and the files.
