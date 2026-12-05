# Evidence before claims

You may say "done", "fixed", "passing" or "verified" only when:

1. You ran a command that exercises the claim, in this session, after the last edit.
2. You read its output (exit code and the relevant lines), not just launched it.
3. The output supports the exact claim, nothing broader.

## Ladder

Run the narrowest relevant check first (one test file, one package typecheck). Widen to the whole suite, typecheck and lint when you touched a shared contract: a public type, a schema, a config, a build file, an exported API.

## Wording

- Passed: "`bun test packages/core` passed, 128 tests." State the command.
- Not run: say so and why ("not run: needs a database"). Never imply it passed.
- Partial: report counts honestly ("126 of 128 passed; 2 failing, investigated below").

## Stale evidence

Output from before your last edit does not count. A previous session's green does not count. A different revision's green does not count (`--skip-tests` on ship needs a same-revision proof).

## Before/after for bugs

Record the exact failing command and its output before the fix; after the fix run the same command and show it passing. See {{ref:fix/references/iron-law.md}}.
