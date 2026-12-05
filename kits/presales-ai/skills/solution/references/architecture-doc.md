# Architecture document structure

```markdown
# <Opportunity>: Solution architecture

## 1. Context and goals
Customer problem in their words; the outcomes the solution must deliver.

## 2. Requirements coverage
| Requirement | Addressed in | Note |
| --- | --- | --- |
| R-01 | 3.1 | |
| R-07 | (gap) | needs customer input on identity provider |

## 3. Proposed architecture
### 3.1 Components
Name, responsibility, technology, who operates it.
### 3.2 Data flow
Step list or a mermaid diagram of the main flows.
### 3.3 Integrations
Systems touched, protocol, owner, constraints.

## 4. Non-functional design
Security and data residency, availability, performance targets, observability, compliance. Use the numbers from the requirements; do not invent targets.

## 5. Key decisions
Decision, options considered, why this one, consequence.

## 6. Assumptions
A1, A2, ...: each testable and tied to a risk if false.

## 7. Risks and mitigations
Risk, likelihood, impact, mitigation.

## 8. Open questions
Question, blocks which requirement, who can answer.
```

## meta.yaml

```yaml
type: architecture
title: Solution architecture
source: ours            # ours | customer
requirements: [R-01, R-03]
versions: []            # managed by the workspace freeze, never edited by hand
```

Leave `versions` untouched if it already has entries.

## Quality bar

A reader who has not seen the RFP can understand what is built, why, and what must be true. Short sections, concrete nouns, no marketing filler.
