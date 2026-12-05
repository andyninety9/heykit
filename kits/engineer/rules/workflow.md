## Workflow

Pick skills by what is installed; never invent a command that does not exist.

- **Feature:** {{cmd:brainstorm}} (when vague) -> {{cmd:plan}} -> user approves the plan -> {{cmd:cook}} -> {{cmd:test}} -> {{cmd:review}} -> {{cmd:security}} (risky changes) -> {{cmd:ship}}.
- **Bugfix:** {{cmd:debug}} (cause unknown) -> {{cmd:fix}} -> {{cmd:test}} -> {{cmd:review}} -> {{cmd:ship}}.
- **Investigation:** {{cmd:scout}} -> {{cmd:debug}} or a plain answer from the repo; change nothing.

Plans live in `plans/<YYMMDD-HHMM>-<slug>/`, reports in `plans/reports/`, journals in `plans/journals/`. A plan is never implemented by the plan step. The user's one required decision is approving the plan.

Ask a question only when the answer changes the result, a safety boundary or a public contract and the repo cannot answer it. Scout first.
