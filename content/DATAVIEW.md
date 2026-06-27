# Dataview

Dataview is an Obsidian community plugin that lets you query the vault as a database. This permits filtering, sorting, and grouping notes by their frontmatter fields and tags. This file documents how to use it with the Open Neuroscience vault and provides maintenance queries for keeping the vault accurate.

> **Note**: Dataview queries only run inside Obsidian. They do not render on the published site at [www.openneuroscience.org](https://www.openneuroscience.org). Quartz does not execute Dataview. This file is for offline use in Obsidian only.

---

## Setup

1. In Obsidian, open **Settings → Community plugins → Browse**
2. Search for **Dataview** and install it
3. Enable it under **Settings → Community plugins → Installed plugins**

Queries render in **Reading Mode** and **Live Preview**. In Source Mode you will see the raw code block. To switch: click the book icon in the top-right corner of any note, or use `Cmd/Ctrl+E`.

---

## Query syntax

Dataview queries are written in fenced code blocks labelled `dataview`. The basic structure is:

```
TABLE <fields>
FROM <source>
WHERE <conditions>
SORT <field> ASC/DESC
LIMIT <n>
```

### Sources

| Source | Returns |
|---|---|
| `FROM ""` | All files in the vault |
| `FROM "content/Actors"` | All files in the `content/Actors/` directory |
| `FROM "content/Governance" OR "content/Standards"` | Files in either directory |
| `FROM #icm/uses` | Files tagged `icm/uses` |
| `FROM #type/repository` | Files tagged `type/repository` |

Note: the Obsidian vault is rooted at the repository root (`.obsidian` sits beside `content/`), so directory sources must be prefixed with `content/`. `FROM "Actors"` matches nothing; `FROM "content/Actors"` is correct.

### Fields available in this vault

Every node exposes these frontmatter fields to Dataview:

| Field | Type | Notes |
|---|---|---|
| `file.name` | string | Filename without extension |
| `file.mtime` | date | Last modified time |
| `file.outlinks` | list | All wikilinks in the file |
| `tags` | list | All tags, e.g. `["type/repository", "domain/neuroimaging"]` |
| `verified` | boolean | `true` / `false` / absent |
| `last_reviewed` | date | ISO date of last fact-check pass |
| `status` | string | `active` / `completed` / `legacy` / `proposed`. `active` = ongoing; `completed` = a time-boxed programme or project that ran its course and ended (not superseded); `legacy` = superseded or deprecated by a current replacement; `proposed` = announced but not yet operational. |
| `website` | string | Primary URL |
| `founded` | number | Year as integer |
| `parent_org` | string | Parent organisation |

### Useful expressions

Filter by tag prefix:
```
WHERE any(tags, (t) => startswith(t, "domain/"))
```

Extract matching tags (for grouping):
```
FLATTEN filter(tags, (t) => startswith(t, "type/")) AS tag
GROUP BY tag
```

Exclude MOC and perspective files:
```
WHERE type != "MOC" AND !contains(tags, "type/perspective")
```

Check if a field is absent:
```
WHERE !website
```

Date arithmetic (nodes not reviewed in 12 months):
```
WHERE last_reviewed AND date(last_reviewed) < date(today) - dur(365 days)
```

---


## Adapting queries

To run a query for a specific directory, change `FROM ""` to `FROM "Platforms"` (or whichever directory). To filter by tag, use `FROM #domain/neuroimaging`. To add a field to the output table, add it to the `TABLE` line. To change sort order, swap `ASC` for `DESC`.

---

## temp

```dataview
TABLE file.folder
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE econtains(file.lists.section, "Connections") = false AND type != "MOC"
```

## Node count

Run this query to get the current total of entity nodes before updating the number in `index.md`. It counts all files in the four entity directories and excludes MOC files (prefixed `_`), the node template, and any file tagged `type/MOC` or `type/perspective`.

```dataview
TABLE WITHOUT ID length(rows) AS "Entity nodes"
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE !startswith(file.name, "_")
  AND !contains(tags, "type/MOC")
  AND !contains(tags, "type/perspective")
  AND file.name != "node-template"
FLATTEN 1 AS rows
GROUP BY true
```

---

## Maintenance queries

### Unverified nodes

Nodes where `verified` is absent or `false`. Review against primary sources before setting `verified: true`.

```dataview
TABLE tags, last_reviewed
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE (!verified OR verified = false) AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

### Verified nodes missing a review date

Nodes where `verified: true` but `last_reviewed` is absent. The template ties the two together, so a verified node should always carry the date it was last checked against primary sources. This query catches the gap the two queries either side of it miss: the unverified query above only returns `verified: false` or absent, and the twelve-month query below only looks at nodes that already have a date, so a verified node with no date at all falls through both. Backfill the date after re-reading each node (see the `L` backfill item in `TODO.md` for the risk-triaged approach).

```dataview
TABLE tags
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE verified = true AND !last_reviewed AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

### Nodes missing a website

```dataview
TABLE tags
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE !website AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

### Nodes not reviewed in 12 months

Nodes with a `last_reviewed` date older than one year. Nodes without `last_reviewed` at all are surfaced by the "Verified nodes missing a review date" query above.

```dataview
TABLE last_reviewed, tags
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE last_reviewed AND date(last_reviewed) < date(today) - dur(365 days)
SORT last_reviewed ASC
```

---

### Isolated nodes (no outgoing links)

Nodes with no wikilinks — likely missing a `## Connections` section or not yet integrated into the graph.

```dataview
TABLE tags
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE length(file.outlinks) = 0 AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

### Nodes by domain

Coverage distribution across data domains.

```dataview
TABLE length(rows) AS count
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE any(tags, (t) => startswith(t, "domain/"))
FLATTEN filter(tags, (t) => startswith(t, "domain/")) AS tag
GROUP BY tag
SORT length(rows) DESC
```

---

### Nodes by type

```dataview
TABLE length(rows) AS count
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE any(tags, (t) => startswith(t, "type/")) AND !contains(tags, "type/MOC") AND !contains(tags, "type/perspective")
FLATTEN filter(tags, (t) => startswith(t, "type/") AND t != "type/MOC" AND t != "type/perspective") AS tag
GROUP BY tag
SORT length(rows) DESC
```

---

### Type mismatch in Governance

Governance nodes carrying a type that belongs in a different directory (`type/consortium`, `type/institute`, `type/biobank`, `type/facility`, `type/tool`, `type/repository`). These nodes should either be retyped or moved.

```dataview
TABLE tags
FROM "content/Governance"
WHERE any(tags, (t) => contains(["type/consortium", "type/institute", "type/biobank", "type/facility", "type/tool", "type/repository"], t))
  AND !contains(tags, "type/MOC")
  AND !startswith(file.name, "_")
SORT file.name ASC
```

---

### ICM-tagged nodes

Nodes tagged `icm/uses` or `icm/participates`.

```dataview
TABLE tags
FROM #icm/uses OR #icm/participates
SORT file.name ASC
```

---

### Recently modified

```dataview
TABLE file.mtime AS modified, tags
FROM "content/Actors" OR "content/Standards" OR "content/Resources" OR "content/Governance"
WHERE type != "MOC" AND !contains(tags, "type/perspective")
SORT file.mtime DESC
LIMIT 20
```
