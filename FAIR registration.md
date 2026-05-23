Here is a self-contained **Implementation Brief** you can hand to any developer (or AI assistant) with repository access. It assumes a statically-built site (Quartz on GitLab Pages) that rebuilds on every content push.

## Connections
- registeredIn: [[Zenodo]]
- registeredIn: [[bio.tools]]
- registeredIn: [[FAIRsharing]]
- registeredIn: [[re3data]] (optional)

---

# Registered Identifiers

| Identifier | Value | Status |
|---|---|---|
| Live site | https://openneuroscience.org | ✅ |
| GitLab repository | https://gitlab.com/icm-institute/dac/opensciencegraph | ✅ |
| Zenodo Concept DOI | https://doi.org/10.5281/zenodo.20181900 | ✅ |
| bio.tools | https://bio.tools/open_neuroscience_graph (`biotools:open_neuroscience_graph`) | ✅ |
| Software Heritage | `swh:1:rev:5c2132d375da2233e60b5345dd6da92bab807af9` | ✅ |
| w3id | https://w3id.org/openneuroscience/graph | ✅ |
| FAIRsharing | — | ⏳ to do |
| Wikidata | — | ⏳ to do |
| re3data | — | ⏳ optional |
| Internet Archive | — | ⏳ to do |

---

# Implementation Brief: FAIR Registration for openneuroscience.org

**Goal:** Register the continuously-updating knowledge base as a Findable, citable, machine-readable resource without minting new DOIs on every edit.

---

## Phase 1 — Persistent Identifiers (Do This First)

### 1.1 Zenodo Concept DOI

The DOI was minted via manual upload. For each quarterly release:

1. In GitLab, create a release with a version tag (e.g., `v2026.3.0`) and download the repository archive (zip).
2. Go to [https://zenodo.org/uploads](https://zenodo.org/uploads), open the existing record, click **New version**, upload the new zip, and publish.
3. Zenodo mints a new **Version DOI** for this snapshot. The **Concept DOI** (`https://doi.org/10.5281/zenodo.20181900`) stays the same and always resolves to the latest version.

The manual upload takes around five minutes and is entirely adequate for a quarterly release cadence.

> **Note:** A GitLab CI/CD pipeline approach (`deploy2zenodo`) exists if automation becomes desirable in future. See the original brief in git history for setup instructions.

---

**From this point on, all phases assume a Concept DOI has been minted.** Replace `10.5281/zenodo.20181900` throughout with the real value.

_(Release cadence: create a new GitLab release only quarterly or at major milestones. The Concept DOI never changes; only the Version DOI increments.)_

---

### 1.2 Reserve a w3id.org Namespace (One-time setup)

This gives every concept a persistent URI that survives domain changes.

1. Fork [https://github.com/perma-id/w3id.org](https://github.com/perma-id/w3id.org). _(Note: w3id.org itself is hosted on GitHub — this step uses GitHub regardless of where the vault lives.)_
2. Create a directory named `openneuroscience/`.
3. Add the following files:

**`openneuroscience/.htaccess`**

```apache
Options +FollowSymLinks
RewriteEngine on

# Root / homepage
RewriteRule ^$ https://openneuroscience.org/ [R=302,L]

# Generic catch-all for knowledge-base concepts
# Maps https://w3id.org/openneuroscience/BIDS → https://openneuroscience.org/Standards/BIDS
RewriteRule ^(.+)$ https://openneuroscience.org/$1 [R=302,L]
```

**`openneuroscience/README.md`**

```markdown
# openneuroscience.org
Persistent identifiers for the Open Neuroscience Graph knowledge base.
Maintainer: [Your Name] <your@email.com>
```

4. Submit a Pull Request to `perma-id/w3id.org`. Once merged, `https://w3id.org/openneuroscience/<any-path>` is a persistent URI.

---

## Phase 2 — Repository Metadata Files

Create these three files in the **repo root**. They require no build pipeline.

### 2.1 `CITATION.cff`

```yaml
cff-version: 1.2.0
message: "If you use or refer to this knowledge base, please cite it as below."
type: dataset
title: "Open Neuroscience Graph"
abstract: "A map of the open science ecosystem for neuroscience."
authors:
  - name: "Open Neuroscience Graph Contributors"
url: "https://openneuroscience.org"
repository-code: "https://gitlab.com/icm-institute/dac/opensciencegraph"
license: CC-BY-4.0
version: 1.0.0
date-released: 2024-05-20
identifiers:
  - type: doi
    value: 10.5281/zenodo.XXXXXXX
    description: "Concept DOI for the Open Neuroscience Graph"
```

_(Replace `XXXXXXX` with the real Zenodo Concept DOI and update `date-released` as needed.)_

### 2.2 `codemeta.json`

```json
{
  "@context": "https://doi.org/10.5063/schema/codemeta-2.0",
  "@type": "WebSite",
  "name": "Open Neuroscience Graph",
  "description": "A map of the open science ecosystem for neuroscience.",
  "url": "https://openneuroscience.org",
  "codeRepository": "https://gitlab.com/icm-institute/dac/opensciencegraph",
  "license": "https://creativecommons.org/licenses/by/4.0/",
  "identifier": "https://doi.org/10.5281/zenodo.20181900",
  "author": {
    "@type": "Organization",
    "name": "Open Neuroscience Graph Contributors"
  }
}
```

### 2.3 `LICENSE`

Add a `LICENSE` file for the **content** (CC-BY-4.0 is standard for open knowledge bases). If the site generator/build scripts are a separate codebase, you may dual-license (e.g., CC-BY-4.0 for content, MIT for code). State this clearly in the README.

---

## Phase 3 — Website Template Injection

All three items in this phase are implemented as a single custom Quartz component plus one static file. No generic template placeholders are used — the component reads Quartz's build-time data directly.

### 3.1 What Quartz already provides

Quartz's `Head.tsx` already emits a `<link rel="canonical">` on every page. No custom code is needed for this. `dateModified` metadata is available via `fileData.dates?.modified`, populated from Git commit history because `quartz.config.ts` sets `CreatedModifiedDate` with `priority: ["frontmatter", "git", "filesystem"]`.

### 3.2 `SchemaOrg.tsx` component

**File:** `quartz/components/SchemaOrg.tsx`  
**Registered in:** `quartz.layout.ts` → `sharedPageComponents.afterBody`

This component injects a `<script type="application/ld+json">` block into every page at build time. JSON-LD in `<body>` is valid HTML and is processed by Google and other crawlers. Each page's static HTML file has the correct block.

- **MOC pages** (`frontmatter.type === "MOC"`) receive a `WebSite / LearningResource` block describing the knowledge base as a whole.
- **All other pages** receive an `Article` block with a w3id.org persistent `@id` for that specific concept node.

The `@id` for a concept node is `https://w3id.org/openneuroscience/{slug}`, where `slug` is the Quartz slug (e.g. `Standards/BIDS`). The w3id.org `.htaccess` rule `RewriteRule ^(.+)$ https://openneuroscience.org/$1` maps this to the correct live URL.

The component is already created at `quartz/components/SchemaOrg.tsx` and registered in the layout.

### 3.3 `robots.txt`

Placed at `quartz/static/robots.txt`. Quartz copies everything in `quartz/static/` to the root of the build output, so this file is served at `https://openneuroscience.org/robots.txt`.

The file is already created at `quartz/static/robots.txt`.

---

## Phase 4 — Machine-Readable Discovery Feeds

### 4.1 `sitemap.xml`

Quartz generates a sitemap automatically via the `ContentIndex` emitter (`enableSiteMap: true` in `quartz.config.ts`). Verify `<lastmod>` values are populated.

### 4.2 RSS / Atom Feed

Quartz generates an RSS feed automatically via the `ContentIndex` emitter (`enableRSS: true`). The feed is live at `/index.xml`. Verify it is accessible and submit the URL to registries.

### 4.3 `robots.txt`

```
User-agent: *
Allow: /

Sitemap: https://openneuroscience.org/sitemap.xml
```

---

## Phase 5 — External Registry Submissions

Once the above is live, submit the resource to these indexes. Each registry has a different expectation: use `https://openneuroscience.org` in **URL / website fields** (the live resource), the **Zenodo Concept DOI** in **PID / identifier fields**, and `https://w3id.org/openneuroscience` only where a persistent namespace URI is explicitly requested (e.g. Wikidata's `described at URL`).

| Registry              | Action                                                                                                                                                                                                                                                                                |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **FAIRsharing.org**   | Create account → "Submit" → Resource type: `Knowledge Base`. Provide: name=`Open Neuroscience Graph`, URL=`https://openneuroscience.org`, PID=`https://doi.org/10.5281/zenodo.20181900`.                                                                                              |
| **bio.tools**         | Register at [https://bio.tools](https://bio.tools). Resource type: `Database`. Homepage URL: `https://openneuroscience.org`. Add DOI as publication. Note: bio.tools targets bioinformatics tools; select type carefully (Database or Bioinformatics portal). |
| **re3data**           | If the vault curates/archives research outputs, submit at [https://www.re3data.org/suggest](https://www.re3data.org/suggest). Type: `Disciplinary repository` or `Multidisciplinary database`.                                                                                        |
| **Wikidata**          | Create new item. Add: `instance of`=`website` (Q35120); `official website`=`https://openneuroscience.org`; `source code repository`=`https://gitlab.com/icm-institute/dac/opensciencegraph`; `DOI`=`10.5281/zenodo.20181900`; `described at URL`=`https://w3id.org/openneuroscience`. |
| **Software Heritage** | Go to [https://save.softwareheritage.org](https://save.softwareheritage.org/) and archive the GitLab repository (`https://gitlab.com/icm-institute/dac/opensciencegraph`). Record the resulting SWHID.                                                                                |
| **Internet Archive**  | Use "Save Page Now" on `https://openneuroscience.org` and on 3–5 canonical concept pages.                                                                                                                                                                                             |

---

## Phase 6 — Ongoing Update Workflow

Because the site evolves continuously, **do not mint new DOIs on every rebuild**. Instead:

| Trigger | Action |
|---|---|
| **Daily/weekly content push** | Rebuild and deploy. `dateModified`, RSS `<updated>`, and sitemap `lastmod` update automatically. Concept DOI stays the same. |
| **Quarterly (or major restructuring)** | Create a GitLab release (e.g., `v2024.2.0`). Zenodo creates a new **Version DOI** (automatically via deploy2zenodo, or manually). The **Concept DOI** resolves to the latest version. |
| **W3id redirects** | If you ever move a section, edit the `w3id.org/openneuroscience/.htaccess` PR. The w3id URI remains the persistent `@id` for each concept. |
| **Registries** | Log in to FAIRsharing and Zenodo once per year to update the description if the scope has significantly changed. |

### Footer / Citation Widget

Add a small snippet to the site footer:

> **Cite this knowledge base:** _Open Neuroscience Graph_ (n.d.). [https://doi.org/10.5281/zenodo.20181900](https://doi.org/10.5281/zenodo.20181900)
> Concepts: `https://w3id.org/openneuroscience/<name>`

---

## Appendix: Quick-Reference Checklist

- [x] Zenodo deposit done (manual upload) → Concept DOI `https://doi.org/10.5281/zenodo.20181900`
- [x] `CITATION.cff`, `codemeta.json`, `LICENSE` present in repo root
- [x] Schema.org JSON-LD component (`SchemaOrg.tsx`) implemented and registered in `afterBody`
- [x] `robots.txt` present at `quartz/static/robots.txt`
- [x] Software Heritage archived → `swh:1:rev:5c2132d375da2233e60b5345dd6da92bab807af9`
- [x] bio.tools registered → `biotools:open_neuroscience_graph`
- [x] `w3id.org/openneuroscience` namespace PR submitted and merged
- [x] FAIRsharing submitted
- [ ] Wikidata item created
- [ ] Internet Archive saved
- [ ] re3data submitted (optional)
- [ ] `sitemap.xml` verified with accurate `<lastmod>` (Quartz `ContentIndex` emitter)
- [ ] RSS/Atom feed verified at `/index.xml`
- [ ] Release cadence in practice: create a new GitLab release quarterly; upload zip to Zenodo as new version
