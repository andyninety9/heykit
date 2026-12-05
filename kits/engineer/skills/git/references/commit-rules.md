# Commit rules

## Procedure (`cm`)

1. `git status --short` and `git diff --stat`. Decide which files belong to the work; name what you leave out.
2. Secret scan the staged diff (below). Stop on any hit.
3. Group changes into commits by type and scope. One logical change per commit.
4. For each group: `git add <paths>`, then `git commit -m "<message>"` (use `-F` for a body). Check `git log -1 --stat` after.
5. `cp`: `git push` (set upstream with `-u` on first push). On rejection stop and report; never force.

## Message

```text
type(scope): imperative subject, no trailing period

Why this change was needed, in one or two short paragraphs when not obvious.
```

Types: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`, `chore`. Scope is the package or area (`core`, `cli`, `kits`). Breaking change: `!` after the scope and a `BREAKING CHANGE:` footer. Follow the repo's own commit trailer rules if any exist in its docs.

Do not mention AI, assistants or generated code. Do not include plan or phase ids (`M0.4`, `phase-02`).

## Secret scan

Block and report (file and line, masked) when the staged diff adds: `.env*` (except `.env.example`), private keys (`-----BEGIN ... PRIVATE KEY-----`), tokens with known prefixes (`ghp_`, `sk-`, `AKIA`, `xox`), connection strings with passwords, `credentials.json`, `*.pem`, `*.key`. Suggest `.gitignore` entries and, if a secret was already pushed, rotation.

## PR (`pr`)

Push the branch, then `gh pr create` with: title in conventional style, summary, areas changed, how it was verified (commands and results), risks and rollback. If `gh` is missing or unauthenticated, print the PR text for the user.

## Merge

Preconditions: clean tree, target up to date, CI green (`gh pr checks` or the project's CI). Merge; on conflict abort (`git merge --abort`), list the files and stop. After merging run the project's checks.
