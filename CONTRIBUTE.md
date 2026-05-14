# Contributing to the Open Neuroscience Graph

The graph is built as an Obsidian vault, published on the web, and openly available in its Git repository. It began as a working reference at the [[Paris Brain Institute]] and still reflects that perspective in places, with nodes for ICM platforms and French infrastructure covered in particular depth. The `icm/uses` and `icm/participates` tags make this perspective explicit and filterable without imposing it on the graph as a whole.

The vault is intentionally open and decentralised. Any institute, lab, or individual is welcome to use it, adapt it, or contribute to it. Contributions, corrections, and suggestions are welcome via an issue or pull request in the repository, or by email.

For geographic context and to add nodes from your country, see the [[_Landscapes]] directory. Each regional page describes the relevant ecosystem and invites contributions.

The sections below define how to create, edit, and verify nodes so the graph stays accurate, useful, and maintainable by both humans and automated queries.

---

## Contents

- [Inclusion Criteria](#inclusion-criteria)
- [Directory Assignment](#directory-assignment)
- [Node Template](#node-template)
- [Frontmatter Field Reference](#frontmatter-field-reference)
- [Naming Conventions](#naming-conventions)
- [Accuracy and Verification](#accuracy-and-verification)
- [Link Discipline](#link-discipline)
- [Pre-Edit Gate](#pre-edit-gate)
- [Publishing Checklist](#publishing-checklist)
- [Worked Example](#worked-example)

---

## Inclusion Criteria
Before creating a node, verify that the entity clears the tests below. The vault maps the open neuroscience ecosystem: the standards, platforms, infrastructure, governance bodies, and policies that shape how neuroscience data is produced, shared, reused, and governed. An entity that does not contribute to that ecosystem does not belong here, regardless of how prominent it is in the field.

### Test 1: domain scope
The entity must plausibly carry at least one `domain/` tag from the controlled vocabulary. Those tags define what "neuroscience" means for this vault:

| Tag | Covers |
|---|---|
| `neuroimaging` | MRI, PET, fMRI, and related brain imaging |
| `electrophysiology` | EEG, MEG, iEEG, LFP, spike recordings |
| `bioimaging` | Microscopy and cellular imaging |
| `behavior` | Behavioural and cognitive data |
| `genomics` | Genomics and single-cell data in brain research |
| `clinical` | Clinical research trials and infrastructure |
| `health` | Health data systems relevant to neuroscience |
| `reproducibility` | Open science, provenance, and rigour infrastructure |
| `multimodal` | Domain-agnostic or three-or-more-domain entities |

If the entity maps only to `multimodal` — because it is entirely domain-agnostic — a stronger justification is required: see [Domain-agnostic entities](#domain-agnostic-entities) below.

If the entity cannot be tagged with any of these domain tags, it is outside scope.

### Test 2: type-appropriate function
The function bar differs by node type. Use the `type/` tag the entity would carry to find the relevant bar:

| Type | Bar for inclusion |
|---|---|
| `standard` · `terminology` · `framework` | Actively used in neuroscience data workflows: deposited to, exchanged with, or annotated by platforms or pipelines already in the vault |
| `platform` · `repository` · `infrastructure` · `facility` | Holds, processes, or provides access to neuroscience data in at least one vault domain; or provides shared infrastructure that vault-domain nodes directly depend on |
| `policy` | A mandate or policy framework that directly governs how neuroscience data is produced, shared, or accessed by vault-relevant actors |
| `consortium` · `initiative` · `working-group` | Primary or substantial activity is governing, standardising, or building open infrastructure in at least one vault domain — not merely participating in or endorsing something that does |
| `institute` · `biobank` | Operates specific open data infrastructure (repositories, core facilities, open datasets) in a vault domain — not solely conducting research or holding membership in broader networks |
| `perspective` | Not a discrete entity. Created when there is already enough vault content in a region or thematic area to warrant a navigational entry point. Requires at least two or three existing vault nodes in scope before creating. |

### Test 3: edge generation
A proposed node must generate at least one new, direct, labelable edge to an existing vault node: a relationship expressible in the Connections section using the controlled vocabulary. If the Connections section would be empty, the entity does not yet belong as a standalone node. Record the relationship as plain text in the node it connects to instead.

**Exception:** a newly launched initiative may have a sparse Connections section if direct relationships to existing nodes are clearly forthcoming. Explain the anticipated connections in a comment.

### Test 4: participation is not sufficient
Participation in a vault-relevant activity — leading a working group, endorsing a standard, being a consortium member — does not by itself justify a node. The entity must independently pass tests 1, 2, and 3 above. If the only reason to add an entity is "it participates in X", record that participation as plain text in the X node instead.

| Sufficient | Not sufficient |
|---|---|
| **ABDN**: directly builds FAIR neuroimaging capacity in Africa; multiple vault connections | **University of Belgrade**: leads EEG101 WG1; no independent vault connections |
| **IBRO**: directly co-funds ABDN; operational capacity-building in neuroscience open science | **FENS**: co-founded ALBA; no direct open science infrastructure beyond that |
| **EEG101**: produces BIDS-compliant datasets; ICM leads WG3; COST-funded network with concrete deliverables | **University of Sheffield**: co-leads EEG101 WG2; no independent vault connections |

### Test 5: the precedent test
Before adding an entity, ask: does this commit the vault to adding a large class of similar entities? If adding X logically requires adding Y and Z of the same kind, either X does not belong here, or Y and Z do too and the policy should say so explicitly.

Example: adding a university because it leads a COST Action working group commits the vault to adding every university that leads any COST Action working group. If that class is not within scope, decline the precedent.

### Test 6: the removal test
If the entity were removed from the vault, would any existing node have a dangling wikilink? If yes, the node is generating value. If no, the entity can be represented as plain text elsewhere, and a standalone node may not be warranted.

### Domain-agnostic entities
An entity tagged only with `domain/multimodal` requires additional justification: it must be infrastructure or a standard that vault-domain nodes demonstrably depend on. Zenodo qualifies because vault-domain platforms recommend it for deposit. Dublin Core qualifies because vault repositories use it as a base metadata layer. A general university with an open access policy does not qualify, because that policy does not make any vault-domain node depend on it.

The distinction is between **compliance** (adopting the field-wide norm) and **infrastructure** (building or governing something vault-domain nodes depend on).

---

## Directory Assignment
When creating a new node, place it in the directory that best matches its primary function:

| Directory | Primary function | Examples |
|---|---|---|
| **Actors** | Entities whose primary activity is conducting or funding research: they produce data, run studies, employ researchers, or host core facilities. | Research institutes, cohort projects, biobanks, core facilities, research alliances of institutes |
| **Standards** | Specifications, terminologies, ontologies, metadata schemas, and file formats. | BIDS, NWB, SNOMED CT, OMOP CDM, VCF |
| **Platforms** | Repositories, data portals, clinical data capture systems, and analysis environments. | OpenNeuro, EGA, REDCap, EBRAINS, OPIDoR |
| **Governance** | Entities whose primary activity is governing, standardising, regulating, or providing shared infrastructure for research: they set rules, issue mandates, operate shared services, or run working groups. | Policy bodies, ERICs, national research infrastructures, standards consortia, working groups, legal frameworks, shared infrastructure initiatives |
| **Perspective** | Nodes that represent a geographic or thematic lens on the graph rather than a discrete entity. Used to make scope and coverage explicit and filterable. | Geographic: France, Europe, North America, Germany. Domain: Neuroimaging Data, Electrophysiology, Health Data and Interoperability, Reproducibility and Provenance |

**Borderline cases:** when an entity both conducts research and governs infrastructure (e.g. EMBL), place it where its primary role in this vault is. This is usually determined by whether it appears primarily as a data producer or as an infrastructure/standards operator.

**Edge cases:**
- FAIR Principles: `type: framework` but lives in `Governance` (governance scope)
- OMERO: `type: platform`, lives in `Platforms` (not `Actors`)
- VIVLI: `type: platform`, lives in `Platforms` (not `Governance`)

---

## Node Template
Every node follows this skeleton. Copy it when creating a new file. Comments in `<!-- -->` are instructions; remove them before publishing.

```markdown
---
name: ""
aliases: []
website: ""
status: active          # active | legacy | proposed
founded:                # year as integer, e.g. 2014
parent_org: ""          # plain text only — no [[wikilinks]] in YAML
                        # for multiple orgs, use a YAML list:
                        #   parent_org:
                        #     - Org A
                        #     - Org B
tags:
  - type/               # required — see controlled vocabulary
  - domain/             # required — see controlled vocabulary
verified: false
last_reviewed:          # ISO date YYYY-MM-DD; set alongside verified: true
publish: false
---

# ABBREVIATION — Full Name
<!-- or: # Full Name (ABBREV) — see Naming Conventions -->

## Overview
<!-- Single prose paragraph, 3–6 sentences.
     Cover: what the entity is, who runs it, founding context,
     core purpose, and why it matters for open neuroscience.
     No bullet points. No blank lines splitting the paragraph. -->

## [Optional descriptive section]
<!-- e.g. "## Scope", "## Services", "## Infrastructure"
     Write as continuous prose. If listing named sub-units,
     use complete sentences with the name bolded:
     - **SubUnit** does X and Y. -->

## Connections
<!-- Label:value format. Every line must include a [[wikilink]]
     and use a label from the controlled vocabulary.
     Remove any line that cannot be labelled. -->
- Governed by: [[Parent Org]]
- Part of: [[Consortium or Infrastructure]]

## Resources
- https://primary-website.org
<!-- Add DOIs or documentation portals where available. -->
```

---

## Frontmatter Field Reference

### Fields

| Field | Required | Values / Notes |
| --- | --- | --- |
| `name` | ✅ required | Full official name |
| `aliases` | recommended | Acronym, alternate names; used by Obsidian for link resolution |
| `description` | optional | Plain text, ~150 characters. Populates the `<meta name="description">` tag and social sharing previews. If omitted, Quartz auto-generates a description from the first paragraph of content. |
| `website` | ✅ required | Primary URL |
| `status` | recommended | `active` / `legacy` / `proposed` |
| `founded` | recommended | Year as integer (e.g. `2014`) |
| `parent_org` | optional | Plain text only, no `[[wikilinks]]` in YAML. For multiple organisations, use a YAML list (`- Org A` / `- Org B` under the field). |
| `tags` | ✅ required | Classification via prefixed tags. See controlled vocabulary below. Add `icm/uses` or `icm/participates` only if confirmed. |
| `verified` | optional | Set to `true` only after an active fact-check pass against primary sources. Remove or set `false` after any substantive factual edit until re-verified. |
| `last_reviewed` | optional | ISO date (`YYYY-MM-DD`). Set alongside `verified: true`. Enables Dataview queries to surface nodes not reviewed within the past year. |

### Tags: controlled vocabulary

Classification is expressed entirely through prefixed tags. Every content node should carry at least one tag from each prefix.

| Tag prefix | Controlled values |
| --- | --- |
| `type/` | `standard` · `terminology` · `framework` · `platform` · `repository` · `infrastructure` · `facility` · `institute` · `consortium` · `initiative` · `working-group` · `policy` · `biobank` · `perspective` |
| `domain/` | `neuroimaging` · `electrophysiology` · `clinical` · `genomics` · `multimodal` · `bioimaging` · `behavior` · `health` · `reproducibility` |

**Rule for `domain/health` vs `domain/clinical`:** use `health` for administrative/EHR/public health data; use `clinical` for research trials and clinical research infrastructure.

**Rule for `domain/multimodal`:** use `multimodal` when an entity genuinely covers three or more specific data modalities, or when it is entirely domain-agnostic (e.g. a general-purpose repository like Zenodo). Do not combine `multimodal` with specific domain tags. `multimodal` already implies breadth. For entities covering exactly one or two specific domains, list those domains explicitly instead.

**Rule for `domain/reproducibility`:** use `reproducibility` for entities whose primary purpose is improving the rigour, transparency, provenance, or re-executability of scientific results, regardless of data modality.

Two additional tags encode ICM's relationship to a node:

| Tag | Meaning |
| --- | --- |
| `icm/uses` | ICM operationally uses this standard, platform, or tool |
| `icm/participates` | ICM is an active member or participant in this body |

Only add ICM tags when the connection is confirmed and substantive.

---

## Naming Conventions
Node titles follow one of two patterns:

- **Abbreviation-primary** is used for entities known by their abbreviation in practice. Title format: `# ABBREVIATION — Full Name`
- **Name-primary** is used for entities known by their full name in practice. Title format: `# Full Name` or `# Full Name (ABBREV)`

**The test:** what would a domain expert say in conversation?

---

## Accuracy and Verification

### Governance claims require verification
Governance claims are among the most error-prone in the vault. The distinction between **governing** and **endorsing** must be verified against the entity's own documentation before writing:

- **`Governed by`** means the body sets the rules, owns the specification, and controls the process. Only use this if verified from the governing body's own documentation.
- **`Endorsed by`** means the body has formally recognised the standard as meeting its criteria, but does not control it. INCF endorses BIDS, NWB, HED, NIDM, and NeuroML. It does not govern any of them.
- **`parent_org`** in frontmatter should reflect the primary developing or hosting organisation, not endorsing bodies. Do not list INCF as `parent_org` for BIDS, NWB, or HED.

The INCF mistake (assuming INCF governs BIDS and NWB because it endorsed them and hosted early working groups) is a canonical example of this error. When in doubt, search the entity's own governance page before writing a governance claim.

### Epistemic vocabulary for regulatory and technical claims
Use the following terms precisely. This is the most frequent source of errors in the vault.

| Term | Meaning | When to use |
|---|---|---|
| **mandated** | Explicitly required by binding legislation or a regulation article | Only after reading the specific article that creates the legal obligation |
| **designated** | Named as the reference or preferred standard by a regulation, without a hard legal requirement | EHDS designating FHIR as the EHR exchange format |
| **recommended** | Endorsed by a working group, joint action, or non-binding guidance | TEHDAS recommending OMOP CDM for secondary use |
| **used by** | Deployed in practice, confirmed by the organisation's own documentation | HDH using OMOP CDM; AP-HP deploying FHIR R4 |
| **aligned with** | Consistent with or supportive of a standard, without formal adoption | EHDS being aligned with FAIR Principles |

**Default to the weakest accurate term.** If you are not certain whether a relationship is mandatory or merely recommended, write "used by" or "aligned with" until you can verify the stronger claim. Never write "mandated" on the basis of secondary sources or general knowledge. Read the primary text.

### Verification and the `verified` flag
Set `verified: true` only after an active fact-check pass against primary sources: reading the actual legislation, the organisation's own documentation, or the standard specification. The `## Resources` section should reflect the primary sources consulted: if a URL was important enough to verify a claim, it belongs in Resources. Remove the flag (or set `false`) after any edit that changes a substantive claim, until that edit is itself verified.

A Dataview query to surface all unverified nodes:

```dataview
TABLE type, scope FROM "" WHERE !verified OR verified = false
```

### Staleness conventions for figures
Quantitative claims (population counts, network sizes, concept counts) go out of date silently. When writing a figure that could change, append an approximate date: `"over 500 data sources as of 2024"`, not `"500+ data sources"`. This makes staleness visible. For figures that are structurally stable (e.g. the number of FAIR principles), no date is needed.

### Naming individuals
The vault's focus is on entities (organisations, standards, platforms, and infrastructure) and not on individuals.

**Individuals must not appear in node body text**, including historical founders. Attribute founding, creation, or authorship to the institution or initiative rather than to the individual. Credit individuals for their academic work via DOI citation in `## Resources` only.

**Current leadership, directors, and role-holders** must not appear in node body text. These facts go stale as people change roles, retire, or move institutions, and the vault has no mechanism to track or update them reliably. Remove them when encountered.

**Academic credit** for individuals who authored a published work belongs in `## Resources` via a DOI citation, not in node prose. A reference to "Wilkinson et al. 2016" in Resources credits the authors precisely and durably without embedding names in prose that may lose context over time.

---

## Link Discipline
Wikilinks create edges in the graph. Every edge is a claim that two nodes have a direct relationship. The graph is only useful if that claim is true. An over-connected graph where every thematic neighbour is linked is no more informative than no graph at all.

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

The table is exemplary, not exhaustive. Additional labels are permitted (for example, `Funded by`, `Maintained by`, `Operated by`, `Maps to`) provided the relationship is genuinely direct and passes the test above.

If a proposed link does not fit any of these labels, it is not a direct relationship and must not be a wikilink.

### Directionality and the contextual user antipattern
Links are added from the node that depends on or is governed by the target, not from the target node to all the nodes that use it. A standard does not depend on its users. Its users depend on it.

This means: if OpenNeuro requires BIDS, add `[[BIDS]]` to the OpenNeuro Connections section. Do not add `[[OpenNeuro]]` to the BIDS Connections section on that basis alone. The edge exists in the graph via backlinks without needing to be written in both directions.

The most common failure mode is the **contextual user antipattern**: a Connections section that lists the institutions, projects, or workflows that use the node. Any line of the form `Used by: [[X]]`, `Adopted by: [[X]]`, `Deployed at: [[X]]`, or `Members: [[X]], [[Y]]` almost always fails this test. Remove it. The relationship is correctly expressed from the dependent node's Connections section, not from this one.

### What to do instead of linking
If a relationship is real but indirect (two nodes share a domain, both connect to a common third node, or one is used in workflows that involve the other), write it in plain text without a wikilink, or omit it entirely. A node should be fully intelligible without following any links.

Comparisons and analogies (`similar to [[AnnData]]`, `the European counterpart of [[France BioImaging]]`) are not direct relationships. Write them in plain text or rewrite the sentence to be self-sufficient.

### Wikilinks in body prose
Wikilinks in the Overview and descriptive sections are permitted only when the target is a direct dependency or governance relationship intrinsic to explaining the node. For example, "[[BIDS]] is the organising standard" in the OpenNeuro overview, or "governed by [[INCF]]" in the BIDS overview. A link in body prose that could be removed without making the sentence less accurate is a weak link and should be removed.

---

## Pre-Edit Gate

> **For human and automated editors.** Scan every proposed edit against each item below before submitting. Do not submit if any item fails.

### Style

**URLs in body text**
- [ ] No bare URLs in prose body text or Connections sections (search for `https://` outside of the `## Resources` section)
- [ ] URLs in body text must be formatted as markdown links with descriptive text: `[descriptive text](https://example.com)` — using the URL itself as link text is not sufficient
- [ ] Exception: `## Resources` section uses bare URLs — always permitted

**Em-dashes**
- [ ] No `—` anywhere in prose body text (search literally for `—`)
- [ ] Exception: title lines using the abbreviation-primary format `# ABBREV — Full Name` are permitted
- [ ] Exception: Connections section label:value lines are permitted
- [ ] Resources section parentheticals use commas, not em-dashes: `(description, more detail)` not `(description — more detail)`
- [ ] If `—` appears anywhere else: replace with a comma, colon, or new sentence

**Heading spacing**
- [ ] No blank line between a section heading and its first line of content. A blank line between a `##` and a `###` heading is acceptable; a blank line between a heading and a paragraph or list is not.

**Bold + em-dash bullet pattern**
- [ ] No `**Term** — explanation` anywhere in the text (search for `**` followed by `—`)
- [ ] If found: rewrite as a complete prose sentence

**Sentence structure**
- [ ] No sentence uses semicolons to join independent clauses. Split into separate sentences instead.
- [ ] No em-dash used as a parenthetical or list introducer in prose (search for ` — ` with spaces)
- [ ] Sentences are short and direct: one idea per sentence
- [ ] No sentence chains three or more items with semicolons

**Bold mid-sentence**
- [ ] Bold used only on first-mention of a proper name or acronym, not on every occurrence of tool or programme names throughout the text

### Structure

**Overview**
- [ ] Overview is a single prose paragraph (no blank line splitting it into two)
- [ ] Overview contains no bullet lists. It must always be prose.
- [ ] Overview is 3–6 sentences covering: what, who, founding context, core purpose, and relevance to open neuroscience

**Bullet lists**
- [ ] Bullet lists are used only for genuinely discrete items where a list aids readability more than prose would. Ask: would converting this to prose produce a run-on sentence that is harder to scan? If yes, keep the list.
- [ ] Every bullet item is a complete sentence. No fragments, `**Term** — explanation` pairs, `**Term**: explanation` pairs, or `Term: explanation` pairs are permitted. The term must be grammatically integrated: write `**Fabrica** is the DOI registration service`, not `**Fabrica**: the DOI registration service`.
- [ ] Do not convert a readable list of diverse items to prose just to avoid bullets. Readability takes precedence.
- [ ] Exception: Connections section uses label:value bullets. These are always permitted.
- [ ] Exception: Resources section uses URL bullets. These are always permitted.

### Accuracy

**Epistemic confidence** *(see [Accuracy and Verification](#accuracy-and-verification) for full definitions)*
- [ ] Every specific claim (a format name, submission requirement, count, date, governance relationship) traces back to a primary source consulted for this node
- [ ] Claims not yet verified use hedged language: "typically", "commonly", "in many cases"
- [ ] No claim asserts specifics on the basis of memory, inference, or plausibility alone
- [ ] If uncertain whether a claim is accurate, omit it or flag it with a `_to be confirmed_` note rather than stating it confidently

**Governance claims** *(most error-prone area)*
- [ ] `Governed by` is used only when verified from the governing body's own documentation, not inferred from endorsement or historical association.
- [ ] Regulatory and governance claims use precise vocabulary: `mandated` / `designated` / `recommended` / `used by` / `aligned with`
- [ ] No claim uses "mandated" on the basis of secondary sources. The primary legislative text must have been read.
- [ ] No claim has been copied from another vault node without independent verification

**Quantitative figures**
- [ ] All quantitative figures include an approximate date: "over 500 data sources as of 2024" not "500+ data sources"
- [ ] Exception: structurally stable figures (e.g. the number of FAIR principles) do not need a date

**Individuals**
- [ ] No individuals named in body text, including founders and funders
- [ ] Academic credit expressed via DOI citation in Resources, not in node prose

### Links

- [ ] Every `[[wikilink]]` in the node represents a direct relationship fitting one of the types in the [Link Discipline](#link-discipline) table
- [ ] No link exists solely because the two nodes share a domain, appear in the same workflows, or are associated through a common third node
- [ ] No comparison or analogy is expressed as a wikilink (`similar to [[X]]`, `the European counterpart of [[Y]]`). Rewrite in plain text or remove.
- [ ] Every line in the Connections section uses a relationship label from the controlled vocabulary and contains a wikilink. Unlabelled or unlinked lines must be removed.
- [ ] If a proposed link does not fit any label in the taxonomy: convert to plain text or remove

### Perspective

- [ ] No sentence in the body of a non-ICM node describes the entity in terms of its relevance to ICM or the Paris Brain Institute
- [ ] ICM connections are expressed only via `icm/uses` / `icm/participates` tags or a specific Connections line, not in prose.
- [ ] If ICM-centric language is found: remove the sentence entirely, or move the connection to frontmatter tags
- [ ] ICM-related entities in Connections lines of non-ICM nodes must pass the link discipline test. `Partner: [[Paris Brain Institute]]` is not valid unless it is a named direct dependency, not contextual usage.

### Software tools

- [ ] No software tool (library, converter, pipeline, viewer) is bolded, wikilinked, or listed in `sources`
- [ ] Tool names appearing in plain text as contextual illustration are acceptable: `"converted via dcm2niix"`
- [ ] If a tool is given the same weight as a vault entity, either remove it or create a node for it in `Platforms`

---

## Publishing Checklist

Before publishing a new node:

- [ ] Frontmatter is complete and valid YAML (no wikilinks in YAML values)
- [ ] Title follows the naming convention (abbreviation-primary or name-primary)
- [ ] Overview is written in prose, not bullet points
- [ ] Descriptive sections use prose sentences, not `**Term** — explanation` or `**Term**: explanation` bullets
- [ ] `## Connections` section includes wikilinks to related vault nodes
- [ ] All cross-references use `[[wikilinks]]` to existing vault nodes
- [ ] `icm/uses` or `icm/participates` tag added only if substantiated
- [ ] Node added to the relevant section of `_<Directory>.md`
- [ ] Abbreviations, acronyms, and significant aliases added to `Glossary.md` in alphabetical order
- [ ] Relevant thematic and geographic Perspectives reviewed; node added as inline text where it adds value to a reader navigating that perspective
- [ ] All quantitative figures include an approximate date (e.g. "as of 2024")
- [ ] `verified: true` set after fact-check pass; Resources section contains the primary URLs consulted
- [ ] No software tools appear as bolded terms, wikilinks, or `sources` entries. Tool names in plain prose are acceptable.
- [ ] Every specific claim has been verified against a primary source. No specifics are asserted on the basis of memory or inference alone.

---

## Worked Example

The following is a correctly formatted node for reference. It is not a real vault entry.

```markdown
---
name: "Brain Imaging Data Structure"
aliases: [BIDS]
website: "https://bids.neuroimaging.io"
status: active
founded: 2016
parent_org: "INCF"
tags:
  - type/standard
  - domain/neuroimaging
  - domain/electrophysiology
  - icm/uses
verified: true
last_reviewed: 2024-11-01
publish: true
---

# BIDS — Brain Imaging Data Structure

## Overview
BIDS is a community-driven specification for organising and describing neuroimaging and electrophysiology data. Introduced in 2016 to address the lack of a common file and metadata convention across neuroimaging labs, it defines folder structures, file naming rules, and JSON sidecar metadata for MRI, EEG, MEG, and related modalities. INCF formally endorses BIDS and hosts the governance process, though the standard itself is maintained by its community of contributors. BIDS has become a de facto requirement for data sharing via major repositories such as OpenNeuro.

## Scope
BIDS covers MRI, fMRI, EEG, MEG, iEEG, PET, and microscopy modalities as of 2024, with extension proposals managed through a public BEP (BIDS Extension Proposal) process. Conversion tools such as dcm2niix and MNE-BIDS exist to transform raw data into BIDS-compliant form, though these are not themselves vault entities.

## Connections
- Endorsed by: [[INCF]]
- Required by: [[OpenNeuro]]
- Integrates with: [[DANDI Archive]]

## Resources
- https://bids.neuroimaging.io
- https://bids-specification.readthedocs.io
- https://doi.org/10.1038/sdata.2016.44
```
