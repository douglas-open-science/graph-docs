---
dg-publish: false
publish: false
---

# _templates — Node Template Directory

This folder contains Obsidian templates for creating new vault nodes consistently.
It is **not published** to either the Digital Garden or Obsidian Publish site.

---

## How to Use

In Obsidian, go to **Settings → Templates → Template folder location** and set it
to `_templates`. Then use **Cmd/Ctrl+P → Insert template** to insert a template
into a new note.

---

## Available Templates

### `node-template.md`
The standard template for all new vault nodes. Use this for any new entry in
`Actors`, `Standards`, `Platforms`, or `Governance`.

---

## Frontmatter Field Reference

| Field | Required | Values / Notes |
|---|---|---|
| `name` | ✅ | Full official name |
| `aliases` | recommended | Acronym, alternate names, used by Obsidian for link resolution |
| `website` | ✅ | Primary URL |
| `type` | ✅ | See controlled vocabulary below |
| `scope` | ✅ | `french` / `european` / `international` |
| `domain` | ✅ | One or more from controlled vocabulary below |
| `status` | recommended | `active` / `legacy` / `proposed` |
| `founded` | recommended | Year as integer (e.g. `2014`) |
| `parent_org` | optional | Plain text only, no `[[wikilinks]]` in YAML |
| `tags` | conditional | Add `icm/uses` or `icm/participates` only if confirmed |
| `dg-publish` | ✅ | Always `true` for published nodes |

### `type` — controlled vocabulary
`standard` · `terminology` · `framework` · `platform` · `repository` ·
`infrastructure` · `facility` · `institute` · `consortium` · `initiative` ·
`working-group` · `policy` · `biobank`

### `domain` — controlled vocabulary
`neuroimaging` · `electrophysiology` · `clinical` · `genomics` · `multimodal` ·
`bioimaging` · `computational` · `behavior` · `health`

**Rule**: use `health` for administrative/EHR/public health data; use `clinical` for research trials and clinical research infrastructure.

### `tags` — semantic ICM tags
| Tag | Meaning |
|---|---|
| `icm/uses` | ICM operationally uses this standard, platform, or tool |
| `icm/participates` | ICM is an active member or participant in this body |

Only add these tags when the connection is confirmed and substantive.

---

## Section Guide

### Overview (mandatory)
Write a prose paragraph of 3-6 sentences covering: what the entity is, who runs it, its founding context, its core purpose, and why it matters for open neuroscience or the ICM context. Do not use bullet points here.

### Descriptive sections (recommended)
Sections covering features, services, scope, outputs, or structure should be written as continuous prose. Do not use the `**Term** — explanation; more` bullet pattern. If a list is genuinely the clearest form (e.g. a short enumeration of sub-units), write each item as a complete sentence: `- **ICV-iPS** handles the generation and genetic engineering of human iPSC.` rather than `- **ICV-iPS** — iPSC generation and differentiation`.

Em-dashes are not used as definition separators within prose. Use commas, colons, or new sentences instead.

### Connections (mandatory)
The most important section for graph connectivity. Use label:value format with `[[wikilinks]]` throughout. Always include:
- `Part of / governed by:` parent organisation or governance body
- Scope-appropriate context lines (French / European / International)

Do not add a generic "Relevant to Paris Brain Institute" line unless there is something specific and non-obvious to say. If the connection is already clear from the rest of the node, it does not need repeating here.

### Resources (mandatory)
At minimum, the primary website URL. Add documentation portals or DOIs where available.

---

## Naming Conventions

Node titles follow one of two patterns. See the root `README.md` for the full explanation. In brief:

- **Abbreviation-primary** (entity known by its abbreviation in practice): `# ABBREVIATION — Full Name`
- **Name-primary** (entity known by its full name in practice): `# Full Name` or `# Full Name (ABBREV)`

The test: what would a domain expert say in conversation?

---

## Folder Placement Rules

| Content | Folder |
|---|---|
| Research institutes, consortia, projects, labs (incl. Paris Brain Institute) | `Actors` |
| Data formats, ontologies, terminologies, coding systems | `Standards` |
| Repositories, archives, databases, platforms, tools | `Platforms` |
| Policies, governance bodies, frameworks, working groups, infra | `Governance` |

**Edge cases:**
- FAIR Principles: `type: framework` but lives in `Governance` (governance scope)
- OMERO: `type: platform`, lives in `Platforms` (not `Actors`)
- VIVLI: `type: platform`, lives in `Platforms` (not `Governance`)

---

## Publishing Checklist

Before publishing a new node via the Digital Garden or Obsidian Publish plugin:

- [ ] Frontmatter is complete and valid YAML (no wikilinks in YAML values)
- [ ] `dg-publish: true` is set
- [ ] Title follows the naming convention (abbreviation-primary or name-primary)
- [ ] Overview is written in prose, not bullet points
- [ ] Descriptive sections use prose sentences, not `**Term** — explanation` bullets
- [ ] `## Connections` section includes wikilinks to related vault nodes
- [ ] All cross-references use `[[wikilinks]]` to existing vault nodes
- [ ] `icm/uses` or `icm/participates` tag added only if substantiated
- [ ] Node added to the relevant section of `MOC.md`
