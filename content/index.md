---
title: Open Neuroscience Graph
description: "Knowledge graph of the open neuroscience ecosystem: data standards, platforms, repositories, policies, and governance bodies, with depth in France and Europe."
hideInGraph: true
aliases:
  - Open Neuroscience Graph
  - ONG
  - MOC
tags:
  - type/MOC
---
# Open Neuroscience Graph

Open neuroscience depends on many data standards across modalities and across the research cycle, supported by repositories, tools, consortia, working groups and policies that define and coordinate them. It is a global effort. Working out which standard applies to your data, which tool implements which policy, which repositories accept which data, or who maintains what, can be very difficult. The answers are scattered across websites and documents, sometimes in technical or institutional language.

This graph collects that information in one place and maps the connections from principle to policy to implementation to artefact (data or tool). This allows researchers, data stewards, developers and policy-makers to see how the pieces fit together, with each entry explained in plain concise language.

<div class="hero-graph-outer">
<div class="hero-graph-container" data-cfg='{"depth":-1,"drag":true,"zoom":true,"scale":0.9,"repelForce":0.5,"centerForce":0.2,"linkDistance":30,"fontSize":0.6,"opacityScale":1,"showTags":false,"focusOnHover":true,"enableRadial":false,"initialZoom":0.9,"removeTags":[]}'></div>
<button class="global-graph-icon" aria-label="Global Graph">
<svg version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 55 55" fill="currentColor" xml:space="preserve">
<path d="M49,0c-3.309,0-6,2.691-6,6c0,1.035,0.263,2.009,0.726,2.86l-9.829,9.829C32.542,17.634,30.846,17,29,17 s-3.542,0.634-4.898,1.688l-7.669-7.669C16.785,10.424,17,9.74,17,9c0-2.206-1.794-4-4-4S9,6.794,9,9s1.794,4,4,4 c0.74,0,1.424-0.215,2.019-0.567l7.669,7.669C21.634,21.458,21,23.154,21,25s0.634,3.542,1.688,4.897L10.024,42.562 C8.958,41.595,7.549,41,6,41c-3.309,0-6,2.691-6,6s2.691,6,6,6s6-2.691,6-6c0-1.035-0.263-2.009-0.726-2.86l12.829-12.829 c1.106,0.86,2.44,1.436,3.898,1.619v10.16c-2.833,0.478-5,2.942-5,5.91c0,3.309,2.691,6,6,6s6-2.691,6-6c0-2.967-2.167-5.431-5-5.91 v-10.16c1.458-0.183,2.792-0.759,3.898-1.619l7.669,7.669C41.215,39.576,41,40.26,41,41c0,2.206,1.794,4,4,4s4-1.794,4-4 s-1.794-4-4-4c-0.74,0-1.424,0.215-2.019,0.567l-7.669-7.669C36.366,28.542,37,26.846,37,25s-0.634-3.542-1.688-4.897l9.665-9.665 C46.042,11.405,47.451,12,49,12c3.309,0,6-2.691,6-6S52.309,0,49,0z M11,9c0-1.103,0.897-2,2-2s2,0.897,2,2s-0.897,2-2,2 S11,10.103,11,9z M6,51c-2.206,0-4-1.794-4-4s1.794-4,4-4s4,1.794,4,4S8.206,51,6,51z M33,49c0,2.206-1.794,4-4,4s-4-1.794-4-4 s1.794-4,4-4S33,46.794,33,49z M29,31c-3.309,0-6-2.691-6-6s2.691-6,6-6s6,2.691,6,6S32.309,31,29,31z M47,41c0,1.103-0.897,2-2,2 s-2-0.897-2-2s0.897-2,2-2S47,39.897,47,41z M49,10c-2.206,0-4-1.794-4-4s1.794-4,4-4s4,1.794,4,4S51.206,10,49,10z"/>
</svg>
</button>
</div>
<div class="global-graph-outer">
<div class="global-graph-container" data-cfg='{"depth":-1,"drag":true,"zoom":true,"scale":0.9,"repelForce":0.5,"centerForce":0.2,"linkDistance":30,"fontSize":0.6,"opacityScale":1,"showTags":false,"focusOnHover":true,"enableRadial":false,"initialZoom":0.9,"removeTags":[]}'></div>
</div>
<div class="graph-legend">
<span><svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>Actors</span>
<span><svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>Standards</span>
<span><svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,4 4,8 0,4" fill="var(--color-node-platform)"/></svg>Resources</span>
<span><svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>Governance</span>
</div>

## How the graph is wired
Each node is one of these entities in the open science ecosystem, and each connection represents a labelled relationship: a repository *accepts* data in a standard format, a working group *governs* a specification, or a repository is *recommended by* a policy.

The types of relationship are drawn from a controlled vocabulary to support interoperability with other open science registries and knowledge graphs. No single standard covers the multi-level relationships we need, so we combine terms from [[FAIRsharing]], schema.org and [[Dublin Core]], with plain-language explanations where useful. The design and dictionary are in [CONTRIBUTING.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTING.md).

## Directories
The graph currently covers 261 entity nodes organised across four directories, each with a curated summary. A fifth directory, Perspectives, offers 20 overviews organised by geography, data modality, and research theme rather than entity nodes, and a [[Glossary]] provides an A-Z index.

| Directory                                                                                                 | Description                                                                    |
| --------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[_Actors\|Actors]]              | Research institutes, consortia, programmes, biobanks, and research facilities. |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>[[_Standards\|Standards]]     | Data format standards, ontologies, data models, and research protocols.        |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,4 4,8 0,4" fill="var(--color-node-platform)"/></svg>[[_Resources\|Resources]]     | Digital repositories and tools to manage, share, and access research data.     |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>[[_Governance\|Governance]] | Coordinating networks, policies, principles, and working groups.               |
| [[_Perspectives\|Perspectives]]                                                                           | Overviews by geography and research or data domain.                            |

## Tags
Each node is tagged with the type of entity (`#type/`), and its research domain or topic (`domain/`). Clicking any tag opens an index of all tagged nodes. 

### Entity type

| Value | Description |
| ----- | ----------- |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[tags/type/institute\|type/institute]] | Research-performing organisation |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[tags/type/consortium\|type/consortium]] | Multi-institution research collaboration |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[tags/type/programme\|type/programme]] | Time-limited or goal-oriented funded activity |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[tags/type/biobank\|type/biobank]] | Biological or clinical population collection |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><circle cx="4" cy="4" r="4" fill="var(--color-node-actor)"/></svg>[[tags/type/facility\|type/facility]] | Physical or compute service provider with institutional identity |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>[[tags/type/fileformat\|type/fileformat]] | File-level encoding specification |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>[[tags/type/ontology\|type/ontology]] | Controlled vocabulary for annotation |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>[[tags/type/datamodel\|type/datamodel]] | Organisational or relational data structure |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><rect x="0" y="0" width="8" height="8" fill="var(--color-node-standard)"/></svg>[[tags/type/protocol\|type/protocol]] | Research or reporting procedure standard |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,4 4,8 0,4" fill="var(--color-node-platform)"/></svg>[[tags/type/repository\|type/repository]] | Digital archive for depositing and retrieving research outputs |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,4 4,8 0,4" fill="var(--color-node-platform)"/></svg>[[tags/type/tool\|type/tool]] | Software system or digital service for data management or analysis |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>[[tags/type/policy\|type/policy]] | Legal or institutional mandate with enforcement conditions |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>[[tags/type/principles\|type/principles]] | Voluntary normative framework that informs policy |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>[[tags/type/network\|type/network]] | Coordinating or federating body connecting institutions or services |
| <svg class="node-shape" viewBox="0 0 8 8" aria-hidden="true"><polygon points="4,0 8,8 0,8" fill="var(--color-node-governance)"/></svg>[[tags/type/working-group\|type/working-group]] | Community body that develops specifications or governance norms |
| [[tags/type/perspective\|type/perspective]] | Navigational overview, not a discrete entity |
| [[tags/type/MOC\|type/MOC]] | Navigational index or directory listing, not a discrete entity |

### Entity domain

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

## Dataview
Each node has a YAML frontmatter that can be used to make queries via the Dataview [Obsidian](https://obsidian.md/) plugin. These fields are not rendered on the published site. The fields are shown below. For further explanation and examples see [DATAVIEW.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/DATAVIEW.md)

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
The field changes continuously, and so do its standards, tools and actors. The graph changes with it, and will grow as people contribute. The technical details, rules and conventions to contribute can be found in [CONTRIBUTING.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTING.md).

## Citing 
Please cite this work as:
Whitmarsh, S. (2026). Open Neuroscience Graph. Zenodo. https://doi.org/10.5281/zenodo.20181900

## Registrations
- [[FAIRsharing]]: https://fairsharing.org/8243
- [[bio.tools]]: https://bio.tools/open_neuroscience_graph
- w3id: https://w3id.org/openneuroscience/graph

## License
This work is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Copyright (c) 2026 Stephen Whitmarsh. See [LICENSE.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/LICENSE.md) for the full terms.
