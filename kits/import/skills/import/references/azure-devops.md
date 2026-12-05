# Azure DevOps export

Detected by a CSV with the column "Work Item Type".

## Read
- ID, Work Item Type, Title, State, Assigned To, Iteration Path, Area Path, Parent, Tags.

## Map
- Work items become records of the entity the profile maps `azure-devops-export` to. Keep the ID in the text (`Imported from ADO #123`).
- States: New/Active/Resolved/Closed map to the entity's states only where the meaning is clear; ask about custom states.
- Epics and Features are groupings: carry them as a field or parent link, or name them in the text.
- Keep the CSV in the exports place.

## Ask
- Which iterations are still live? Recommend the current and next iteration only.
