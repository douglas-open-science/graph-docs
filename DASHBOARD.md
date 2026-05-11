---
publish: false
---

# Dashboard

Maintenance queries for the Open Neuroscience Graph. All queries use Dataview.

Classification (type, domain, scope) is expressed entirely through prefixed tags (`type/`, `domain/`, `scope/`). The standalone `type` field is retained only on MOC files to allow simple exclusion in queries.

---

## Unverified nodes

Nodes where `verified` is absent or explicitly `false`. Review against primary sources before setting `verified: true`.

```dataview
TABLE tags
FROM ""
WHERE (!verified OR verified = false) AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

## Nodes missing sources

Nodes with no `sources` field — claims in these nodes have no recorded primary source.

```dataview
TABLE tags
FROM ""
WHERE !sources AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

## Nodes missing website

```dataview
TABLE tags
FROM ""
WHERE !website AND type != "MOC" AND !contains(tags, "type/perspective")
SORT file.name ASC
```

---

## Nodes by domain

Coverage distribution across data domains.

```dataview
TABLE length(rows) AS count
FROM ""
WHERE any(tags, (t) => startswith(t, "domain/"))
FLATTEN filter(tags, (t) => startswith(t, "domain/")) AS tag
GROUP BY tag
SORT length(rows) DESC
```

---

## Nodes by type

```dataview
TABLE length(rows) AS count
FROM ""
WHERE any(tags, (t) => startswith(t, "type/")) AND !contains(tags, "type/MOC") AND !contains(tags, "type/perspective")
FLATTEN filter(tags, (t) => startswith(t, "type/") AND t != "type/MOC" AND t != "type/perspective") AS tag
GROUP BY tag
SORT length(rows) DESC
```

---

## ICM-tagged nodes

Nodes tagged `icm/uses` or `icm/participates`.

```dataview
TABLE tags
FROM #icm/uses OR #icm/participates
SORT file.name ASC
```

---

## Recently modified

```dataview
TABLE file.mtime AS modified, tags
FROM ""
WHERE type != "MOC" AND !contains(tags, "type/perspective")
SORT file.mtime DESC
LIMIT 20
```

---

## Nodes pending last_reviewed

Once `last_reviewed` is added to the template, use this query to surface nodes not reviewed in the past 12 months.

```dataview
TABLE last_reviewed, tags
FROM ""
WHERE last_reviewed AND date(last_reviewed) < date(today) - dur(365 days)
SORT last_reviewed ASC
```
