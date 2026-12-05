# WBS spreadsheets and MS Project

Detected by a spreadsheet named like a WBS, timeline or schedule, an `.mpp` file, or Microsoft Project XML.

## Read
- Spreadsheet: read the sheet with the task rows. Find the columns for task name, owner, start, end, duration, % complete and the outline level or WBS code.
- `.mpp` is binary and cannot be read. Say so, keep the file, and ask the user to save it as XML or Excel if they want its tasks carried over.
- Project XML: read task names, dates, % complete and outline levels.

## Map
- Leaf tasks with an owner or a date become records of the entity the profile maps `wbs`/`ms-project` to; summary rows become groupings or are named in the text.
- Keep the plan file itself in the profile's place for plans; when two versions exist (e.g. "Customer Version" and "Updated"), keep both and ask which one is current.
- Dates and percentages come from the file; never fill a missing one.

## Ask
- Which file is the current plan? Recommend the most recently modified one and say why.
