# Trello export

Detected by board JSON (a trello.com board URL, or `idOrganization` with `lists`).

## Read
- `lists` (names and whether closed) and `cards` (name, desc, idList, due, labels, closed). Ignore actions and members' personal data beyond names.

## Map
- Open cards become records of the mapped entity. The list a card sits in suggests its state (e.g. "Doing" is in progress); ask when a list name is ambiguous.
- Archived cards and closed lists are left out unless the user asks for them.
- Keep the JSON in the exports place.
