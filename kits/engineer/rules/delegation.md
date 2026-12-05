## Delegation

- Brief every subagent with: task, files it may read, files it may write, acceptance, constraints, report folder and scope flags; require the closing status block ({{ref:cook/references/subagent-brief.md}}).
- Pass scope flags such as `--yagni` and `--tdd` down to every subagent.
- Run subagents in parallel only when their write lists do not overlap and neither depends on the other's output. Otherwise run them in order.
- Send reviewers only the spec, the diff and the changed files, never the conversation.
- Verify a subagent's claims with your own command run before reporting them as fact.
- Ask {{agent:counsel}} at hard design forks, after repeated failed attempts, or at checkpoints under `--advice`; it advises once and the caller keeps ownership of the work.
