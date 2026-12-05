---
id: import
description: Reads a project folder not yet in HeyKit's shape, talks it through with the user one question at a time, and proposes one undoable reorganisation into the kits' folders and records.
when_to_use: When a project opened in HeyKit still has the layout of another tool (Jira, Azure DevOps, Trello, Notion, Confluence, a WBS spreadsheet, MS Project, loose Office files, another AI tool's setup) and the user wants it in HeyKit's shape.
args: "[folder inside the project]"
modes: [default]
---

# Import

Output: one proposal (`propose_changes`) the user approves or rejects, and a short summary. Nothing in the project changes before the user approves, and the whole import can be undone afterwards.

## Steps

1. **Scan.** Call `scan_project`. Note the sources found and their reasons, the code folders, duplicates, secret files and the import profile of each enabled kit (`profiles`).
2. **Consent.** Tell the user in two or three lines what you found (counts by source, code folders, duplicates) and what you are about to read. Ask before reading documents. If the user names folders to leave alone, keep them out of everything that follows.
3. **Read and map.** For each source, follow its reference page below. Read with `read_document`, at most what you need to decide where each file goes and which records to create. Map every source to the profile's `map` entries: a `place` is a target folder, an `entity` is a record to create.
4. **Brainstorm.** Ask the user one question at a time, each with your recommended answer, only where the answer changes the proposal: which customer or project a folder belongs to, which of two duplicates is current, whether an old plan is still live, how to name things. Stop asking when the remaining choices have a sensible default; state those defaults in the proposal.
5. **One proposal.** Call `propose_changes` once with everything: `mkdir`, `move`/`copy`, `write` for new text files, and `create` for records. Give `why`, `evidence` (the files and facts each decision rests on) and `guard` (what the import will not touch: code folders, secret files, the folders the user excluded).
6. **Summary.** Tell the user what the proposal does, what it leaves, the defaults you chose, and that approving it can be undone in one step. Suggest the kit's next command for the new records.

## Sources

- Jira: {{ref:import/references/jira.md}}
- Azure DevOps: {{ref:import/references/azure-devops.md}}
- Trello: {{ref:import/references/trello.md}}
- Notion: {{ref:import/references/notion.md}}
- Confluence: {{ref:import/references/confluence.md}}
- WBS spreadsheets and MS Project: {{ref:import/references/plans.md}}
- Folders of Office documents and PDFs: {{ref:import/references/office.md}}
- Another AI tool's setup: {{ref:import/references/ai-tools.md}}
- Code folders and repositories: {{ref:import/references/code.md}}
- Anything else: {{ref:import/references/generic.md}}

## Rules

- You read and propose. You never write, move or delete a file yourself, and you never run shell commands to do it.
- Code is context only. Read a repository's README, manifests and docs to understand the project; propose no file operation inside a code folder or a git repository. Code changes are for later, when the user asks for them.
- Never read, quote or move a secret file (keys, credentials, `.env`); list it in `guard` and tell the user it was left in place.
- Nothing is overwritten or deleted. Duplicates stay; say which copy you consider current and let the user remove the other later.
- In a synced folder (OneDrive, SharePoint, Google Drive, Dropbox, iCloud, Box) moves become copies; tell the user the originals stay.
- If an opportunity or record already says `ai_allowed: false`, do not read its documents; leave its files where they are.
- Every record you create cites the file it came from. Unknown values stay empty or become open questions; do not invent dates, owners, prices or statuses.
- Keep the project's existing HeyKit records and ids; add to them, never renumber.
- Write to the user in their language; keep file and folder names as the kit's profile asks (`naming`).
