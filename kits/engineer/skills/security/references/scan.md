# Quick security scan

Run the checks that apply to the stack; skip the rest and say so.

## 1. Secrets and sensitive files

- Tracked sensitive files: `git ls-files | grep -Ei '(^|/)\.env($|\.)|\.pem$|\.key$|id_rsa|credentials'` (allow `.env.example`).
- Hard-coded secrets in the diff or tree: tokens, private keys, connection strings, `password =` with a literal. Check `.gitignore` covers env and key files.
- History: if a secret was ever committed, flag it (rotation required) even if removed now.

## 2. Dependencies

Use the ecosystem's audit command, read the output, do not guess:

| Stack | Command |
| --- | --- |
| npm / pnpm / bun | `npm audit` / `pnpm audit` / `bun audit` (whichever the lockfile implies) |
| Python | `pip-audit` or `pip list --outdated` plus known advisories |
| .NET | `dotnet list package --vulnerable --include-transitive` |
| Go / Rust | `govulncheck ./...` / `cargo audit` |

Report only advisories on packages actually used at runtime or in the shipped artifact; separate dev-only ones.

## 3. Dangerous patterns (then trace reachability)

- Command execution or shell with string-built arguments; `eval`/dynamic code.
- SQL built by concatenation; unsanitised HTML (`innerHTML`, `dangerouslySetInnerHTML`).
- Path joins with user input (traversal), unsafe deserialisation, SSRF-prone fetches.
- Disabled TLS verification, weak crypto, custom auth, missing authz checks on routes.
- CORS `*` with credentials, permissive CSP, debug endpoints in production config.

For each hit: where does the data come from, can an attacker control it, what does it reach? Drop hits that are not reachable.

## 4. Config and CI

Workflow permissions too broad, secrets echoed in logs, third-party actions not pinned, Docker running as root with secrets baked in.

## Report each finding as

```markdown
### [high] <title>
- Asset: <what is at risk>
- Path: <entry point -> file:line -> sink>
- Evidence: <command output or code reference>
- Fix: <specific remediation>
```
