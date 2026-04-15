---
type: MOC
tags:
  - MOC
dg-publish: true
---
# Standards, Terminologies and Ontologies

*[[MOC]]*

This index covers all data format standards, metadata frameworks, terminologies, and ontologies in the graph. Sections follow the data lifecycle from acquisition format through to research data management.

---

## Neuroimaging

- [[BIDS]] — Brain Imaging Data Structure; de facto community standard for neuroimaging datasets
- [[CIFTI]] — surface+volume (greyordinate) format for cortical data; developed by [[Human Connectome Project]]; complements [[NIfTI]]
- [[Cognitive Atlas]] — ontology of cognitive processes and tasks; used by [[NeuroVault]] and [[BIDS]]
- [[DICOM]] — universal clinical imaging format; source format converted to [[NIfTI]]/[[BIDS]]
- [[NIfTI]] — universal processed neuroimaging format (.nii/.nii.gz); pivot between [[DICOM]] and [[BIDS]]
- [[NIDM]] — Neuroimaging Data Model; W3C [[PROV-O]]-based provenance for neuroimaging experiments
- [[openMINDS]] — [[EBRAINS]] metadata framework; required for [[EBRAINS]] data deposit
- [[UBERON]] — cross-species anatomy ontology; brain region annotation in [[EBRAINS]], [[NWB]], [[Allen Institute for Brain Science]]

## Neurophysiology

- [[BrainVision]] — Brain Products three-file EEG format (.vhdr/.vmrk/.eeg); dominant research EEG format; BIDS-accepted
- [[EDF]] — European Data Format; universal clinical EEG, iEEG, and polysomnography format; EDF+ adds annotations
- [[HED]] — Hierarchical Event Descriptors; structured event annotation integrated into [[BIDS]]/[[NWB]]
- [[NWB]] — Neurodata Without Borders; community standard for electrophysiology and calcium imaging
- [[SPARC SDS]] — SPARC Data Structure; NIH SPARC programme standard for peripheral nervous system data

## Computational Neuroscience

- [[NeuroML]] — simulator-independent XML format for computational neuron/network models

## Microscopy and Bioimaging

- [[OME File Formats]] — [[OME]] file formats: archival (OME-TIFF) and cloud-native (OME-Zarr)
- [[REMBI]] — Recommended Metadata for Biological Images; community metadata framework for bioimaging

## Genomics and Single-cell

- [[AnnData]] — de facto standard format (h5ad) for single-cell genomics data; Scanpy/scverse ecosystem
- [[Cell Ontology]] — OBO Foundry ontology for cell types; required for single-cell data annotation (CELLxGENE, [[BICAN]])
- [[ClinVar]] — NCBI authoritative database of clinical variant interpretations; pathogenicity classifications
- [[FASTQ]] — universal raw sequencing read format; primary output of all NGS instruments
- [[GO]] — Gene Ontology; biological process, molecular function, cellular component; used in transcriptomics
- [[Phenopackets]] — [[GA4GH]] standard linking clinical phenotypes ([[HPO]]) to genomic data (ISO/TS 5435)
- [[SAM-BAM-CRAM]] — universal aligned sequencing read formats; pipeline backbone between FASTQ and [[VCF]]/[[AnnData]]
- [[VCF]] — Variant Call Format; universal format for genomic variant data

## Clinical Data Models and Interoperability

- [[CDISC]] — clinical trial data standards (SDTM, ADaM, CDASH); regulatory submissions
- [[HL7 FHIR]] — Fast Healthcare Interoperability Resources; mandated by [[EHDS]] for EHR exchange
- [[OMOP CDM]] — [[OHDSI]] Common Data Model; federated observational health research
- [[openEHR]] — semantic EHR specification using archetypes and templates

## Clinical Classification and Coding

- [[CCAM]] — French national procedure classification; present in [[SNDS]] and [[AP-HP]] PMSI billing
- [[ICD-10]] — WHO disease classification; CIM-10 is the French version used in [[SNDS]] and [[AP-HP]] billing
- [[ICD-11]] — WHO updated classification (2022); France in transition; improved neuroscience coverage
- [[LOINC]] — standard for lab tests, biomarkers, clinical observations
- [[MeSH]] — NLM controlled vocabulary for PubMed indexing and [[ClinicalTrials.gov]]; ~30,000 biomedical descriptors
- [[OSIRIS]] — French national minimum data set for oncology clinical + genomic data sharing; [[HL7 FHIR]]-aligned; INCa-funded
- [[SNOMED CT]] — comprehensive clinical terminology; core vocabulary in [[OMOP CDM]] and [[HL7 FHIR]]

## Drug and Chemical Terminologies

- [[ATC]] — WHO Anatomical Therapeutic Chemical classification; drug utilisation standard; [[OMOP CDM]] vocabulary
- [[ChEBI]] — Chemical Entities of Biological Interest; drugs, metabolites, neurotransmitters ([[EMBL]]-EBI)
- [[MedDRA]] — adverse event coding for clinical trial regulatory submissions (EMA, ANSM)
- [[NCIT]] — NCI Thesaurus; cancer and clinical research terminology; used in [[CDISC]] SDTM submissions
- [[RxNorm]] — NLM drug terminology; clinical drug names and identifiers; primary drug vocabulary in [[OMOP CDM]]

## Disease and Phenotype Ontologies

- [[ADO]] — Alzheimer's Disease Ontology; biomarkers, staging, genetics for Alzheimer's cohorts
- [[ERN Vocabularies]] — ERN-RND and ERN-EpiCARE patient registry terminologies; [[ORDO]]+[[HPO]]+[[OMOP CDM]]
- [[HPO]] — Human Phenotype Ontology; 18,000+ phenotypic abnormality terms for rare disease genomics
- [[MONDO]] — Monarch Disease Ontology; harmonises [[ICD-10]], [[OMIM]], [[ORDO]] into one hierarchy
- [[NBO]] — Neurobehavior Ontology; behavioural phenotypes in humans and model organisms
- [[OMIM]] — Online Mendelian Inheritance in Man; gene-disease relationships; MIM numbers; rare neurological diseases
- [[ORDO]] — Orphanet Rare Disease Ontology; European standard for rare neurological diseases

## Research Data Management

- [[DCAT]] — W3C Data Catalog Vocabulary; powers [[EOSC]] and [[Recherche Data Gouv]] discoverability
- [[Dublin Core]] — 15-element base metadata standard; present in all repositories ([[Zenodo]], [[HAL]])
- [[OBI]] — Ontology for Biomedical Investigations; formal study protocol description
- [[PROV-O]] — W3C Provenance Ontology; foundation for [[NIDM]] and DataLad provenance tracking
- [[RRID]] — Research Resource Identifiers; persistent IDs for reagents, software, and core facilities; governed by [[NIF]]
- [[ROR]] — Research Organization Registry; persistent identifiers for research institutions

---

## Filtering

`type:` — `standard` | `terminology` | `framework`

`domain:` — `neuroimaging` | `electrophysiology` | `clinical` | `genomics` | `bioimaging` | `computational` | `health`