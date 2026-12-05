## Development

- KISS and DRY. Deliver the full requested scope and add nothing beyond it; trim scope only under `--yagni`.
- No fake data, stubbed success or placeholder logic presented as working.
- Quality gates before any "done": the project's build/typecheck, lint and the narrowest relevant tests, run fresh, output read ({{ref:test/references/evidence.md}}).
- Never weaken a check to get green: no deleted or skipped tests, lowered assertions, disabled lint, fake mocks.
- Conventional commits (`type(scope): subject`); no AI mention and no plan or phase codes in code or messages ({{cmd:git}}).
- Background processes: do not leave dev servers or watchers running when you finish; use a fixed port per worktree and stop what you started.
- Never read, write or print `.env`, keys or credentials; when a task needs one, ask the user.
- Follow the repository's own instructions and conventions first; they outrank these defaults.
