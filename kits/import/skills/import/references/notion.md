# Notion export

Detected by page and folder names ending in a 32-character id.

## Read
- Page titles from file names (drop the id suffix). Read only the pages whose role is unclear from the title.
- Database exports appear as CSV next to a folder of pages; read their header first.

## Map
- Meeting pages go to the profile's meetings place, renamed by its `naming` (date and slug); the id suffix is dropped from the new name.
- Specs, briefs and plans go where the profile maps those kinds; database rows can become records of the mapped entity.
- Attachments stay beside the page they belong to.

## Ask
- Which top-level pages belong to this project? A Notion export often holds a whole workspace.
