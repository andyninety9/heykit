# Proposal and SOW structure

If the customer prescribes a format (RFP section list, template), follow it and map the sections below onto it. Numbered headings, because `met_in` points to them (`proposal/main#3.1`).

## Proposal

```markdown
# <Opportunity>: Proposal

## 1. Executive summary
The customer's problem, our approach, outcome, timeline, price range. One page.

## 2. Understanding of requirements
Their goals in their words; scope boundaries.

## 3. Proposed solution
Sections that mirror the architecture; each requirement addressed is findable here (cite R-ids in a short "Addresses" line).

## 4. Delivery approach and timeline
Phases, milestones, customer responsibilities, team and roles.

## 5. Commercials
Effort and price from the estimate (same figures), payment terms only if provided, validity period.

## 6. Assumptions, exclusions and dependencies
Same numbering as the architecture and estimate.

## 7. Why us
Relevant, verifiable references only; none if none are provided.
```

## SOW

Scope of work (deliverables, acceptance criteria per deliverable), out of scope, responsibilities of each side, timeline and milestones, change control, fees and invoicing milestones, assumptions, acceptance and sign-off. Every deliverable traces to a requirement id.

## Writing rules

- Short, concrete, active voice; match the customer's language and terminology.
- Numbers (days, prices, dates, user counts) appear identically everywhere; take them from the estimate.
- A requirement stated by the customer must be answered: met, partly met with the gap stated, or not met with the reason. Never ignore one.
- Placeholders for facts you lack are written as `[NEEDED: ...]` so they are impossible to miss and are listed in the report.

## meta.yaml

```yaml
type: proposal          # or sow
title: Proposal
source: ours
requirements: [R-01, R-03]
versions: []
```

## After drafting

Update `met_in` for each addressed requirement and report: requirements met, partly met, unmet, and the `[NEEDED]` items.
