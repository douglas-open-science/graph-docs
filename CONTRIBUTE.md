---
publish: false
---

# Contributing to the Open Neuroscience Graph

The graph is built as an Obsidian vault, published on the web, and openly available in its Git repository. It began as a working reference at the [[Paris Brain Institute]] and still reflects that perspective in places, with nodes for ICM platforms and French infrastructure covered in particular depth. The `icm/uses` and `icm/participates` tags make this perspective explicit and filterable without imposing it on the graph as a whole.

The vault is intentionally open and decentralised. Any institute, lab, or individual is welcome to use it, adapt it, or contribute to it. Contributions, corrections, and suggestions are welcome via an issue or pull request in the repository, or by email.

For geographic context and to add nodes from your country, see the [[_Landscapes]] directory. Each regional page describes the relevant ecosystem and invites contributions.

The sections below define how to create, edit, and verify nodes so the graph stays accurate, useful, and maintainable by both humans and automated queries.

---

## Directory Assignment

When creating a new node, place it in the directory that best matches its primary function:

| Directory | Primary function | Examples |
|---|---|---|
| **Actors** | Entities whose primary activity is conducting or funding research: they produce data, run studies, employ researchers, or host core facilities. | Research institutes, cohort projects, biobanks, core facilities, research alliances of institutes |
| **Standards** | Specifications, terminologies, ontologies, metadata schemas, and file formats. | BIDS, NWB, SNOMED CT, OMOP CDM, VCF |
| **Platforms** | Repositories, data portals, clinical data capture systems, and analysis environments. | OpenNeuro, EGA, REDCap, EBRAINS, OPIDoR |
| **Governance** | Entities whose primary activity is governing, standardising, regulating, or providing shared infrastructure for research: they set rules, issue mandates, operate shared services, or run working groups. | Policy bodies, ERICs, national research infrastructures, standards consortia, working groups, legal frameworks, shared infrastructure initiatives |

Borderline cases: when an entity both conducts research and governs infrastructure (e.g. EMBL), place it where its primary role in this vault is — usually determined by whether it appears in the vault primarily as a data producer or as an infrastructure/standards operator.

---

## Frontmatter Field Reference

| Field        | Required    | Values / Notes                                                                                                                                          |
| ------------ | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `name`       | ✅           | Full official name                                                                                                                                      |
| `aliases`    | recommended | Acronym, alternate names, used by Obsidian for link resolution                                                                                          |
| `website`    | ✅           | Primary URL                                                                                                                                             |
| `status`     | recommended | `active` / `legacy` / `proposed`                                                                                                                        |
| `founded`    | recommended | Year as integer (e.g. `2014`)                                                                                                                           |
| `parent_org` | optional    | Plain text only, no `[[wikilinks]]` in YAML. For entities with multiple governing organisations, use a YAML list (`- Org A` / `- Org B` under the field).              |
| `tags`       | ✅           | Classification via prefixed tags — see controlled vocabulary below. Add `icm/uses` or `icm/participates` only if confirmed.                             |
| `verified`      | optional    | Set to `true` only after an active fact-check pass against primary sources. Remove or set `false` after any substantive factual edit until re-verified. |
| `last_reviewed` | optional    | ISO date (`YYYY-MM-DD`). Set alongside `verified: true`. Enables Dataview queries to surface nodes not reviewed within the past year.                  |


### Tags — classification vocabulary

Classification is expressed entirely through prefixed tags. Every content node should carry at least one tag from each prefix.

| Tag prefix | Controlled values |
| --- | --- |
| `type/` | `standard` · `terminology` · `framework` · `platform` · `repository` · `infrastructure` · `facility` · `institute` · `consortium` · `initiative` · `working-group` · `policy` · `biobank` · `perspective` |
| `domain/` | `neuroimaging` · `electrophysiology` · `clinical` · `genomics` · `multimodal` · `bioimaging` · `behavior` · `health` · `reproducibility` |

**Rule for `domain/health` vs `domain/clinical`**: use `health` for administrative/EHR/public health data; use `clinical` for research trials and clinical research infrastructure.

**Rule for `domain/multimodal`**: use `multimodal` when an entity genuinely covers three or more specific data modalities, or when it is entirely domain-agnostic (e.g. a general-purpose repository like Zenodo). Do not combine `multimodal` with specific domain tags — `multimodal` already implies breadth. For entities covering exactly one or two specific domains, list those domains explicitly instead.

**Rule for `domain/reproducibility`**: use `reproducibility` for entities whose primary purpose is improving the rigour, transparency, provenance, or re-executability of scientific results — regardless of data modality.

Two additional tags encode ICM's relationship to a node:

| Tag | Meaning |
| --- | --- |
| `icm/uses` | ICM operationally uses this standard, platform, or tool |
| `icm/participates` | ICM is an active member or participant in this body |

Only add ICM tags when the connection is confirmed and substantive.

---

## Accuracy and Verification

### Governance claims require verification

Governance claims are among the most error-prone in the vault. The distinction between **governing** and **endorsing** is critical and must be verified against the entity's own documentation before writing:

- **`Governed by`** means the body sets the rules, owns the specification, and controls the process. Only use this if verified from the governing body's own documentation.
- **`Endorsed by`** means the body has formally recognised the standard as meeting its criteria, but does not control it. INCF endorses BIDS, NWB, HED, NIDM, and NeuroML — it does not govern any of them.
- **`parent_org`** in frontmatter should reflect the primary developing or hosting organisation, not endorsing bodies. Do not list INCF as `parent_org` for BIDS, NWB, or HED.

The INCF mistake (assuming INCF governs BIDS and NWB because it endorsed them and hosted early working groups) is a canonical example of this error. When in doubt, search the entity's own governance page before writing a governance claim.

Set `verified: true` only after an active fact-check pass against primary sources — reading the actual legislation, the organisation's own documentation, or the standard specification. The `## Resources` section should reflect the primary sources consulted: if a URL was important enough to verify a claim, it belongs in Resources. Remove the flag (or set `false`) after any edit that changes a substantive claim, until that edit is itself verified. The flag is optional; its absence simply means unverified.

A Dataview query to surface all unverified nodes:
```dataview
TABLE type, scope FROM "" WHERE !verified OR verified = false
```

### Epistemic vocabulary for regulatory and technical claims
This is the most frequent source of errors in the vault. Use the following terms precisely:

| Term | Meaning | When to use |
|---|---|---|
| **mandated** | Explicitly required by binding legislation or a regulation article | Only after reading the specific article that creates the legal obligation |
| **designated** | Named as the reference or preferred standard by a regulation, without a hard legal requirement | EHDS designating FHIR as the EHR exchange format |
| **recommended** | Endorsed by a working group, joint action, or non-binding guidance | TEHDAS recommending OMOP CDM for secondary use |
| **used by** | Deployed in practice, confirmed by the organisation's own documentation | HDH using OMOP CDM; AP-HP deploying FHIR R4 |
| **aligned with** | Consistent with or supportive of a standard, without formal adoption | EHDS being aligned with FAIR Principles |

**Default to the weakest accurate term.** If you are not certain whether a relationship is mandatory or merely recommended, write "used by" or "aligned with" until you can verify the stronger claim. Never write "mandated" on the basis of secondary sources or general knowledge — read the primary text.

### Staleness conventions for figures
Quantitative claims (population counts, network sizes, concept counts) go out of date silently. When writing a figure that could change, append an approximate date: `"over 500 data sources as of 2024"`, not `"500+ data sources"`. This makes staleness visible. For figures that are structurally stable (e.g. the number of FAIR principles), no date is needed.

### Naming individuals

The vault's focus is on entities (organisations, standards, platforms, and infrastructure) and not on individuals. Name individuals in node body text only in the following cases.

**Historical founders** may be named when it is a verified, permanent fact that is material to the Overview: who founded an initiative, created a standard, or authored a foundational work. These facts are stable and do not go stale. Limit this to one or two key founders; do not list committee members, contributors, or co-authors.

**Current leadership, directors, and role-holders** must not appear in node body text. These facts go stale as people change roles, retire, or move institutions, and the vault has no mechanism to track or update them reliably. Remove them when encountered.

**Academic credit** for individuals who authored a published work belongs in `## Resources` via a DOI citation, not in node prose. A reference to "Wilkinson et al. 2016" in Resources credits the authors precisely and durably without embedding names in prose that may lose context over time.

### What not to do
- Do not copy a claim from one vault node into another without independently verifying it. Errors propagate this way.
- Do not write "the primary X for Y" or "the most important X" without a source. Use "a central X" or "one of the main X" if the superlative cannot be confirmed.
- Do not infer that a standard is mandated by a regulation because the regulation mentions it. Read what the regulation says about it.
- Do not use a figure from a node that has no `sources` field as evidence for a claim in another node.
- Do not treat a claim as verified because it is plausible or consistent with other vault nodes. Plausibility is not evidence. Every claim must trace back to a primary source independently consulted for that node.
- Do not mention software tools (analysis libraries, converters, viewers, pipelines) as if they were vault entities. Tools may be named in plain text as contextual illustration (e.g. "converted via dcm2niix") but must not be bolded, wikilinked, or listed in `sources`. If a tool is central enough to warrant its own node, create one in `Platforms`.
- Do not write from a Paris Brain Institute-centric perspective. The vault is a general open neuroscience resource; ICM is one node among many. Node body text must describe each entity in terms of its own role in the broader ecosystem, not in terms of its relevance to ICM. ICM connections belong exclusively in the `icm/uses` and `icm/participates` frontmatter tags and, where genuinely non-obvious, in a specific Connections line. Never write sentences like "used at the Paris Brain Institute" or "relevant to ICM" in the body of a non-ICM node.
- Do not add a wikilink unless the relationship is direct and fits one of the types in the Link discipline table. Thematic proximity, domain co-occurrence, shared workflows, and transitive connections through a common third node are not grounds for a wikilink. Comparisons and analogies are not direct relationships. An over-connected graph is no more useful than an unconnected one.
- Do not use semicolons to join independent clauses. Write two sentences instead. Do not chain three or more semicolon-joined clauses. Do not use em-dashes as parentheticals or list introducers in prose.
- Do not state a specific fact — a format, a submission requirement, a count, a date — without having verified it from a primary source for that specific claim. General knowledge and plausible inference are not sufficient. If you are not certain, use a hedged form ("typically", "in many cases") or omit the claim and note it needs verification. Never assert specifics confidently if the source is memory or inference.

---

## Link discipline

Wikilinks create edges in the graph. Every edge is a claim that two nodes have a direct relationship. The graph is only useful if that claim is true — an over-connected graph where every thematic neighbour is linked is no more informative than no graph at all.

### The test for a wikilink

Before adding a `[[wikilink]]` anywhere in a node, ask: **does this node have a direct relationship with the target, independent of any intermediary?** Direct means one of the following:

| Relationship type | Label in Connections section | Example |
|---|---|---|
| Formal governance or standards body | `Governed by` | BIDS governed by INCF |
| Produces or maintains | `Produces` / `Maintains` | OME produces OME File Formats |
| Hard technical dependency | `Requires` | OpenNeuro requires BIDS |
| Direct technical interoperability | `Integrates with` | NWB integrates with DANDI Archive |
| Membership or funding | `Part of` | IFB part of ELIXIR |
| Named national or institutional node | `French node of` / `National node of` | France BioImaging is French node of Euro-BioImaging |
| Formal endorsement | `Endorsed by` | NWB endorsed by INCF |
| Named bilateral partnership | `Partners with` | BBMRI-ERIC partners with GA4GH |

The table is exemplary, not exhaustive. Additional labels are permitted — for example, `Funded by`, `Maintained by`, `Operated by`, `Maps to` — provided the relationship is genuinely direct and passes the test above. If a relationship cannot be labelled without sounding like contextual usage, it is not a direct relationship.

If a proposed link does not fit any of these labels, it is not a direct relationship and must not be a wikilink.

### What to do instead

If a relationship is real but indirect — two nodes share a domain, both connect to a common third node, or one is used in workflows that involve the other — write it in plain text without a wikilink, or omit it entirely. A node should be fully intelligible without following any links. If an Overview needs to mention another entity to explain what this one is, either the relationship is direct enough to link properly, or the Overview needs to be rewritten to stand alone.

Comparisons and analogies (`similar to [[AnnData]]`, `the European counterpart of [[France BioImaging]]`) are not direct relationships. Write them in plain text or rewrite the sentence to be self-sufficient.

Contextual co-occurrence is not a direct relationship. Two nodes operating in the same domain, used in the same workflows, or associated through a common parent are not thereby directly connected. Do not link them on that basis.

### Directionality and the contextual user antipattern

Links are added from the node that depends on or is governed by the target, not from the target node to all the nodes that use it. A standard does not depend on its users; its users depend on it. A platform does not depend on the projects that deposit to it; those projects depend on the platform.

This means: if OpenNeuro requires BIDS, add `[[BIDS]]` to the OpenNeuro Connections section. Do not add `[[OpenNeuro]]` to the BIDS Connections section on that basis alone. The edge exists in the graph via backlinks without needing to be written in both directions.

The most common failure mode is the contextual user antipattern: a Connections section that lists the institutions, projects, or workflows that use the node. Any line of the form `Used by: [[X]]`, `Adopted by: [[X]]`, `Deployed at: [[X]]`, or `Members: [[X]], [[Y]]` almost always fails this test. Remove it. The relationship is correctly expressed from the dependent node’s Connections section, not from this one.

### The Connections section

The Connections section is the authoritative list of direct relationships for a node. Every line in it should use one of the relationship labels above. If a relationship cannot be labelled, it does not belong in Connections. Lines in Connections without a wikilink are pointless — if there is no direct relationship to assert, remove the line entirely.

### Wikilinks in body prose

Wikilinks in the Overview and descriptive sections are permitted only when the target is a direct dependency or governance relationship intrinsic to explaining the node — for example, "[[BIDS]] is the organising standard" in the OpenNeuro overview, or "governed by [[INCF]]" in the BIDS overview. A link in body prose that could be removed without making the sentence less accurate is a weak link and should be removed.

---

## Pre-edit gate — check every proposed edit before submitting

Before calling `edit_file` on any node, scan the proposed text against each item below. Do not submit the edit if any item fails.

**Em-dashes**
- [ ] No `—` anywhere in prose body text (search literally for `—`)
- [ ] Exception: title lines using the abbreviation-primary format `# ABBREV — Full Name` are permitted
- [ ] Exception: the Connections section label:value lines are permitted
- [ ] Resources section parentheticals use commas, not em-dashes: `(description, more detail)` not `(description — more detail)`
- [ ] If `—` appears anywhere else: replace with a comma, colon, or new sentence

**Bold + em-dash bullet pattern**
- [ ] No `**Term** — explanation` anywhere in the text (search for `**` followed by `—`)
- [ ] If found: rewrite as a complete prose sentence

**Bullet lists**
- [ ] Overview contains no bullet lists — always prose
- [ ] Bullet lists are appropriate when listing genuinely discrete items (services, tools, frameworks, outputs, named sub-units) where a list aids readability more than prose would. Ask: would converting this to prose produce a run-on sentence that is harder to scan? If yes, keep the list.
- [ ] Every bullet item is a complete sentence — no fragments, no `**Term** — explanation` pairs, no `**Term**: explanation` pairs, no `Term: explanation` pairs. The term must be grammatically integrated into the sentence: write `**Fabrica** is the DOI registration service` not `**Fabrica**: the DOI registration service`.
- [ ] Do not convert a readable list of diverse items to prose just to avoid bullets — readability takes precedence
- [ ] Exception: Connections section uses label:value bullets — always permitted
- [ ] Exception: Resources section uses URL bullets — always permitted

**Overview**
- [ ] Overview is a single prose paragraph (no blank line splitting it into two)

**Sentence structure**
- [ ] No sentence uses semicolons to join independent clauses — split into separate sentences instead
- [ ] No em-dash used as a parenthetical or list introducer in prose (search for ` — ` with spaces)
- [ ] Sentences are short and direct: one idea per sentence
- [ ] No sentence chains three or more items with semicolons

**Epistemic confidence**
- [ ] Every specific claim (a format name, submission requirement, count, date, governance relationship) has a source that was consulted for this node
- [ ] Claims not yet verified use hedged language: "typically", "commonly", "in many cases"
- [ ] No claim asserts specifics on the basis of memory, inference, or plausibility alone
- [ ] If uncertain whether a claim is accurate, omit it or flag it with a `_to be confirmed_` note rather than stating it confidently

**Bold mid-sentence**
- [ ] Bold used only on first-mention of a proper name or acronym, not on every occurrence of tool/programme names throughout the text

**ICM-centrism**
- [ ] No sentence in the body of a non-ICM node describes the entity in terms of its relevance to ICM or the Paris Brain Institute
- [ ] ICM connections are expressed only via `icm/uses` / `icm/participates` tags or a specific Connections line — not in prose
- [ ] If found: remove the ICM-centric sentence entirely, or move the connection to frontmatter tags
- [ ] ICM-related entities in Connections lines of non-ICM nodes must also meet the link discipline test — a line like `Partner: [[Paris Brain Institute]]` is not valid unless the relationship is a named direct dependency that passes the directionality test, not contextual usage

**Link discipline**
- [ ] Every `[[wikilink]]` in the node represents a direct relationship fitting one of the types in the Link discipline table
- [ ] No link exists solely because the two nodes share a domain, appear in the same workflows, or are associated through a common third node
- [ ] No comparison or analogy is expressed as a wikilink (`similar to [[X]]`, `the European counterpart of [[Y]]`) — rewrite in plain text or remove
- [ ] Every line in the Connections section uses a relationship label from the controlled vocabulary and contains a wikilink — unlabelled or unlinked lines must be removed
- [ ] If a proposed link does not fit any label in the taxonomy: convert to plain text or remove

**Software tools**
- [ ] No software tool (library, converter, pipeline, viewer) is bolded, wikilinked, or listed in `sources`
- [ ] Tool names appearing in plain text as contextual illustration are acceptable (e.g. "converted via dcm2niix")
- [ ] If a tool is given the same weight as a vault entity, either remove it or create a node for it in `Platforms`

---

### Overview (mandatory)
Write a prose paragraph of 3-6 sentences covering: what the entity is, who runs it, its founding context, its core purpose, and why it matters for open neuroscience or the ICM context. Do not use bullet points here.

### Descriptive sections (recommended)
Sections covering features, services, scope, outputs, or structure should be written as continuous prose. If a list is genuinely the clearest form (e.g. a short enumeration of named sub-units), write each item as a complete sentence with the name bolded for scannability: `- **ICV-iPS** handles the generation and genetic engineering of human iPSC.` Do not use colons as definition separators within bullet items.

### Connections (mandatory)
The most important section for graph connectivity. Use label:value format with `[[wikilinks]]` throughout. Always include:
- `Part of / governed by:` parent organisation or governance body
- Scope-appropriate context lines (French / European / International)

Do not add a generic "Relevant to Paris Brain Institute" line unless there is something specific and non-obvious to say. If the connection is already clear from the rest of the node, it does not need repeating here.

### Resources (mandatory)
At minimum, the primary website URL. Add documentation portals or DOIs where available.

---

## Naming Conventions

Node titles follow one of two patterns:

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
- [ ] Title follows the naming convention (abbreviation-primary or name-primary)
- [ ] Overview is written in prose, not bullet points
- [ ] Descriptive sections use prose sentences, not `**Term** — explanation` or `**Term**: explanation` bullets
- [ ] `## Connections` section includes wikilinks to related vault nodes
- [ ] All cross-references use `[[wikilinks]]` to existing vault nodes
- [ ] `icm/uses` or `icm/participates` tag added only if substantiated
- [ ] Node added to the relevant section of `MOC.md`
- [ ] Regulatory and governance claims use precise epistemic vocabulary: **mandated** / **designated** / **recommended** / **used by** / **aligned with** (see Accuracy and Verification section)
- [ ] All quantitative figures include an approximate date (e.g. "as of 2024")
- [ ] `verified: true` set after fact-check pass; Resources section contains the primary URLs consulted
- [ ] No software tools appear as bolded terms, wikilinks, or `sources` entries — tool names in plain prose are acceptable, vault entities are not
- [ ] Every specific claim has been verified against a primary source — no specifics asserted on the basis of memory or inference alone
