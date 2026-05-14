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
# Open Neuroscience Graph
Welcome to Open Neuroscience Graph, a map of the open science ecosystem for neuroscience. Are you lost? This is why this site is here! It covers the data standards, platforms, repositories, infrastructures, policies, and governance bodies that shape the field today. Whether you are a researcher, data steward or developer, this site can help you understand and navigate the ecosystem.

## Scope
The graph aims to cover the full (global) **open neuroscience** ecosystem. However, it currently maintains a particular depth in the French and European context, due to my physical location. However, there are systemic issues in [(br)open science](https://www.bps.org.uk/psychologist/bropenscience-broken-science) as well. Please feel free to contact me if you have content to make this graph (and the field) more inclusive.

## Open neuroscience as an interconnected network
Each entity is a "node" in the open science network, or "graph". The connections between nodes reflect real relationships: a platform implements a standard, an infrastructure endorses a policy, and a repository uses a file format. The graph view (top right in most pages) makes these connections visible (and you can click them to navigate). 

## Open neuroscience abbreviations...
What's up with all these abbreviations? Lost already? Then check the [[glossary]].

## Navigating by directory
Nodes are organised across directories, each with a curated summary.

| Directory                       | Description                                                                |
| ------------------------------- | -------------------------------------------------------------------------- |
| [[_Actors\|Actors]]             | Research institutes, consortia, initiatives, biobanks and core facilities. |
| [[_Standards\|Standards]]       | Data format standards, terminologies, ontologies, and metadata frameworks  |
| [[_Platforms\|Platforms]]       | Repositories, data platforms, and clinical data capture systems            |
| [[_Governance\|Governance]]     | (Inter-)national infrastructures, policies, working groups, and frameworks |
| [[_Perspectives\|Perspectives]] | Overviews by geography and research or data domain.                        |

## Navigating by tags
Each node is tagged with the type of entity (`#type/`), and its research domain or topic (`domain/`). Use these tags to filter and slice across the graph. Clicking any tag opens an index of all tagged nodes. 

### Entity type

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

### Research or data domain

| Value                                                       | Description                                                                         |
| ----------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| [[tags/domain/neuroimaging\|domain/neuroimaging]]           | MRI, fMRI, PET, and related structural or functional brain imaging                  |
| [[tags/domain/electrophysiology\|domain/electrophysiology]] | EEG, MEG, iEEG, LFP, and multi-electrode or single-unit recordings                  |
| [[tags/domain/clinical\|domain/clinical]]                   | Clinical trials, patient registries, health data, and regulated research settings   |
| [[tags/domain/genomics\|domain/genomics]]                   | DNA/RNA sequencing, variant data, single-cell omics, and multi-omics                |
| [[tags/domain/multimodal\|domain/multimodal]]               | Entities spanning multiple domains; serves as a catch-all (under review)            |
| [[tags/domain/bioimaging\|domain/bioimaging]]               | Light microscopy, electron microscopy, and biological imaging                       |
| [[tags/domain/behavior\|domain/behavior]]                   | Behavioural, cognitive, and psychophysiological measurements                        |
| [[tags/domain/health\|domain/health]]                       | Health data infrastructure, interoperability standards, and health data governance  |
| [[tags/domain/reproducibility\|domain/reproducibility]]     | Open code, workflow management, provenance tracking, and replication infrastructure |

### Additional tags
The `icm/` tag is used to map our institute onto this graph, but can be ignored.

| Value                                       | Description                                            |
| ------------------------------------------- | ------------------------------------------------------ |
| [[tags/icm/uses\|icm/uses]]                 | ICM actively uses this resource                        |
| [[tags/icm/participates\|icm/participates]] | ICM participates in this initiative or governance body |

## Navigating with Dataview
Each node has a YAML frontmatter that are to search and maintain the database using queries via the Dataview [Obsidian](https://obsidian.md/) plugin. These fields are not rendered on the published site. The fields are shown below. For further explanation and examples see [DATAVIEW.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/DATAVIEW.md)

| Field           | Description                                                                                                                                      |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `name`          | Full official name                                                                                                                               |
| `aliases`       | Acronyms and alternate names; used for wikilink resolution so that e.g. `[[BIDS]]` and `[[Brain Imaging Data Structure]]` both resolve correctly |
| `website`       | Primary URL                                                                                                                                      |
| `status`        | `active` · `legacy` · `proposed`                                                                                                                 |
| `founded`       | Year as integer                                                                                                                                  |
| `parent_org`    | Parent organisation — plain text only, no wikilinks in YAML                                                                                      |
| `verified`      | `true` once all claims have been checked against primary sources                                                                                 |
| `last_reviewed` | Date of last fact-check pass (`YYYY-MM-DD`)                                                                                                      |

## Contributing
Technical details, rules and conventions are documented in [CONTRIBUTING.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTING.md) for those who would like to know more, or who would like to contribute.

## Citing
Please cite this work as:
Whitmarsh, S. (2026). Open Neuroscience Graph. Zenodo. https://doi.org/10.5281/zenodo.20181901

## License
This work is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Copyright (c) 2026 Stephen Whitmarsh, Paris Brain Institute. See [LICENSE.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/LICENSE.md) for the full terms.
