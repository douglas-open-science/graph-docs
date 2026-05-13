---
title: Open Neuroscience
description: "Knowledge graph of the open neuroscience ecosystem: data standards, platforms, repositories, policies, and governance bodies, with depth in France and Europe."
type: MOC
hideInGraph: true
aliases:
  - Open Neuroscience Graph
  - ONG
  - MOC
tags:
  - MOC
  - type/MOC

---
# Welcome!

Welcome to Open Neuroscience Graph, a map of the open science ecosystem for neuroscience. It covers the data standards, platforms, repositories, infrastructures, policies, and governance bodies that shape the field today, with [[FAIR Principles]] as the shared technical framework running through all of them. Whether you are a researcher, data steward or developer, the aim is to make this landscape navigable by representing each component as a node with clear connections and a consistent description. 

The graph aims to cover the full international open neuroscience ecosystem. However, it currently maintains a particular depth in the French and European context. This is due to my own proximity, as well as needs, working in a French institutions. However, this is also part of a more systemic issues in [(br)open science.](https://www.bps.org.uk/psychologist/bropenscience-broken-science) Please feel free to contact me if you have content to make this graph (and the field) more inclusive.

## Browse by directory

The graph is organised across five directories. Each directory has a dedicated summary.

- [[_Actors|Actors]] covers research institutes, consortia, initiatives, biobanks and core facilities.
- [[_Standards|Standards]] covers data format standards, terminologies, ontologies and metadata frameworks.
- [[_Platforms|Platforms]] covers repositories, data platforms and clinical data capture systems.
- [[_Governance|Governance]] covers national and European infrastructures, policies, working groups and frameworks.
- [[_Perspectives|Perspectives]] covers curated overviews of the ecosystem, both by geography (France, Europe, UK, Germany, Netherlands, North America, Australia, Japan) and by domain (neuroimaging, electrophysiology, genomics, health data, reproducibility, and more).

## The graph

Except for the summaries (this one included), each page represents a single entity (node) in the open science ecosystem. These pages also show a graph in the top-right corner. The connections in this graph reflect real relationships: a platform implements a standard, an infrastructure endorses a policy, a repository uses a file format. The graph view makes these connections visible and you can click them to navigate. Technical details, rules and conventions are documented in [CONTRIBUTE.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTE.md) for those who would like to know more, or who would like to contribute.

### Navigating by tag

Tags are the primary way to filter and slice across the graph. `type/` tags identify what kind of entity a node is, `domain/` tags identify its subject area. Clicking any tag opens an index of all nodes sharing it. The `icm/` tag is used internally, to map our engagement.

#### tag: type/

| Value                                             | Description                                                                 |
| ------------------------------------------------- | --------------------------------------------------------------------------- |
| [[tags/type/standard\|type/standard]]             | Data format standard or protocol specification                              |
| [[tags/type/terminology\|type/terminology]]       | Controlled vocabulary or coding system                                      |
| [[tags/type/framework\|type/framework]]           | Policy methodology or conceptual framework for open science practice        |
| [[tags/type/platform\|type/platform]]             | Data platform, analysis environment, or clinical data capture system        |
| [[tags/type/repository\|type/repository]]         | Dedicated data archive or submission portal                                 |
| [[tags/type/infrastructure\|type/infrastructure]] | Shared research infrastructure (minimally on national scale)                |
| [[tags/type/facility\|type/facility]]             | Institutional core technology platform or resource centre                   |
| [[tags/type/institute\|type/institute]]           | Research institute, hospital group, or research organisation                |
| [[tags/type/consortium\|type/consortium]]         | Multi-institution research programme or federated collaboration             |
| [[tags/type/initiative\|type/initiative]]         | Time-limited funded programme or project                                    |
| [[tags/type/working-group\|type/working-group]]   | Expert sub-body operating within a standards organisation or infrastructure |
| [[tags/type/policy\|type/policy]]                 | Open science mandate, legal framework, or regulatory instrument             |
| [[tags/type/biobank\|type/biobank]]               | Biospecimen or cohort collection providing data access to researchers       |
| [[tags/type/perspective\|type/perspective]]       | Curated thematic or geographic overview (Perspectives directory only)       |

#### tag: domain/

| Value | Description |
| --- | --- |
| [[tags/domain/neuroimaging\|domain/neuroimaging]] | MRI, fMRI, PET, and related structural or functional brain imaging |
| [[tags/domain/electrophysiology\|domain/electrophysiology]] | EEG, MEG, iEEG, LFP, and multi-electrode or single-unit recordings |
| [[tags/domain/clinical\|domain/clinical]] | Clinical trials, patient registries, health data, and regulated research settings |
| [[tags/domain/genomics\|domain/genomics]] | DNA/RNA sequencing, variant data, single-cell omics, and multi-omics |
| [[tags/domain/multimodal\|domain/multimodal]] | Entities spanning multiple domains; serves as a catch-all (under review — see [TODO.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/TODO.md)) |
| [[tags/domain/bioimaging\|domain/bioimaging]] | Light microscopy, electron microscopy, and biological imaging |
| [[tags/domain/behavior\|domain/behavior]] | Behavioural, cognitive, and psychophysiological measurements |
| [[tags/domain/health\|domain/health]] | Health data infrastructure, interoperability standards, and health data governance |
| [[tags/domain/reproducibility\|domain/reproducibility]] | Open code, workflow management, provenance tracking, and replication infrastructure |

#### tag: icm/

| Value                                       | Description                                            |
| ------------------------------------------- | ------------------------------------------------------ |
| [[tags/icm/uses\|icm/uses]]                 | ICM actively uses this resource                        |
| [[tags/icm/participates\|icm/participates]] | ICM participates in this initiative or governance body |

## YAML frontmatter

YAML fields are only accessible offline, e.g. in Obsidian via Dataview queries. They are not rendered on the published site but enable structured search and maintenance across the vault. For explanation and examples see [DASHBOARD.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/DASHBOARD.md)

| Field | Description |
| --- | --- |
| `name` | Full official name |
| `aliases` | Acronyms and alternate names; used for wikilink resolution so that e.g. `[[BIDS]]` and `[[Brain Imaging Data Structure]]` both resolve correctly |
| `website` | Primary URL |
| `status` | `active` · `legacy` · `proposed` |
| `founded` | Year as integer |
| `parent_org` | Parent organisation — plain text only, no wikilinks in YAML |
| `verified` | `true` once all claims have been checked against primary sources |
| `last_reviewed` | Date of last fact-check pass (`YYYY-MM-DD`) |
