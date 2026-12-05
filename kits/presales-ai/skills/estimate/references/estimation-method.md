# Estimation method

## 1. Work breakdown

Group by deliverable, not by person: discovery, design, build per component, integration, data, security and compliance, testing, deployment, training and handover, project management. Each line: id, description, linked requirement ids, effort range in person-days.

## 2. Effort ranges

Per line: best / likely / worst. Likely is the planning figure; worst minus best shows risk. Wide ranges (worst > 2x best) need a named assumption or an open question. Add an explicit contingency line (state the percentage and why) instead of padding lines.

## 3. Table

```markdown
| ID | Item | Requirements | Best | Likely | Worst | Assumption |
| --- | --- | --- | --- | --- | --- | --- |
| E-01 | Customer Insight agent | R-01, R-03 | 8 | 12 | 20 | A2 |
| | **Total** | | 40 | 62 | 98 | |
```

## 4. Team and timeline

Roles and allocation, duration in weeks from the likely total, dependencies on the customer (access, data, approvals) that start the clock.

## 5. Cost

Only with a provided rate card or price list: multiply effort by rate, add third-party licences and cloud consumption as separate lines with their source. Show currency and tax treatment. No rate card: omit cost and list "needed: rate card" under open items.

## 6. Assumptions, exclusions, risks

Numbered assumptions (same ids as the architecture where shared). Exclusions the customer might otherwise expect. Top risks that would move the estimate and by how much.

## meta.yaml

```yaml
type: estimate
title: Effort estimate
source: ours
requirements: [R-01, R-03]
versions: []
```

## Checks before reporting

Totals add up; units are consistent; each mandatory requirement is covered or excluded; no line without an owner-side assumption when its range is wide; nothing contradicts the architecture document.
