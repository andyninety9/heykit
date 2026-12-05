---
id: brainstorm
description: Turns a vague request into a four-field delivery contract (outcome, constraints, non-goals, acceptance) and, when a real choice exists, at most three options with their failure conditions.
when_to_use: Before planning anything multi-step or ambiguous; when the user says "I want to…" without saying what done looks like.
args: "[idea] [--ask]"
modes: [default, ask]
suggested_alias: bs
precedes: [plan]
next:
  - skill: plan
    label: Lên plan
---

# Brainstorm

Goal: the user accepts a delivery contract. Nothing is built here.

## Route

| Situation | Do |
| --- | --- |
| Request is clear enough to fill the four fields from the repo | Scout first ({{cmd:scout}}), draft the contract, show it |
| Answer changes the result, a safety boundary or a public contract and cannot be found in the repo | Ask one question at a time (`--ask` forces this for every open field) |
| Two or more genuinely different designs exist | Add up to 3 options: key assumption + first failure condition each |
| User already gave a contract | Restate it in one line, do not re-ask |

Contract format, option format and the questioning rules: {{ref:brainstorm/references/delivery-contract.md}}.

## Rules

- Scout before asking. Never ask what `git log`, the code or the docs can answer.
- No field may be filled with "N/A" or filler. If a field is truly empty, ask or say what is unknown.
- Deliver the full scope the user asked for. Do not trim features; cut scope only under `--yagni`.
- End by stating the contract and asking for acceptance. After acceptance suggest {{cmd:plan}} with the contract pasted as its input.
