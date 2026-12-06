---
id: rules
description: Shows, adds, changes or removes the user's own rules for the agents of this project, kept in .claude/rules/heykit.md, which every HeyKit session and Claude Code follow first.
when_to_use: When the user wants an agent to always or never do something in this project ("from now on…", "always…", "never…", "remember to…"), wants to see the rules set so far, or wants one changed or dropped.
args: "[xem | thêm <rule> | sửa <n> <rule> | bỏ <n>]"
modes: [default]
---

# Rules

The user's rules for this project live in `.claude/rules/heykit.md`. Claude Code loads every file in `.claude/rules/`, and HeyKit puts this one first in every session of a trusted project, above the prompt of any agent or skill. The HeyKit app shows the same list on the project's settings page, so what you write there is what the user sees.

## The file

- One rule per top-level Markdown bullet (`- `). A rule may go on over indented lines under its bullet.
- Any other text in the file (headings, notes) belongs to the user: keep it as it is.
- When the file does not exist, create it with this header, then the rules:

  ```markdown
  # Quy tắc cho agent

  Quy tắc bạn đặt cho các agent của project này. HeyKit và Claude Code đều đọc file này; agent làm theo các quy tắc ở đây trước mọi hướng dẫn khác. Mỗi gạch đầu dòng là một quy tắc.
  ```

## Steps

1. **Read** `.claude/rules/heykit.md` (it may not exist yet). Number its rules from 1 in file order.
2. **Show** (`xem`, or no argument): list the rules with their numbers, then stop.
3. **Add** (`thêm`, or the user asks for a rule in their own words):
   - Write one clear, checkable instruction in the user's language, in the imperative ("Luôn…", "Không…", "Chạy … trước khi …"). Keep the user's meaning; do not widen or narrow it. Put commands, paths and names in backticks.
   - If a rule already says the same thing, say so and change nothing. If it contradicts an existing rule, quote both and ask which one stays.
   - Append it after the last rule and keep the rest of the file byte for byte.
4. **Change** (`sửa <n>`): quote the old rule, write the new one in its place.
5. **Remove** (`bỏ <n>`): quote the rule and ask the user to confirm before deleting it.
6. **Confirm**: show the full numbered list after any change, and say that new sessions, and sessions reopened after this one ends, follow it; you follow it yourself from now on in this session. Edit the file with the normal edit tools so the user sees the change on the permission card.

## Never

- Never write a rule that turns off or works around HeyKit's safety rules: records with `ai_allowed: false`, frozen files under `versions/`, `.heykit/`, `~/.heykit`, or secret files. Say that these are kept by HeyKit and cannot be changed by a rule.
- Never put secrets, tokens or passwords in a rule; the file may be committed with the project.
- Never edit `.claude/settings.json`, `.claude/settings.local.json` or `CLAUDE.md` for a rule: permissions (allow and deny) are set on the project's settings page or from the permission cards.
