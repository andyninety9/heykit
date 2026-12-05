## Presales

Each sales opportunity is a project folder: `customers/<customer>/<opportunity>/`.

```text
customers/<customer>/customer.yaml                     # name, industry, notes
customers/<customer>/<opp>/opportunity.yaml            # name, customer, stage, value, due, contact, ai_allowed
customers/<customer>/<opp>/requirements.yaml           # id, text, source, mandatory, met_in
customers/<customer>/<opp>/meetings/<date>-<slug>.md   # frontmatter: date, attendees; notes + todo list
customers/<customer>/<opp>/artifacts/<type>/<name>/    # current.<ext>, meta.yaml, versions/vX.Y.<ext>
```

Rules:

- **Customer data is protected.** Before reading any document of an opportunity, check `ai_allowed` in its `opportunity.yaml`. If it is `false`, do not read, summarise or quote its documents; say the opportunity is closed to AI and stop.
- **Frozen versions are immutable.** Never edit, overwrite or delete anything under `versions/`. Work only on `current.*`. Creating a new version (freeze) and marking a version `sent` or `signed` are done by the user in the workspace; you never do either, and you never write "sent" anywhere yourself.
- **Evidence for every claim.** Requirements cite their source (document and page or section); numbers in estimates and proposals trace to an assumption or a source. Mark unknowns as open questions instead of inventing them.
- **Requirements are stable.** Keep existing ids (`R-01`, `R-02`, ...); append new ones; never renumber.
- **Consistency matters more than polish.** Scope, prices, dates and names must agree across proposal, estimate, architecture and SOW.
- Write in the language of the customer's documents unless asked otherwise. Keep an internal-only section out of any customer-facing file.
- Do not assume a stage change, a win or a loss; stages are set by the user.
