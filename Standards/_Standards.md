---
type: MOC
tags:
  - MOC
dg-publish: true
---
# Standards, Terminologies and Ontologies

*[[MOC]]*

This index covers all data format standards, metadata frameworks, terminologies, and ontologies in the graph. Sections follow the data lifecycle from acquisition format through to research data management.

## Neuroimaging

- [[BIDS]] is the Brain Imaging Data Structure, the de facto community standard for organising neuroimaging datasets.
- [[CIFTI]] is a surface and volume (greyordinate) format for cortical data developed by the [[Human Connectome Project]].
- [[Cognitive Atlas]] is an ontology of cognitive processes and tasks used by [[NeuroVault]] and [[BIDS]] for task annotation.
- [[DICOM]] is the universal clinical imaging format and the source format converted to [[NIfTI]] and organised into [[BIDS]].
- [[NIfTI]] (.nii/.nii.gz) is the universal processed neuroimaging format and the pivot between [[DICOM]] and [[BIDS]].
- [[NIDM]] is the Neuroimaging Data Model, a W3C [[PROV-O]]-based standard for representing neuroimaging experiment provenance.
- [[openMINDS]] is the [[EBRAINS]] metadata framework required for all data deposited on [[EBRAINS]].
- [[UBERON]] is a cross-species anatomy ontology used for brain region annotation in [[EBRAINS]], [[NWB]], and the [[Allen Institute for Brain Science]].

## Neurophysiology

- [[BrainVision]] is the Brain Products three-file EEG format (.vhdr/.vmrk/.eeg), the dominant format for research EEG and one of the formats accepted by [[BIDS]].
- [[EDF]] (European Data Format) is the universal format for clinical EEG, iEEG, and polysomnography. The EDF+ variant adds a structured annotations channel.
- [[HED]] (Hierarchical Event Descriptors) provides structured event annotation integrated into [[BIDS]] and [[NWB]].
- [[NeuroML]] is a simulator-independent XML format for describing computational neuron and network models. It is endorsed by [[INCF]] and used within the [[EBRAINS]] ecosystem.
- [[NWB]] (Neurodata Without Borders) is the community standard for electrophysiology and calcium imaging data.
- [[SPARC SDS]] is the SPARC Data Structure, the NIH SPARC programme standard for peripheral nervous system data.

## Microscopy and Bioimaging

- [[OME File Formats]] covers the two [[OME]] file formats: OME-TIFF for archival use and OME-Zarr for cloud-native large datasets.
- [[REMBI]] (Recommended Metadata for Biological Images) is the community metadata framework for bioimaging datasets.

## Genomics and Single-cell

- [[AnnData]] is the de facto standard format (h5ad) for single-cell genomics data in the Scanpy and scverse ecosystem.
- [[Cell Ontology]] is the OBO Foundry ontology for cell types, required for single-cell data annotation in CELLxGENE and [[BICAN]].
- [[Seurat]] is the R-ecosystem counterpart to [[AnnData]], providing the standard data object for single-cell RNA-seq analysis in R. Seurat objects can be converted to and from h5ad for interoperability with the Python scverse ecosystem.
- [[ClinVar]] is the NCBI authoritative database of clinical variant interpretations and pathogenicity classifications.
- [[FASTQ]] is the universal format for raw sequencing reads and the primary output of all NGS instruments.
- [[GO]] (Gene Ontology) covers biological process, molecular function, and cellular component and is used in transcriptomics workflows.
- [[Phenopackets]] is the [[GA4GH]] standard (ISO/TS 5435) linking clinical phenotypes via [[HPO]] to genomic data.
- [[SAM-BAM-CRAM]] are the universal aligned sequencing read formats that form the pipeline backbone between [[FASTQ]] and [[VCF]].
- [[VCF]] (Variant Call Format) is the universal format for genomic variant data.

## Clinical Data Models and Interoperability

- [[CDISC]] provides clinical trial data standards (SDTM, ADaM, CDASH) for regulatory submissions.
- [[HL7 FHIR]] (Fast Healthcare Interoperability Resources) is mandated by [[EHDS]] for EHR exchange.
- [[OMOP CDM]] is the [[OHDSI]] Common Data Model for federated observational health research.
- [[openEHR]] is a semantic EHR specification built around reusable archetypes and templates.

## Clinical Classification and Coding

- [[CCAM]] is the French national procedure classification present in [[SNDS]] and [[AP-HP]] PMSI billing data.
- [[ICD-10]] is the WHO disease classification. The French version, CIM-10, is used throughout [[SNDS]] and [[AP-HP]] billing.
- [[ICD-11]] is the updated WHO classification in force since 2022. France is currently in transition from [[ICD-10]].
- [[LOINC]] is the international standard for identifying lab tests, biomarkers, and clinical observations.
- [[MeSH]] is the NLM controlled vocabulary (~30,000 descriptors) used for PubMed indexing and [[ClinicalTrials.gov]].
- [[OSIRIS]] is the French national minimum dataset for oncology clinical and genomic data sharing, aligned with [[HL7 FHIR]] and funded by INCa.
- [[SNOMED CT]] is the most comprehensive clinical terminology available and the core vocabulary in [[OMOP CDM]] and [[HL7 FHIR]].

## Drug and Chemical Terminologies

- [[ATC]] is the WHO Anatomical Therapeutic Chemical classification, the international standard for drug utilisation and an [[OMOP CDM]] vocabulary.
- [[ChEBI]] (Chemical Entities of Biological Interest) is the EMBL-EBI ontology covering drugs, metabolites, and neurotransmitters.
- [[MedDRA]] is the international terminology for adverse event coding required in clinical trial regulatory submissions to the EMA and ANSM.
- [[NCIT]] (NCI Thesaurus) is the NCI cancer and clinical research terminology used as a controlled terminology source in [[CDISC]] SDTM submissions.
- [[RxNorm]] is the NLM standard for clinical drug names and identifiers and the primary drug vocabulary in [[OMOP CDM]].

## Disease and Phenotype Ontologies

- [[ADO]] (Alzheimer's Disease Ontology) covers biomarkers, staging, and genetics relevant to Alzheimer's cohort data annotation.
- [[ERN Vocabularies]] are the ERN-RND and ERN-EpiCARE patient registry terminologies, combining [[ORDO]], [[HPO]], and [[OMOP CDM]].
- [[HPO]] (Human Phenotype Ontology) provides over 18,000 phenotypic abnormality terms and is the primary vocabulary for rare disease genomics.
- [[MONDO]] (Monarch Disease Ontology) harmonises [[ICD-10]], [[OMIM]], and [[ORDO]] into a single disease hierarchy.
- [[NBO]] (Neurobehavior Ontology) describes behavioural phenotypes in both humans and model organisms.
- [[OMIM]] (Online Mendelian Inheritance in Man) is the authoritative compendium of gene-disease relationships, identified by MIM numbers.
- [[ORDO]] (Orphanet Rare Disease Ontology) is the European standard classification for rare neurological diseases.

## Research Data Management

- [[DCAT]] (Data Catalog Vocabulary) is the W3C standard that powers discoverability across [[EOSC]] and [[Recherche Data Gouv]].
- [[Dublin Core]] provides 15 basic metadata elements and is the base layer present in virtually every repository including [[Zenodo]] and [[HAL]].
- [[OBI]] (Ontology for Biomedical Investigations) provides a formal vocabulary for describing study protocols and experimental designs.
- [[PROV-O]] is the W3C Provenance Ontology and the formal foundation on which [[NIDM]] and DataLad provenance tracking are built.
- [[RRID]] (Research Resource Identifiers) are persistent identifiers for reagents, software, and core facilities, governed by [[NIF]].
- [[ROR]] (Research Organization Registry) provides persistent identifiers for research institutions.

## Filtering

`type:` — `standard` | `terminology` | `framework`

`domain:` — `neuroimaging` | `electrophysiology` | `clinical` | `genomics` | `bioimaging` | `health`
