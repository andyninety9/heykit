---
id: journal
description: Writes a short dated journal entry of what happened, the decisions made and the next steps, and promotes long-lived decisions to ADRs. Runs after plan, cook, fix and ship unless disabled.
when_to_use: After finishing a plan, cook, fix or ship; or when the user wants a decision or incident recorded.
args: "[title] [--skip-journal]"
modes: [default]
suggested_alias: j
follows: [plan, cook, fix, ship]
---

# Journal

Output: `plans/journals/YYYY-MM-DD-<slug>.md` (date in Asia/Saigon). Format and ADR rule: {{ref:journal/references/journal-format.md}}.

## Rules

- Auto-run after {{cmd:plan}}, {{cmd:cook}}, {{cmd:fix}} and {{cmd:ship}}. Skip when the user passed `--skip-journal` or the project config sets `journal.auto: false`.
- Write facts from this session: what happened, what was decided and why, what comes next. No padding, no praise.
- Quote real evidence (commands, results, file paths); never claim a result you did not see.
- A decision that will outlive the task (architecture, public contract, dependency choice) also goes to an ADR in the project's ADR folder; link it from the entry. The journal alone is not the record.
- Same slug on the same day: append a new section instead of overwriting.
- Valid file means frontmatter present and the three sections filled; empty sections are omitted, not filled with placeholders.
