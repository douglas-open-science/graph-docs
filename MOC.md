---
type: MOC
aliases:
  - Open Neuroscience Graph
  - ONG
tags:
  - MOC
---

# Open Neuroscience Graph

Welcome to the Open Neuroscience Graph, a map of the open science ecosystem for neuroscience. It covers the data standards, platforms, repositories, infrastructures, policies, and governance bodies that shape the field today, with [[FAIR Principles]] as the shared technical framework running through all of them. Whether you are a researcher, data steward or developer, the aim is to make this landscape navigable by representing each component as a node with clear connections and a consistent description. The graph covers the full international open neuroscience ecosystem, with particular depth in the French and European context.

## Browse by directory

The graph is organised across five directories, each with a dedicated sub-MOC with a full alphabetical index of its nodes.

- [[_Actors]] covers research institutes, consortia, initiatives, biobanks and core facilities.
- [[_Standards]] covers data format standards, terminologies, ontologies and metadata frameworks.
- [[_Platforms]] covers repositories, data platforms and clinical data capture systems.
- [[_Governance]] covers national and European infrastructures, policies, working groups and frameworks.
- [[_Landscapes]] covers regional open neuroscience ecosystems by country and continent.

## Structural axes

### French open science policy
[[Ouvrir la Science]] drives French open science mandates, implemented through [[ANR Open Science Policy]], [[CNRS Open Science]], and [[Inserm Open Science]], directing deposits to [[HAL]] (publications), [[Recherche Data Gouv]] (data), and [[Software Heritage]] (code), with [[OPIDoR]] providing the DMP infrastructure. These align upward to [[EOSC]] and [[OpenAIRE]] at the European level, and to the [[UNESCO Open Science Recommendation]] and [[cOAlition S]] at the global level.

### French-to-global infrastructure
[[France Life Imaging]], [[France BioImaging]], [[IFB]], [[NeurATRIS]], and [[France Génomique]] are the French national research infrastructures connecting upward to their European counterparts ([[Euro-BioImaging]], [[ELIXIR]], [[EATRIS]], [[EOSC]]), which in turn participate in global networks including [[GA4GH]], [[INCF]], and [[RDA]]. Individual platforms are labelled and funded through [[IBiSA]], which feeds into the [[INBS]] umbrella. At the institute level, European neurodegeneration research alliances including [[CURE-ND]] and [[JPND]] link institutes such as [[DZNE]], [[UK DRI]], [[Mission Lucidity]], and [[Paris Brain Institute]] across borders.

### Neuroimaging data
[[BIDS]] is the organising standard for neuroimaging datasets, governing file structure and metadata across MRI, PET, and related modalities. [[CATI]] handles multisite MRI harmonisation for large cohort studies across French and European sites. Open neuroimaging data is deposited in [[OpenNeuro]] and [[EBRAINS]], with [[NeuroVault]] hosting statistical maps and atlases. The [[Human Connectome Project]] and [[ADNI]] are landmark open neuroimaging cohorts. Large-scale federated neuroimaging meta-analysis is coordinated through the [[ENIGMA Consortium]].

### Electrophysiology and neurophysiology data
[[NWB]] and [[BIDS]] together form the open data infrastructure for electrophysiology: [[BIDS]] organises EEG, MEG, and iEEG datasets using [[EDF]] and [[BrainVision]] as accepted file formats, while [[NWB]] is the rich single-file format for neurophysiology recordings. [[EDF]] is a widely used clinical EEG format. The [[IBL]] and the [[Allen Institute for Brain Science]] are major global producers of open neurophysiology datasets. [[HED]] provides structured event annotation across both [[BIDS]] and [[NWB]]. [[Neo]] is an open-source Python object model and I/O library for reading electrophysiology data across a wide range of proprietary and open formats.

### Cognitive and behavioural neuroscience
Cognitive and behavioural neuroscience lacks the unified data standard that [[BIDS]] and [[NWB]] provide for imaging and electrophysiology. [[Cognitive Atlas]] provides a controlled vocabulary of cognitive processes and experimental tasks, with [[Neurosynth]] operationalising this link at scale by mapping activation coordinates from thousands of fMRI publications to Cognitive Atlas terms. [[NBO]] (Neurobehavior Ontology) covers behavioural and neurological phenotypes across species. [[HED]] provides structured event annotation at the trial level, applicable to any paradigm producing time-stamped events.

### Microscopy and bioimaging
[[OME File Formats]] (OME-TIFF and OME-Zarr) are the open standards for biological microscopy data, produced by the [[OME]] consortium and implemented through the [[OMERO]] image management platform. Data quality and metadata are governed through [[QUAREP-LiMi]] and [[REMBI]]. Reference datasets from published studies are curated in [[IDR]], while [[BioImage Archive]] serves as the broad-intake archive for all biological image data submitted under open access mandates. National platforms are federated through [[France BioImaging]] and its European counterpart [[Euro-BioImaging]], with [[GT-GeDeM]] coordinating FAIR data management practices for microscopy platforms in France.

### Genomics and single-cell data
Genomic sequencing produces data at three successive levels, each with its own formats and repositories. Raw reads ([[FASTQ]]) are the direct sequencer output and are deposited in open archives ([[ENA]], [[DDBJ]], [[SRA]]) or in controlled-access repositories ([[EGA]], [[dbGaP]]) for sensitive human data. Aligned reads ([[SAM-BAM-CRAM]]) are produced by mapping FASTQ reads to a reference genome and are the working format for all downstream analyses. Human BAM/CRAM is typically archived in [[EGA]] or [[dbGaP]] under controlled access. Variants ([[VCF]]) are derived from aligned reads by variant calling and represent an anonymised, aggregate summary that can usually be shared openly. They are deposited in [[EVA]] (Europe) or [[dbSNP]] (US). [[VRS]] (Variant Representation Specification) is the [[GA4GH]] standard for computationally precise, globally unique variant identifiers that complement VCF notation across genome builds. For expression studies, the endpoint is count matrices rather than VCF, deposited in [[NCBI GEO]] (open) or [[EGA]] (controlled access). All of these are governed by [[GA4GH]] standards for data access and interoperability. Single-cell data uses [[AnnData]] as the exchange format and [[Cell Ontology]] for cell type annotation, with [[BICAN]] providing the international cell atlas reference and [[CELLxGENE]] the primary open portal for exploration and download.

### Rare disease and phenotyping
[[HPO]] and [[ORDO]] are widely adopted phenotyping standards for rare neurological disease. [[HPO]] is the primary phenotype vocabulary in [[Phenopackets]], the [[GA4GH]] standard for computable genotype-phenotype data exchange. [[ClinVar]] is the NCBI reference database for variant pathogenicity classifications, curated by [[ClinGen]] expert panels covering hereditary neurological diseases. [[MONDO]] harmonises disease classifications across [[ICD-10]], [[OMIM]], and [[ORDO]] into a single hierarchy. [[BBMRI-ERIC]] promotes [[Phenopackets]] and [[OMOP CDM]] for cross-biobank discoverability across European biobank networks.

### Health data and interoperability
[[OMOP CDM]], [[HL7 FHIR]], and [[SNOMED CT]] are the interoperability standards connecting hospital clinical data warehouses such as [[EDS AP-HP]], national health data platforms such as [[Health Data Hub]] and [[SNDS]], and the European [[EHDS]]. The OMOP vocabulary draws on [[ICD-10]], [[LOINC]], [[RxNorm]], and [[CCAM]] as source terminologies. [[OMOP CDM]] is maintained by [[OHDSI]] and promoted by [[BBMRI-ERIC]] for cross-biobank data standardisation across Europe.

### Clinical trials
[[CDISC]] (SDTM, ADaM, CDASH) is the standard for clinical trial data required for regulatory submissions to the FDA and EMA (the US and European medicines regulators). It is the data infrastructure for interventional research conducted through [[ECRIN]] and [[NeurATRIS]]. Trial registration is mandatory in [[ClinicalTrials.gov]] and the EU [[CTIS]]. Individual patient data from completed trials can be shared via platforms such as [[VIVLI]] and [[YODA Project]].

### Data description and discoverability
Making data FAIR requires description at two levels: the experiment and the repository. At the experiment level, [[OBI]] provides a formal vocabulary for study design and protocols. [[NIDM]] represents the full neuroimaging research workflow as a machine-readable provenance graph built on [[PROV-O]]. [[UBERON]] provides cross-species anatomical annotation used across repositories and standards for brain region labelling. At the repository and infrastructure level, [[DCAT]] is the W3C catalogue vocabulary underpinning dataset discoverability across [[EOSC]] and [[Recherche Data Gouv]]. [[Dublin Core]] provides a widely adopted base metadata layer across repositories. Persistent identifiers complete the picture: [[ROR]] identifies institutions, [[ORCID]] identifies researchers, [[RRID]] identifies research resources and core facilities, and [[DataCite]] assigns DOIs to datasets and software through its Fabrica registration service (doi.datacite.org), with the DataCite Metadata Schema (schema.datacite.org) defining how those objects are described.

### Reproducibility and provenance
[[GFRN]] coordinates national reproducibility networks including the [[Ouvrir la Science]]-aligned French network (RFRR), advocating for open and rigorous research practices across disciplines. [[OSF]] provides the pre-registration and registered reports infrastructure through which researchers commit study designs and analysis plans before data collection, reducing publication bias. The technical infrastructure for computational reproducibility centres on [[ReproNim]], which develops [[NIDM]] as its primary provenance standard, built formally on [[PROV-O]], and integrates [[DataLad]] for distributed dataset versioning and re-executable analysis workflows. [[BrainLife.io]] implements this stack in a cloud environment, applying automatic provenance tracking to neuroimaging pipelines run against [[BIDS]]-organised data from [[OpenNeuro]] and [[DANDI Archive]]. Together, [[PROV-O]], [[NIDM]], and [[DataLad]] constitute the provenance layer that makes computational workflows machine-readable and re-executable independent of local infrastructure.

### Study registration and data management planning
Open science mandates require that studies are registered and data management planned before data collection begins. [[OSF]] supports pre-registration and registered reports, reducing publication bias by committing hypotheses and analysis plans in advance. For clinical trials, registration in [[ClinicalTrials.gov]] or the EU [[CTIS]] is legally mandatory. [[OPIDoR]] provides the French national infrastructure for data management plans, aligned with [[ANR Open Science Policy]] and [[FAIR Principles]].


## Node structure

Every node uses a lean, non-redundant YAML frontmatter schema. The following fields and values are used:

| Field                    | Values                                                                                                                                                            |
| ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `type`                   | `standard` `terminology` `framework` `platform` `repository` `infrastructure` `facility` `institute` `consortium` `initiative` `working-group` `policy` `biobank` |
| `domain`                 | `neuroimaging` `electrophysiology` `clinical` `genomics` `multimodal` `bioimaging` `behavior` `health`                                                           |
| `scope`                  | `french` `european` `international`                                                                                                                               |
| `tags: icm/uses`         | ICM operationally uses this standard, platform or tool                                                                                                            |
| `tags: icm/participates` | ICM is an active member or participant in this body                                                                                                               |

The `domain` values map to the structural axes above as follows. `multimodal` covers nodes that span several domains and is not tied to a single axis.

| Axis | `domain` value(s) |
| ---- | ----------------- |
| Neuroimaging data | `neuroimaging` |
| Electrophysiology and neurophysiology data | `electrophysiology` |
| Cognitive and behavioural neuroscience | `behavior` |
| Microscopy and bioimaging | `bioimaging` |
| Genomics and single-cell data | `genomics` |
| Rare disease and phenotyping | `genomics` `clinical` |
| Health data and interoperability | `health` `clinical` |
| Clinical trials | `clinical` |
| Reproducibility and provenance | `reproducibility` |
| Cross-domain | `multimodal` |

For naming conventions and writing style guidance, see the [README](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/README.md).

## Get involved

See [[CONTRIBUTE]] for how to use, adapt, or contribute to this graph.
