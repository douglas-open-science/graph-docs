---
publish: false
---

# Dashboard

Maintenance queries for the Open Neuroscience Graph. All queries use Dataview.

---

## Unverified nodes

Nodes where `verified` is absent or explicitly `false`. Review against primary sources before setting `verified: true`.

```dataview
TABLE type, scope, domain
FROM ""
WHERE (!verified OR verified = false) AND type != "MOC" AND type != "landscape"
SORT type ASC
```

---

## Nodes missing sources

Nodes with no `sources` field — claims in these nodes have no recorded primary source.

```dataview
TABLE type, scope
FROM ""
WHERE !sources AND type != "MOC" AND type != "landscape"
SORT file.name ASC
```

---

## Nodes missing website

```dataview
TABLE type, scope
FROM ""
WHERE !website AND type != "MOC" AND type != "landscape"
SORT file.name ASC
```

---

## Nodes by domain

Coverage distribution across data domains.

```dataview
TABLE length(rows) AS count
FROM ""
WHERE domain
FLATTEN domain
GROUP BY domain
SORT length(rows) DESC
```

---

## Nodes by type

```dataview
TABLE length(rows) AS count
FROM ""
WHERE type AND type != "MOC" AND type != "landscape"
FLATTEN type
GROUP BY type
SORT length(rows) DESC
```

---

## Nodes by scope

```dataview
TABLE length(rows) AS count
FROM ""
WHERE scope AND type != "MOC" AND type != "landscape"
GROUP BY scope
SORT length(rows) DESC
```

---

## ICM-tagged nodes

Nodes tagged `icm/uses` or `icm/participates`.

```dataview
TABLE type, scope, domain
FROM #icm/uses OR #icm/participates
SORT type ASC
```

---

## Recently modified

```dataview
TABLE file.mtime AS modified, type
FROM ""
WHERE type != "MOC" AND type != "landscape"
SORT file.mtime DESC
LIMIT 20
```

---

## Nodes pending last_reviewed

Once `last_reviewed` is added to the template, use this query to surface nodes not reviewed in the past 12 months.

```dataview
TABLE last_reviewed, type
FROM ""
WHERE last_reviewed AND date(last_reviewed) < date(today) - dur(365 days)
SORT last_reviewed ASC
```

