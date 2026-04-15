---
type: MOC
aliases:
  - Open Science Hub
  - Open Science Neuroscience Index
tags:
  - MOC
dg-publish: true
dg-home: true
---
---

# Map of Content

This page maps the **open science** ecosystem for neuroscience: the frameworks, data standards, platforms, infrastructure and working groups that together make up the field. The aim is to make the landscape navigable by making explicit the dependencies and convergences between its many actors. The graph is anchored at the [Paris Brain Institute](https://icm-institute.org/) (ICM) and its French and European research infrastructure context, but extends outward to cover the broader international open neuroscience ecosystem and is open to further expansion.

A few structural axes orient the graph: ICM sits within a set of French national infrastructures ([[France Life Imaging]], [[France BioImaging]], [[IFB]], [[NeurATRIS]]) that connect upward to their European counterparts ([[Euro-BioImaging]], [[ELIXIR]], [[EATRIS]], [[EOSC]]). On the standards side, [[BIDS]] and [[NWB]] form the spine of open neuroimaging and neurophysiology data, implemented across repositories such as [[OpenNeuro]], [[DANDI Archive]] and [[EBRAINS]]. In the clinical domain, [[OMOP CDM]], [[HL7 FHIR]] and [[SNOMED CT]] are the interoperability standards connecting [[AP-HP]], the [[Health Data Hub]] and the [[EHDS]].


---

## Index

The graph is organised across four directories, each with a dedicated sub-MOC with a full alphabetical index of its nodes.

- [[_Actors]] — consortia, institutes, initiatives, biobanks and ICM core facilities
- [[_Standards]] — data format standards, terminologies, ontologies and metadata frameworks
- [[_Platforms]] — repositories, data platforms and clinical data capture systems
- [[_Governance]] — national and European infrastructures, policies, working groups and frameworks

---

## Frontmatter Schema

Every node uses a lean, non-redundant YAML frontmatter schema. The following fields and values are used:

| Field                    | Values                                                                                                                                                            |
| ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `type`                   | `standard` `terminology` `framework` `platform` `repository` `infrastructure` `facility` `institute` `consortium` `initiative` `working-group` `policy` `biobank` |
| `domain`                 | `neuroimaging` `electrophysiology` `clinical` `genomics` `multimodal` `bioimaging` `computational` `behavior` `health`                                            |
| `scope`                  | `french` `european` `international`                                                                                                                               |
| `tags: icm/uses`         | ICM operationally uses this standard, platform or tool                                                                                                            |
| `tags: icm/participates` | ICM is an active member or participant in this body                                                                                                               |

---
## Contributing

The graph is built as an [Obsidian](https://obsidian.md/) vault and openly available in the [git repository](https://gitlab.com/icm-institute/dac/opensciencegraph). Contributions, corrections and suggestions are welcome — open an issue or pull request there, or [email me](mailto:stephen.whitmarsh@icm-institute.org) directly.

In open science perhaps more than anywhere else, this quote by W.B. Yeats rings true:

> *There are no strangers here, just friends you haven't met yet*

## TODO
add https://dbgap.ncbi.nlm.nih.gov/home/ and clarify its requirement for human data (controlled access) 
add link in IFB: https://www.ifb-elixir.fr/ifb-elixir-fr/nos-plateformes/dac/
Groupement d'Intérêt Scientifique IFB (It's a kind of structure like UMR, UAR, GDR...)