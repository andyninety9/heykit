---
id: recap
description: Turns meeting notes or a transcript into a structured meeting record with decisions, new customer requirements, open questions and an owner-assigned action list.
when_to_use: After a customer or internal meeting, once raw notes or a transcript exist.
args: "<customer>/<opportunity> [notes path | pasted text] [--date YYYY-MM-DD]"
modes: [default]
precedes: [intake]
next:
  - skill: intake
    label: Đọc yêu cầu
---

# Recap

Output: `customers/<customer>/<opp>/meetings/<YYYY-MM-DD>-<slug>.md`.

## Steps

1. Check `ai_allowed`; stop if `false` ({{ref:intake/references/extraction.md}}).
2. Read the notes or transcript (path or pasted text). Take the date from the notes or `--date`; if neither exists, ask once.
3. Write the record with {{ref:recap/references/meeting-record.md}}.
4. Report what was captured and what needs a human: unclear owners, missing dates, new requirements to run through {{cmd:intake}}.

## Rules

- Record only what was said; mark inference as such. No invented decisions, owners or dates.
- Action items need an owner and, when stated, a due date; otherwise `owner: ?` so someone resolves it.
- Do not edit `requirements.yaml` here; surface candidate requirements and let {{cmd:intake}} add them with sources.
- Never rewrite an existing meeting file silently; if one exists for that date and slug, append a section and say so.
