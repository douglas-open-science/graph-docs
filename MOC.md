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

# Map of Content

This page maps the **open science** ecosystem for neuroscience: the frameworks, data standards, platforms, infrastructure, initiatives and working groups that together make up the field. The aim is to make the landscape navigable by making explicit the dependencies and convergences between its many nodes. The graph is anchored at the [[Paris Brain Institute]] and its French and European research infrastructure context, but extends outward to cover the broader international open neuroscience ecosystem and is open to further expansion.

## Structural axes

**French-to-European infrastructure.** [[Paris Brain Institute]] sits within a set of French national infrastructures ([[France Life Imaging]], [[France BioImaging]], [[IFB]], [[NeurATRIS]]) that connect upward to their European counterparts ([[Euro-BioImaging]], [[ELIXIR]], [[EATRIS]], [[EOSC]]). The labelling and quality framework for [[Paris Brain Institute|ICM]]'s own platforms ([[CENIR]], [[iGENSEQ]], [[Banque ADN et Cellules]]) runs through [[IBiSA]], which feeds into the [[INBS]] umbrella.

**Neuroimaging and neurophysiology standards.** [[BIDS]] and [[NWB]] form the spine of open neuroimaging and neurophysiology data, governed by [[INCF]] and implemented across repositories such as [[OpenNeuro]], [[DANDI Archive]], and [[EBRAINS]]. [[CATI]] handles multisite MRI harmonisation for [[Paris Brain Institute|ICM]]-associated cohorts such as MEMENTO, INSIGHT-preAD, and iShare, with [[CENIR]] as [[Paris Brain Institute|ICM]]'s acquisition platform.

**Health data and interoperability.** [[OMOP CDM]], [[HL7 FHIR]], and [[SNOMED CT]] are the interoperability standards connecting [[AP-HP]] and the [[EDS AP-HP]], the [[Health Data Hub]], the [[SNDS]], and the [[EHDS]]. The OMOP vocabulary draws on [[ICD-10]], [[LOINC]], [[RxNorm]], and [[CCAM]] as source terminologies. [[OMOP CDM]] is maintained by [[OHDSI]], which also provides analytical tooling (ATLAS, ACHILLES, and the HADES R package suite) used operationally at both [[EDS AP-HP]] and [[Health Data Hub]].

**Clinical trials.** [[CDISC]] (SDTM, ADaM, CDASH) is the standard for clinical trial data required for regulatory submissions to the FDA and EMA (the US and European medicines regulators). It is the data infrastructure for interventional research conducted through [[ECRIN]] and [[NeurATRIS]], and governs trial data in studies running at [[CIC Neurosciences]] at [[Paris Brain Institute]].

**Genomics and single-cell data.** [[iGENSEQ]] produces sequencing data deposited in [[NCBI GEO]] (open) or [[EGA]] and [[dbGaP]] (controlled access), governed by [[GA4GH]] standards for data access and interoperability. Single-cell data aligns with [[AnnData]] and [[Cell Ontology]], with [[BICAN]] providing the international cell atlas reference.

**Open science policy.** [[Ouvrir la Science]] drives French open science mandates, implemented through [[ANR Open Science Policy]], [[CNRS Open Science]], and [[Inserm Open Science]], directing deposits to [[HAL]] (publications), [[Recherche Data Gouv]] (data), and [[Software Heritage]] (code), with [[OPIDoR]] providing the DMP infrastructure. These align upward to [[EOSC]] and [[OpenAIRE]] at the European level.

**Rare disease and phenotyping.** [[HPO]] and [[ORDO]] are the primary phenotyping standards for rare neurological disease. [[HPO]] is used for phenotype annotation in controlled-access genomic repositories ([[EGA]], [[dbGaP]]) and linked through [[Phenopackets]] for genotype-phenotype association. [[MONDO]] harmonises disease classifications across [[ICD-10]], [[OMIM]], and [[ORDO]] into a single hierarchy. [[BBMRI-ERIC]] promotes [[Phenopackets]] and [[OMOP CDM]] for cross-biobank discoverability, a network in which [[Paris Brain Institute|ICM]]'s [[Banque ADN et Cellules]] participates as a CRB (Centre de Ressources Biologiques, biological resource centre).

**International neuroscience community.** [[INCF]] coordinates standards governance across [[BIDS Steering Group]], [[NWB Working Group]], and [[INCF Working Groups]]. [[Paris Brain Institute|ICM]] participates in [[ENIGMA Consortium]] for federated neuroimaging meta-analysis and in [[CURE-ND]] and [[JPND]] for European neurodegeneration research alliances, with counterpart institutes including [[DZNE]], [[UK DRI]], and [[Human Brain Project]]/[[EBRAINS]].


## Browse by directory

The graph is organised across four directories, each with a dedicated sub-MOC with a full alphabetical index of its nodes.

- [[_Actors]] — consortia, institutes, initiatives, biobanks and ICM core facilities
- [[_Standards]] — data format standards, terminologies, ontologies and metadata frameworks
- [[_Platforms]] — repositories, data platforms and clinical data capture systems
- [[_Governance]] — national and European infrastructures, policies, working groups and frameworks

## Node structure

Every node uses a lean, non-redundant YAML frontmatter schema. The following fields and values are used:

| Field                    | Values                                                                                                                                                            |
| ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `type`                   | `standard` `terminology` `framework` `platform` `repository` `infrastructure` `facility` `institute` `consortium` `initiative` `working-group` `policy` `biobank` |
| `domain`                 | `neuroimaging` `electrophysiology` `clinical` `genomics` `multimodal` `bioimaging` `computational` `behavior` `health`                                            |
| `scope`                  | `french` `european` `international`                                                                                                                               |
| `tags: icm/uses`         | ICM operationally uses this standard, platform or tool                                                                                                            |
| `tags: icm/participates` | ICM is an active member or participant in this body                                                                                                               |

### Node naming conventions

Node titles follow one of two patterns depending on how the entity is referred to in practice:

**Abbreviation-primary nodes** are entities that practitioners consistently refer to by their abbreviation in conversation and writing. These use the format `# ABBREVIATION — Full Name` (e.g. `# BIDS — Brain Imaging Data Structure`, `# OMOP CDM — Common Data Model`). The abbreviation is the primary identifier; the full name is provided for context.

**Name-primary nodes** are entities known primarily by their full name. These use the format `# Full Name` with any abbreviation noted in parentheses if useful (e.g. `# Paris Brain Institute`, `# Alzheimer's Disease Ontology (ADO)`, `# OBO Foundry`). Forcing an abbreviation onto these nodes would reduce rather than improve clarity.

The test is simple: what would a domain expert say in conversation? “Have you deposited in DANDI?” vs “Is this covered by the Health Data Hub?” — the answer is usually unambiguous. Wikilinks throughout the vault use whatever form matches the node’s primary identifier.

## Get involved

The graph is built as an [Obsidian](https://obsidian.md/) vault, published [here](https://publish.obsidian.md/openscience), and openly available in the [git repository](https://gitlab.com/icm-institute/dac/opensciencegraph). Contributions, corrections and suggestions are welcome. Just open an issue or pull request there, or [email me](mailto:stephen.whitmarsh@icm-institute.org) directly. In open science perhaps more than anywhere else, this quote by W.B. Yeats rings true:

> *There are no strangers here, just friends you haven't met yet*

