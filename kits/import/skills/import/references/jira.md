# Jira export

Detected by a CSV with the columns "Issue key" and "Summary", or a Jira RSS/XML export.

## Read
- The header row and the rows you need: Issue key, Summary, Issue Type, Status, Priority, Assignee, Sprint, Epic Link or Parent, Due date, Labels.
- Count issues by type and status first; tell the user the counts before proposing records.

## Map
- Each issue the user wants to carry over becomes a record of the entity the profile maps `jira-export` to (usually a task). Put the issue key in the record's text so it can be traced back (`Imported from ABC-123`).
- Status: map Jira statuses to the entity's states only where the meaning is clear (To Do, In Progress, Done). Ask once about any other status rather than guessing.
- Epics become a grouping field or a parent link where the entity has one; otherwise mention the epic in the text.
- Keep the export file itself in the profile's place for exports; do not delete it.

## Ask
- Carry over all issues, or only open ones? Recommend open ones plus anything closed in the last sprint.
