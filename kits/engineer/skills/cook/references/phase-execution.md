# Phase execution

Before the first phase, read `status` in the `plan.md` frontmatter. It must be `approved` or `in-progress`; a `draft` plan needs the user's explicit go-ahead. Set it to `in-progress` when work starts.

For each phase, in order:

1. **Read** the phase file and the plan's contract. Check the previous phase is `done`; if not, stop and say which.
2. **Scope check.** The phase's `File ownership` list is the write boundary. Touching other files needs a stated reason; if another phase owns them, stop and report.
3. **Mark started.** Set the phase row to `in-progress` in `plan.md` and the first task to `status: doing` (edit only that task line and its metadata comment).
4. **Implement task by task.**
   - With `--tdd`: write the failing test, run it, see it fail for the right reason, then implement.
   - Follow the repo's idioms and the rules in {{ref:cook/references/subagent-brief.md}} when delegating.
   - Tick the box and set `status: done` only after that task's narrow check passes.
5. **Verify the phase.** Run the phase's `Verify` commands narrowest first. Widen when a shared contract, type or public API changed. Read the fresh output.
6. **On failure:** diagnose before editing ({{cmd:debug}}). After three failed fix attempts on the same failure, stop and re-examine the design with the user (or {{agent:counsel}} under `--advice`).
7. **Simplify gate** ({{ref:cook/references/simplify-gate.md}}), then re-run the affected checks.
8. **Close the phase.** Phase row `done`, tasks `done`, one-line result under the phase. Tasks that need a human or review get `status: review` instead.
9. **Between phases:** continue silently with `--auto`; otherwise show the phase result and the next phase title and wait.

## Final report

```markdown
## Cook report: <plan or task>
- Phases: 3/3 done
- Files: 7 changed (+212 / -31)
- Verified: `<command>` passed (<fresh output summary>)
- Not verified / limits: ...
- Next: test, review
```

Save it to `plans/reports/cook-<YYMMDD-HHMM>-<slug>.md` when the work spanned more than one phase.

## Never

- Skip a phase's verify command or report it green without running it.
- Edit a phase's acceptance criteria or the plan's outcome to fit what was built; report the gap instead.
- Leave `doing` tasks behind when you stop; set them back to `todo` or to the accurate state.
