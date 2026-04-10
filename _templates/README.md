# _templates — Node Template Directory

This folder contains Obsidian templates for creating new vault nodes consistently.
It is **not published** to the Digital Garden site (nodes without `dg-publish: true`
in their frontmatter are not pushed).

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
| `aliases` | recommended | Acronym, alternate names — used by Obsidian for link resolution |
| `website` | ✅ | Primary URL |
| `type` | ✅ | See controlled vocabulary below |
| `scope` | ✅ | `french` / `european` / `international` |
| `domain` | ✅ | One or more from controlled vocabulary below |
| `status` | recommended | `active` / `legacy` / `proposed` |
| `founded` | recommended | Year as integer (e.g. `2014`) |
| `parent_org` | optional | Plain text only — no `[[wikilinks]]` in YAML |
| `tags` | conditional | Add `icm/uses` or `icm/participates` only if confirmed |
| `dg-publish` | ✅ | Always `true` for published nodes |

### `type` — controlled vocabulary
`standard` · `terminology` · `framework` · `platform` · `repository` ·
`infrastructure` · `facility` · `institute` · `consortium` · `initiative` ·
`working-group` · `policy` · `biobank`

### `domain` — controlled vocabulary
`neuroimaging` · `electrophysiology` · `clinical` · `genomics` · `multimodal` ·
`bioimaging` · `computational` · `behavior` · `health`

**Rule**: use `health` for administrative/EHR/public health data;
use `clinical` for research trials and clinical research infrastructure.

### `tags` — semantic ICM tags
| Tag | Meaning |
|---|---|
| `icm/uses` | ICM operationally uses this standard, platform, or tool |
| `icm/participates` | ICM is an active member or participant in this body |

Only add these tags when the connection is confirmed and substantive.

---

## Section Guide

### Overview (mandatory)
Prose paragraph. Do **not** use bullet points. 3–6 sentences covering: what it
is, who runs it, founding context, core purpose, and why it matters for open
neuroscience or ICM.

### Key Features / Scope (recommended)
Bullet list of major technical or organisational features. Optional for simple
nodes (e.g. small working groups), recommended for standards and platforms.

### Standards and Terminologies (platforms and infrastructure only)
List standards, coding systems, and ontologies the resource uses. Always use
`[[wikilinks]]` to existing vault nodes. Omit for actor or governance nodes
unless unusually relevant.

### Connections (mandatory)
The most important section for graph connectivity. Always include:
- `Part of / governed by:` — parent organisation or governance body
- Scope-appropriate context lines (French / European / International)
- `Relevant to [[Paris Brain Institute]]:` — one sentence on the ICM connection

### Resources (mandatory)
At minimum, the primary website URL. Add documentation portals or DOIs where
available.

---

## Folder Placement Rules

| Content                                                                      | Folder       |
| ---------------------------------------------------------------------------- | ------------ |
| Research institutes, consortia, projects, labs (incl. Paris Brain Institute) | `Actors`     |
| Data formats, ontologies, terminologies, coding systems                      | `Standards`  |
| Repositories, archives, databases, platforms, tools                          | `Platforms`  |
| Policies, governance bodies, frameworks, working groups, infra               | `Governance` |

**Edge cases:**
- FAIR Principles: `type: framework` but lives in `Governance` (governance scope)
- OMERO: `type: platform`, lives in `Platforms` (not `Actors`)
- VIVLI: `type: platform`, lives in `Platforms` (not `Governance`)

---

## Publishing Checklist

Before publishing a new node via the Digital Garden plugin:

- [ ] Frontmatter is complete and valid YAML (no wikilinks in YAML values)
- [ ] `dg-publish: true` is set
- [ ] `## Connections` section includes `[[Paris Brain Institute]]` relevance
- [ ] All cross-references use `[[wikilinks]]` to existing vault nodes
- [ ] `icm/uses` or `icm/participates` tag added only if substantiated
- [ ] Node added to the relevant section of `MOC.md`
- [ ] MOC vault statistics table updated if adding a node to a folder
