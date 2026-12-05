# Test modes

## run

1. Find the command: `package.json` scripts, `Makefile`/`justfile`, CI workflow, then the language default (`go test ./...`, `pytest`, `cargo test`, `dotnet test`).
2. Scope: tests mapped to changed files first (same directory or name), then the package, then everything if a shared contract changed.
3. Run typecheck and lint together with tests if the project's CI does.
4. For every failure: read the message, locate file:line, classify (real bug, outdated test, flaky, environment). Real bugs go to {{cmd:debug}}; outdated tests are fixed only when the behaviour change is intended and approved by the plan or the user.
5. Flaky: rerun the single test three times, report the rate; do not mask with retries.

## create

- Name the behaviour, not the function. One behaviour per test.
- Cover: happy path, boundary values, invalid input, error propagation, and the regression that motivated the work.
- Follow the repo's test layout and helpers. Use real collaborators where cheap; mock only true external edges (network, clock, paid APIs).
- Run each new test; watch it fail once by breaking the code or the assertion mentally/actually when feasible, so it proves something.
- Normalise line endings and use `path.join`-style helpers so tests pass on all supported OSes.

## update

Only for an intended behaviour change. State old vs new behaviour, edit the assertion to the new truth, and keep the test strict. If you cannot justify the change, treat it as a regression.

## audit

Report without editing: untested public behaviour, tests with no assertions, tests asserting on mocks, skipped or commented-out tests, coverage holes in changed code, time or order dependence. Rank by risk, give file:line.

## ui

Use the project's browser or e2e tool (Playwright etc.) when installed. Drive the real flow, capture a screenshot or trace path for failures, and run it headless. If no tool exists, say so and give the manual steps instead of pretending.
