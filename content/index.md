---
title: Overview
type: MOC
aliases:
  - Open Neuroscience Graph
  - ONG
  - MOC
tags:
  - MOC
  - type/MOC

---

# Open Neuroscience Graph

Welcome to the Open Neuroscience Graph, a map of the open science ecosystem for neuroscience. It covers the data standards, platforms, repositories, infrastructures, policies, and governance bodies that shape the field today, with [[FAIR Principles]] as the shared technical framework running through all of them. Whether you are a researcher, data steward or developer, the aim is to make this landscape navigable by representing each component as a node with clear connections and a consistent description. The graph covers the full international open neuroscience ecosystem, with particular depth in the French and European context.

## Browse by directory

The graph is organised across five directories, each with a dedicated sub-MOC with a full alphabetical index of its nodes.

- [[_Actors|Actors]] covers research institutes, consortia, initiatives, biobanks and core facilities.
- [[_Standards|Standards]] covers data format standards, terminologies, ontologies and metadata frameworks.
- [[_Platforms|Platforms]] covers repositories, data platforms and clinical data capture systems.
- [[_Governance|Governance]] covers national and European infrastructures, policies, working groups and frameworks.
- [[_Perspectives|Perspectives]] covers curated overviews of the ecosystem, both by geography (France, Europe, UK, Germany, Netherlands, North America, Australia, Japan) and by domain (neuroimaging, electrophysiology, genomics, health data, reproducibility, and more).

## Node structure

Every node uses a combination of YAML fields and prefixed tags:

| Kind | Key | Values / Notes |
| --- | --- | --- |
| tag | `type/` | [[tags/type/standard\|standard]] · [[tags/type/terminology\|terminology]] · [[tags/type/framework\|framework]] · [[tags/type/platform\|platform]] · [[tags/type/repository\|repository]] · [[tags/type/infrastructure\|infrastructure]] · [[tags/type/facility\|facility]] · [[tags/type/institute\|institute]] · [[tags/type/consortium\|consortium]] · [[tags/type/initiative\|initiative]] · [[tags/type/working-group\|working-group]] · [[tags/type/policy\|policy]] · [[tags/type/biobank\|biobank]] · [[tags/type/perspective\|perspective]] |
| tag | `domain/` | [[tags/domain/neuroimaging\|neuroimaging]] · [[tags/domain/electrophysiology\|electrophysiology]] · [[tags/domain/clinical\|clinical]] · [[tags/domain/genomics\|genomics]] · [[tags/domain/multimodal\|multimodal]] · [[tags/domain/bioimaging\|bioimaging]] · [[tags/domain/behavior\|behavior]] · [[tags/domain/health\|health]] · [[tags/domain/reproducibility\|reproducibility]] |
| field | `name` | Full official name |
| field | `aliases` | Acronyms and alternate names, used for wikilink resolution |
| field | `website` | Primary URL |
| field | `status` | `active` · `legacy` · `proposed` |
| field | `founded` | Year as integer |
| field | `parent_org` | Plain text only — no wikilinks in YAML |
| field | `verified` | `true` after a fact-check pass against primary sources |
| field | `last_reviewed` | ISO date (`YYYY-MM-DD`) |
| tag | `icm/` | [[tags/icm/uses\|uses]] · [[tags/icm/participates\|participates]] |

Tag values link to browsable index pages listing all nodes with that tag. Combining tag pages in separate browser tabs gives the closest equivalent to faceted search.
