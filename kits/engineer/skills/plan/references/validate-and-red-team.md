# Validate, red-team, archive

## validate (always, before stopping)

Check and fix, then report pass/fail per line:

1. `plan.md` is at most 80 lines and has a contract with four non-empty fields.
2. Phase files are `phase-NN-<name>.md`, integers only, table links resolve.
3. Each phase has: context, file ownership, tasks with metadata, acceptance, verify command, rollback.
4. Every acceptance criterion of the contract is covered by at least one phase task.
5. Every named path exists (or is marked `create`); every verify command is a real command of this repo (check scripts and CI).
6. With `--parallel`: no file appears in two phases that may run together.
7. No plan or phase codes (`M0.4`, `phase-02`) leak into code comments or commit messages that tasks prescribe.

## red-team (`--hard`, or on request)

Attack the draft as a skeptical reviewer would, with the repo open:

- What breaks if phase N lands and N+1 never does?
- Which assumption is unverified? Verify it now (read code, run a command) or mark it a risk.
- Which public contract, schema or data migration is touched without a rollback?
- Which acceptance criterion cannot actually fail?
- Is anything scoped in that the contract does not require (cut only under `--yagni`) or required but missing (always add)?

Record findings in `plans/reports/redteam-<slug>.md` with severity and the fix applied. Update the plan; do not argue with the user's recorded decisions ({{ref:review/references/decision-guard.md}}).

## archive

When every phase is done and verified: set `status: archived` in the `plan.md` frontmatter and keep the folder. Long-lived decisions go to an ADR before archiving.
