Here is a self-contained **Implementation Brief** you can hand to any developer (or AI assistant) with repository access. It assumes a statically-built site (e.g., Jekyll, Hugo, Astro, 11ty, Docusaurus, MkDocs, or plain HTML) that rebuilds on every content push.

---

# Implementation Brief: FAIR Registration for OpenScience.org

**Goal:** Register the continuously-updating knowledge base as a Findable, citable, machine-readable resource without minting new DOIs on every edit.

---

## Phase 1 — Persistent Identifiers (Do This First)

### 1.1 Create a Zenodo Concept DOI (One-time setup)

1. Go to [https://zenodo.org/account/settings/github/](https://zenodo.org/account/settings/github/).
2. Flip the repository switch for `openscience.org` (or whatever the repo is named).
3. In GitHub, create a **Release** (e.g., `v1.0.0`). Tag message: “Initial public snapshot.”
4. Wait 10–15 min. Zenodo will mint:
    - A **Version DOI** (e.g., `10.5281/zenodo.1234568`) for this specific snapshot.
    - A **Concept DOI** (e.g., `10.5281/zenodo.1234567`) that always resolves to the latest version.
5. **Record the Concept DOI.** Every citation asset below will use this Concept DOI.
6. _(Future releases: cut a new GitHub Release only quarterly or at major milestones. The Concept DOI never changes; only the Version DOI increments.)_

### 1.2 Reserve a w3id.org Namespace (One-time setup)

This gives every concept a persistent URI that survives domain changes.

1. Fork [https://github.com/perma-id/w3id.org](https://github.com/perma-id/w3id.org).
2. Create a directory named `openscience/`.
3. Add the following files:

**`openscience/.htaccess`**

apache

Copy code

`Options +FollowSymLinks RewriteEngine on  # Root / homepage RewriteRule ^$ https://openscience.org/ [R=302,L]  # Generic catch-all for knowledge-base concepts # Maps https://w3id.org/openscience/preregistration → https://openscience.org/vault/preregistration RewriteRule ^(.+)$ https://openscience.org/vault/$1 [R=302,L]`

**`openscience/README.md`**

markdown

Copy code

`# OpenScience.org Persistent identifiers for the OpenScience.org knowledge base. Maintainer: [Your Name] <your@email.com>`

4. Submit a Pull Request to `perma-id/w3id.org`. Once merged, `https://w3id.org/openscience/<any-path>` is a persistent URI.

---

## Phase 2 — Repository Metadata Files

Create these three files in the **repo root**. They require no build pipeline.

### 2.1 `CITATION.cff`

yaml

Copy code

`cff-version: 1.2.0 message: "If you use or refer to this knowledge base, please cite it as below." type: dataset title: "OpenScience.org" abstract: "An open knowledge base for reproducible research practices." authors:   - name: "OpenScience.org Contributors" url: "https://openscience.org" repository-code: "https://github.com/USERNAME/REPO" license: CC-BY-4.0 version: 1.0.0 date-released: 2024-05-20 identifiers:   - type: doi     value: 10.5281/zenodo.XXXXXXX     description: "Concept DOI for the OpenScience.org knowledge base"`

_(Replace `XXXXXXX` with the real Zenodo Concept DOI and update `date-released` as needed.)_

### 2.2 `codemeta.json`

json

Copy code

`{   "@context": "https://doi.org/10.5063/schema/codemeta-2.0",   "@type": "WebSite",   "name": "OpenScience.org",   "description": "An open knowledge base for reproducible research practices.",   "url": "https://openscience.org",   "codeRepository": "https://github.com/USERNAME/REPO",   "license": "https://creativecommons.org/licenses/by/4.0/",   "identifier": "https://doi.org/10.5281/zenodo.XXXXXXX",   "author": {     "@type": "Organization",     "name": "OpenScience.org Contributors"   } }`

### 2.3 `LICENSE`

Add a `LICENSE` file for the **content** (CC-BY-4.0 is standard for open knowledge bases). If the site generator/build scripts are a separate codebase, you may dual-license (e.g., CC-BY-4.0 for content, MIT for code). State this clearly in the README.

---

## Phase 3 — Website Template Injection

Add the following blocks to the global HTML `<head>` template. Use your static-site generator’s “last modified” date logic for dynamic values.

### 3.1 Default `<head>` additions

Every page should include:

html

Copy code

`<link rel="canonical" href="https://openscience.org{{ PAGE_PATH }}"> <meta name="dateModified" content="{{ PAGE_LAST_MODIFIED }}">`

### 3.2 Site-wide Schema.org JSON-LD

Inject this on every page (usually via a base layout):

html

Copy code

`<script type="application/ld+json"> {   "@context": "https://schema.org",   "@type": ["WebSite", "LearningResource"],   "@id": "https://w3id.org/openscience",   "name": "OpenScience.org",   "url": "https://openscience.org",   "description": "An open knowledge base for reproducible research practices.",   "license": "https://creativecommons.org/licenses/by/4.0/",   "publisher": {     "@type": "Organization",     "name": "OpenScience.org"   },   "dateModified": "{{ BUILD_DATE_ISO }}" } </script>`

### 3.3 Per-Page Schema.org JSON-LD

Inject this on article/concept pages:

html

Copy code

`<script type="application/ld+json"> {   "@context": "https://schema.org",   "@type": "Article",   "@id": "https://w3id.org/openscience/{{ PAGE_SLUG }}",   "isPartOf": { "@id": "https://w3id.org/openscience" },   "headline": "{{ PAGE_TITLE }}",   "url": "https://openscience.org/vault/{{ PAGE_SLUG }}",   "dateModified": "{{ PAGE_LAST_MODIFIED }}",   "license": "https://creativecommons.org/licenses/by/4.0/",   "publisher": {     "@type": "Organization",     "name": "OpenScience.org"   } } </script>`

**SSG-specific template locations**

- **Jekyll:** `_includes/head.html`
- **Hugo:** `layouts/partials/head.html`
- **Astro:** `src/components/BaseHead.astro`
- **Docusaurus:** Swizzle `DocItem/Layout` or use a custom client module injecting `<script>` tags.
- **11ty:** `_includes/layouts/base.njk` (or equivalent)
- **MkDocs:** `overrides/main.html`
- **Plain HTML:** Add to a build-time template preprocessor.

**Pro tip for `dateModified`:** Query Git at build time:

bash

Copy code

`# Example shell command to get a file's last commit date git log -1 --format=%cI -- "content/pages/{{ PAGE_SOURCE_PATH }}"`

Integrate this into your build script (e.g., in an 11ty data file, a Hugo front-matter processor, or an Astro `getStaticPaths` helper).

---

## Phase 4 — Machine-Readable Discovery Feeds

### 4.1 `sitemap.xml`

Ensure your generator produces a sitemap with `<lastmod>` values. If you are doing this manually:

xml

Copy code

`<?xml version="1.0" encoding="UTF-8"?> <urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">   <url>     <loc>https://openscience.org/</loc>     <lastmod>{{ SITE_BUILD_DATE }}</lastmod>   </url>   <!-- Repeat for every concept page -->   <url>     <loc>https://openscience.org/vault/{{ PAGE_SLUG }}</loc>     <lastmod>{{ PAGE_LAST_MODIFIED }}</lastmod>   </url> </urlset>`

### 4.2 RSS / Atom Feed

A knowledge base **must** have a feed. Most SSGs provide plugins:

- **Jekyll:** `jekyll-feed`
- **Hugo:** Built-in `_default/rss.xml` template
- **Astro:** `@astrojs/rss`
- **Docusaurus:** Blog plugin (can be repurposed as a changelog feed) or custom plugin

If custom:

xml

Copy code

`<feed xmlns="http://www.w3.org/2005/Atom">   <title>OpenScience.org Updates</title>   <link href="https://openscience.org/feed.xml" rel="self"/>   <updated>{{ BUILD_DATE_ISO }}</updated>   <id>https://w3id.org/openscience</id>   <!-- entry for each recently modified page --> </feed>`

### 4.3 `robots.txt`

makefile

Copy code

`User-agent: * Allow: /  Sitemap: https://openscience.org/sitemap.xml`

---

## Phase 5 — External Registry Submissions

Once the above is live, submit the resource to these indexes. Use the **Concept DOI** and `https://w3id.org/openscience` as the canonical persistent URLs in every form.

|Registry|Action|
|---|---|
|**FAIRsharing.org**|Create account → “Submit” → Resource type: `Database` or `Knowledge Base`. Provide: name=`OpenScience.org`, URL=`https://openscience.org`, PID=`https://doi.org/10.5281/zenodo.XXXXXXX`.|
|**re3data**|If the vault curates/archives research outputs, submit at [https://www.re3data.org/suggest](https://www.re3data.org/suggest). Type: `Disciplinary repository` or `Multidisciplinary database`.|
|**Wikidata**|Create new item. Add: `instance of`=`website` (Q35120); `official website`=`https://openscience.org`; `source code repository`=`https://github.com/...`; `DOI`=`10.5281/zenodo.XXXXXXX`; `described at URL`=`https://w3id.org/openscience`.|
|**Software Heritage**|Go to [https://save.softwareheritage.org](https://save.softwareheritage.org/) and archive the GitHub repository. Record the resulting SWHID.|
|**Internet Archive**|Use “Save Page Now” on `https://openscience.org` and on 3–5 canonical concept pages.|

---

## Phase 6 — Ongoing Update Workflow (The Continuous Static Site)

Because the site evolves continuously, **do not mint new DOIs on every rebuild**. Instead:

|Trigger|Action|
|---|---|
|**Daily/weekly content push**|Rebuild and deploy. update `dateModified`, RSS `<updated>`, and sitemap `lastmod` automatically. Concept DOI stays the same.|
|**Quarterly (or major restructuring)**|Create a GitHub Release (e.g., `v2024.2.0`). Zenodo auto-creates a **Version DOI**. The **Concept DOI** still resolves to the latest version landing page.|
|**W3id redirects**|If you ever move a section, edit the `w3id.org/openscience/.htaccess` PR. The w3id URI remains the persistent `@id` for each concept.|
|**Registries**|Log in to FAIRsharing and Zenodo once per year to update the description if the scope has significantly changed.|

### Footer / Citation Widget

Add a small snippet to the site footer:

> **Cite this knowledge base:** _OpenScience.org_ (n.d.). [https://doi.org/10.5281/zenodo.XXXXXXX](https://doi.org/10.5281/zenodo.XXXXXXX)  
> Concepts: `https://w3id.org/openscience/<name>`

---

## Appendix: Quick-Reference Checklist for the Implementer

- [ ]  Zenodo-GitHub integration enabled and first Release created → Concept DOI recorded
- [ ]  `w3id.org/openscience` namespace PR submitted and merged
- [ ]  Repo root contains: `CITATION.cff`, `codemeta.json`, `LICENSE`
- [ ]  Global site template contains site-wide Schema.org JSON-LD
- [ ]  Article/concept template contains per-page `Article` JSON-LD with `@id` pointing to `w3id.org/openscience/...`
- [ ]  `<link rel="canonical">` and `<meta name="dateModified">` present on every page
- [ ]  `sitemap.xml` generated with accurate `<lastmod>`
- [ ]  RSS/Atom feed live at a predictable URL (e.g., `/feed.xml`)
- [ ]  `robots.txt` points to sitemap
- [ ]  Submitted to: FAIRsharing, Wikidata, re3data (if applicable), Software Heritage, Internet Archive
- [ ]  Release cadence documented: only GitHub Releases (not commits) trigger new Version DOIs

If you share the specific static-site generator (Jekyll, Hugo, Astro, Docusaurus, Obsidian Publish, etc.), the implementation instructions for the template files in Phase 3 can be made exact rather than generic.