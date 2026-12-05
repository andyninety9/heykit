# Threat model (`--threat`)

Scope to one feature or boundary; a whole-system model is too vague to act on.

## 1. Map

List assets (data, credentials, money, availability), actors (anonymous, user, admin, internal service, supply chain), entry points and trust boundaries. Draw it as a short bullet flow: actor -> entry -> component -> store.

## 2. STRIDE per boundary

| Threat | Question |
| --- | --- |
| Spoofing | Can someone pretend to be another actor or service? |
| Tampering | Can data or code be altered in transit, at rest or in the build? |
| Repudiation | Could an action happen with no trace? |
| Information disclosure | What leaks via errors, logs, responses, timing? |
| Denial of service | Unbounded input, expensive queries, missing limits? |
| Elevation of privilege | Missing authz, confused deputy, injection to a higher context? |

## 3. OWASP pass

Walk the current OWASP Top 10 categories relevant to the stack (broken access control, injection, cryptographic failures, insecure design, misconfiguration, vulnerable components, auth failures, integrity failures, logging gaps, SSRF). Skip categories with no surface and say so.

## 4. Rate and decide

For each threat: likelihood, impact, existing control (with file:line), gap. Only gaps with a real path become findings. Each gets a mitigation and an owner action; accepted risks are written down with the reason, as the user's decision.

## Output

`plans/reports/threat-<YYMMDD-HHMM>-<slug>.md`: scope, assets, actors, threats table (id, STRIDE, path, control, gap, severity, mitigation), accepted risks, open questions. If the model drives a code fix, hand it to {{cmd:fix}} with the threat id.
