---
id: security
description: Scans for tracked secrets, hard-coded credentials, vulnerable dependencies and dangerous code patterns, reporting only findings with a real asset and exploit path. Optional STRIDE/OWASP threat model.
when_to_use: Before shipping risky changes, after touching auth, input handling or dependencies, or on request.
args: "[scope] [--threat] [--fix]"
modes: [scan, threat, fix]
suggested_alias: sec
follows: [review]
precedes: [ship]
next:
  - skill: ship
    label: Ship
---

# Security

## Route

| Input | Do |
| --- | --- |
| default | Quick scan: {{ref:security/references/scan.md}} |
| `--threat` | STRIDE + OWASP model of the scoped feature: {{ref:security/references/threat-model.md}} |
| `--fix` | After the scan, fix confirmed findings; each fix follows {{ref:fix/references/iron-law.md}} |

## Rules

- A finding needs: the affected asset, who can attack it, and a concrete path (file:line and how input reaches it). A scary API name alone is not a finding.
- Severity from impact times reachability, not from the pattern name.
- Never print secret values in reports; show the file, line and a masked prefix.
- Do not rotate, delete or push anything without the user's go-ahead. Tracked secrets: recommend rotation first.
- Read-only unless `--fix`. A fix to a verified earlier decision follows {{ref:review/references/decision-guard.md}}.
- Threat-model before fixing a security bug so the fix closes the actual path.

## Output

Findings by severity: asset, path, evidence, remediation, and what was checked but clean. Save to `plans/reports/security-<YYMMDD-HHMM>-<slug>.md` when there are more than three findings. Next: {{cmd:ship}} when no critical or high remain.
