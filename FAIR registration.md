Here is a self-contained **Implementation Brief** you can hand to any developer (or AI assistant) with repository access. It assumes a statically-built site (Quartz on GitLab Pages) that rebuilds on every content push.

---

# Implementation Brief: FAIR Registration for openneuroscience.org

**Goal:** Register the continuously-updating knowledge base as a Findable, citable, machine-readable resource without minting new DOIs on every edit.

---

## Phase 1 — Persistent Identifiers (Do This First)

### 1.1 Create a Zenodo Concept DOI (One-time setup)

**Important:** Zenodo has no native GitLab integration equivalent to its GitHub "flip the switch" feature. There are three viable approaches; the recommended one is described first.

#### Recommended: `deploy2zenodo` via GitLab CI/CD

`deploy2zenodo` ([https://gitlab.com/deploy2zenodo/deploy2zenodo](https://gitlab.com/deploy2zenodo/deploy2zenodo)) is a GitLab-native pipeline script that deposits to Zenodo automatically when a version tag is pushed.

**One-time setup:**

1. Log in to [https://zenodo.org](https://zenodo.org) and go to **Applications → Personal access tokens**.
2. Create a token with `deposit:write` and `deposit:actions` scopes. Copy it immediately.
3. In GitLab, go to **Settings → CI/CD → Variables** and add a variable named `DEPLOY2ZENODO_ACCESS_TOKEN` with the token as its value. Enable **Mask variable** and **Protect variable**.
4. Create a `.zenodo.json` file in the repo root with the deposit metadata (title, description, creators, licence, etc.). See the [InvenioRDM metadata schema](https://inveniordm.docs.cern.ch/reference/metadata/) for field names.
5. Add the following job to `.gitlab-ci.yml`:

```yaml
include:
  - remote: 'https://gitlab.com/deploy2zenodo/deploy2zenodo/-/releases/permalink/latest/downloads/deploy2zenodo.yaml'

deploy2zenodo:
  rules:
    - if: '$CI_COMMIT_TAG =~ /^v\d+/'  # trigger on version tags like v1.0.0
```

**First release:**

6. Create a GitLab release with tag `v1.0.0`. The pipeline runs, deposits to Zenodo, but does **not** publish automatically by default — allowing you to review and publish manually in the Zenodo interface.
7. After publishing, Zenodo mints:
    - A **Version DOI** (e.g., `10.5281/zenodo.1234568`) for this specific snapshot.
    - A **Concept DOI** (e.g., `10.5281/zenodo.1234567`) that always resolves to the latest version.
8. **Record the Concept DOI.** All citation assets below use this Concept DOI.
9. Add `zenodo_record: <record-number>` as a GitLab CI/CD variable so future tags create new *versions* of the same record rather than new deposits.

> To publish automatically on each tag (no manual review step), add `-p` to the deploy2zenodo script call. Use with care — published deposits cannot be edited or deleted.

#### Alternative A: Manual upload (simplest, adequate for quarterly releases)

1. In GitLab, create a release with a version tag (e.g., `v1.0.0`) and download the repository archive (zip).
2. Go to [https://zenodo.org/uploads/new](https://zenodo.org/uploads/new), upload the zip, fill in metadata, and publish.
3. Zenodo mints a Version DOI and Concept DOI. Record the Concept DOI.
4. For future releases: open the existing Zenodo record, click **New version**, upload the new archive.

This approach requires no CI setup and takes around five minutes per release. It is entirely adequate for a vault that releases quarterly.

#### Alternative B: Mirror to GitHub (uses Zenodo's native GitHub integration)

GitLab can mirror a repository to GitHub automatically. Once mirrored, Zenodo's native GitHub integration works as documented. This approach requires creating and maintaining a public GitHub repository solely as a Zenodo relay, which adds a dependency with no other benefit for this project. Not recommended.

---

**From this point on, all phases assume a Concept DOI has been minted.** Replace `10.5281/zenodo.XXXXXXX` throughout with the real value.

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
  "identifier": "https://doi.org/10.5281/zenodo.XXXXXXX",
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

Add the following blocks to the global HTML `<head>` template. Use your static-site generator's "last modified" date logic for dynamic values.

### 3.1 Default `<head>` additions

Every page should include:

```html
<link rel="canonical" href="https://openneuroscience.org{{ PAGE_PATH }}">
<meta name="dateModified" content="{{ PAGE_LAST_MODIFIED }}">
```

### 3.2 Site-wide Schema.org JSON-LD

Inject this on every page (usually via a base layout):

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": ["WebSite", "LearningResource"],
  "@id": "https://w3id.org/openneuroscience",
  "name": "Open Neuroscience Graph",
  "url": "https://openneuroscience.org",
  "description": "A map of the open science ecosystem for neuroscience.",
  "license": "https://creativecommons.org/licenses/by/4.0/",
  "publisher": {
    "@type": "Organization",
    "name": "Paris Brain Institute"
  },
  "dateModified": "{{ BUILD_DATE_ISO }}"
}
</script>
```

### 3.3 Per-Page Schema.org JSON-LD

Inject this on article/concept pages:

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Article",
  "@id": "https://w3id.org/openneuroscience/{{ PAGE_SLUG }}",
  "isPartOf": { "@id": "https://w3id.org/openneuroscience" },
  "headline": "{{ PAGE_TITLE }}",
  "url": "https://openneuroscience.org/{{ PAGE_SLUG }}",
  "dateModified": "{{ PAGE_LAST_MODIFIED }}",
  "license": "https://creativecommons.org/licenses/by/4.0/",
  "publisher": {
    "@type": "Organization",
    "name": "Paris Brain Institute"
  }
}
</script>
```

**Quartz-specific implementation:** Inject the JSON-LD blocks via a custom component added to `afterBody` in `quartz.layout.ts`, or by editing `Head.tsx`. The `PAGE_LAST_MODIFIED` value is available via `fileData.dates?.modified`.

**Pro tip for `dateModified`:** Query Git at build time:

```bash
git log -1 --format=%cI -- "content/{{ PAGE_SOURCE_PATH }}"
```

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

Once the above is live, submit the resource to these indexes. Use the **Concept DOI** and `https://w3id.org/openneuroscience` as the canonical persistent URLs in every form.

| Registry | Action |
|---|---|
| **FAIRsharing.org** | Create account → "Submit" → Resource type: `Knowledge Base`. Provide: name=`Open Neuroscience Graph`, URL=`https://openneuroscience.org`, PID=`https://doi.org/10.5281/zenodo.XXXXXXX`. |
| **re3data** | If the vault curates/archives research outputs, submit at [https://www.re3data.org/suggest](https://www.re3data.org/suggest). Type: `Disciplinary repository` or `Multidisciplinary database`. |
| **Wikidata** | Create new item. Add: `instance of`=`website` (Q35120); `official website`=`https://openneuroscience.org`; `source code repository`=`https://gitlab.com/icm-institute/dac/opensciencegraph`; `DOI`=`10.5281/zenodo.XXXXXXX`; `described at URL`=`https://w3id.org/openneuroscience`. |
| **Software Heritage** | Go to [https://save.softwareheritage.org](https://save.softwareheritage.org/) and archive the GitLab repository (`https://gitlab.com/icm-institute/dac/opensciencegraph`). Record the resulting SWHID. |
| **Internet Archive** | Use "Save Page Now" on `https://openneuroscience.org` and on 3–5 canonical concept pages. |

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

> **Cite this knowledge base:** _Open Neuroscience Graph_ (n.d.). [https://doi.org/10.5281/zenodo.XXXXXXX](https://doi.org/10.5281/zenodo.XXXXXXX)
> Concepts: `https://w3id.org/openneuroscience/<name>`

---

## Appendix: Quick-Reference Checklist for the Implementer

- [ ] Zenodo deposit configured (deploy2zenodo CI pipeline, or manual upload) → Concept DOI recorded
- [ ] `w3id.org/openneuroscience` namespace PR submitted and merged
- [ ] Repo root contains: `CITATION.cff`, `codemeta.json`, `LICENSE`
- [ ] Global site template contains site-wide Schema.org JSON-LD
- [ ] Article/concept template contains per-page `Article` JSON-LD with `@id` pointing to `w3id.org/openneuroscience/...`
- [ ] `<link rel="canonical">` and `<meta name="dateModified">` present on every page
- [ ] `sitemap.xml` generated with accurate `<lastmod>` (Quartz `ContentIndex` emitter)
- [ ] RSS/Atom feed live at `/index.xml` (Quartz `ContentIndex` emitter)
- [ ] `robots.txt` points to sitemap
- [ ] Submitted to: FAIRsharing, Wikidata, re3data (if applicable), Software Heritage, Internet Archive
- [ ] Release cadence documented: only GitLab releases (not commits) trigger new Version DOIs
