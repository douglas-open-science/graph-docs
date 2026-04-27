---
type: MOC
tags:
  - MOC
dg-publish: true
---
# Platforms and Repositories

*[[MOC]]*

This index covers all data platforms, repositories, and data capture systems in the graph. Sections are organised by data domain and research phase, from primary data deposition through to clinical trial infrastructure and general-purpose research data sharing.

## Neuroimaging Repositories

- [[EBRAINS]] is the EU brain research infrastructure supporting [[BIDS]], [[NWB]], and [[openMINDS]].
- [[NeuroVault]] hosts unthresholded statistical maps, parcellations, and atlases, and enables meta-analysis via Neurosynth.
- [[OpenNeuro]] is the leading open repository for [[BIDS]]-formatted datasets (MRI, EEG, MEG, iEEG, PET) released under CC0/PDDL licences with DataLad versioning.

## Neurophysiology Repositories

- [[DANDI Archive]] is the [[NIH BRAIN Initiative]] archive for neurophysiology data. All submissions must be in [[NWB]] format.

## Neuroimaging and Neurophysiology Data Management

- [[BrainLife.io]] is a cloud platform for [[BIDS]] and [[NWB]] analysis with automatic provenance tracking.
- [[DataLad]] is a distributed data management system built on Git and git-annex, providing version control and provenance tracking for large research datasets. It is the versioning backend for [[OpenNeuro]] and [[CONP]].
- [[LORIS]] is an open-source platform for multisite neuroimaging data management, developed at McGill/MNI and used by [[ADNI]], [[CONP]], [[TOSI]], and [[Ontario Brain Institute]].
- [[Neurobagel]] enables federated participant-level cohort search across [[BIDS]] datasets using a DataLad backend.
- [[XNAT]] is a [[DICOM]] management and pipeline platform used at [[EBRAINS]] member sites.

## Neuroscience Multiomics

- [[Brain-CODE]] is the [[Ontario Brain Institute]] neuroinformatics platform serving 240+ researchers, with federation across [[LORIS]], [[XNAT]], and [[CONP]] and a strong FAIR implementation track record.
- [[Synapse AMP-AD]] is the Sage Bionetworks platform hosting the AMP-AD Knowledge Portal, CommonMind, and PsychENCODE open Alzheimer's and psychiatric brain multiomics datasets.

## Genomics and Sequence Archives

- [[dbGaP]] is the NIH controlled-access repository for GWAS and human genotype-phenotype data.
- [[DDBJ]] is the Japanese national sequence database and an INSDC partner that mirrors NCBI and ENA data.
- [[EGA]] is the [[EMBL]]-EBI and CRG controlled-access repository for human genomics and phenotypic data.
- [[ENA]] is the [[EMBL]]-EBI open-access raw sequence archive and an INSDC partner that mirrors NCBI SRA and [[DDBJ]].
- [[EVA]] is the [[EMBL]]-EBI open-access variant archive covering short variants and structural variants.
- [[NCBI GEO]] is the primary open-access repository for gene expression and functional genomics data.
- [[NeMO Archive]] is the primary [[NIH BRAIN Initiative]] and [[BICAN]] multi-omics repository, focusing on single-cell brain atlas data.

## Bioimaging

- [[BioImage Archive]] is the [[EMBL]]-EBI broad-intake repository for all biological image data accompanying publications, serving as the mandatory deposition point under major funder open access mandates.
- [[Bio-Formats]] is the [[OME]] Java library for reading over 160 proprietary microscopy file formats and converting them to the OME data model. It is the format I/O layer embedded in [[OMERO]], Fiji, and most open-source bioimaging software.
- [[IDR]] (Image Data Resource) is the [[EMBL]]-EBI reference image repository built on [[OMERO]], hosting published microscopy datasets.
- [[OMERO]] is [[OME]]'s institutional image management platform, deployed at [[Euro-BioImaging]] and [[France BioImaging]] nodes worldwide.

## Clinical Research

- [[CleanWEB]] is the Telemedicine Technologies eClinical suite and the [[AP-HP]] institutional eCRF platform for regulatory-grade clinical trials since 2003.
- [[CTIS]] is the EU Clinical Trials Information System, the mandatory registration and results portal for all EU/EEA clinical trials under EU Regulation 536/2014, replacing EudraCT from 2023.
- [[ClinicalTrials.gov]] is the world's largest clinical trial registry and results database, operated by NLM/NIH.
- [[EDS AP-HP]] is the AP-HP clinical data warehouse covering 19 million patients. It uses [[OMOP CDM]] and [[HL7 FHIR]], provides the Cohort360 query tool, and has been CNIL-authorised since 2017.
- [[Health Data Hub]] is the French national health data platform providing access to the SNDS (67 million people) via a secure Datalab. It uses [[OMOP CDM]] and is France's candidate national HDAB under [[EHDS]].
- [[i2b2]] is a clinical data warehousing platform deployed at [[AP-HP]] alongside [[OMOP CDM]].
- [[REDCap]] is a secure web-based eCRF and clinical data capture platform widely used in academic clinical research.
- [[SNDS]] (Système National des Données de Santé) is the French national health data system managed by [[Health Data Hub]] and the core resource for epidemiological and health economics research.
- [[VIVLI]] is a global platform for clinical trial individual patient data sharing via a controlled-access enclave.

## General Research Data and Publications

- [[data.gouv.fr]] is the French government open data portal operated by Etalab/DINUM. It is the umbrella infrastructure within which [[Recherche Data Gouv]] and [[Health Data Hub]] operate.
- [[DataCite]] is the international DOI registration agency for research data and software. Its persistent identifier infrastructure underlies [[Zenodo]], [[OpenNeuro]], [[DANDI Archive]], and [[Recherche Data Gouv]].
- [[HAL]] is the French national open-access publication archive operated by CCSD/CNRS. Deposit is mandatory under [[ANR Open Science Policy]], [[CNRS Open Science]], and [[Inserm Open Science]] mandates.
- [[NIF]] (Neuroscience Information Framework) provides RRID identifiers for research resources and maintains a registry of recommended neuroscience repositories.
- [[OpenAIRE]] is the EU open science infrastructure that operates [[Zenodo]], harvests 900+ repositories, and monitors Horizon Europe open-access compliance.
- [[OPIDoR]] is the French national RDM tools suite operated by INIST-CNRS, comprising DMP OPIDoR, Cat OPIDoR, DORANum, and JurisDoR.
- [[ORCID]] provides persistent digital identifiers for researchers and is embedded across all repositories, funders, and publishers in the graph.
- [[OSF]] (Open Science Framework) is the Center for Open Science platform for pre-registration, data and code sharing, and preprints.
- [[Preprint Servers]] covers bioRxiv (life sciences) and medRxiv (clinical research), both providing immediate open access with DOI assignment and ORCID integration.
- [[RDMkit]] is the [[ELIXIR]] research data management toolkit providing life sciences FAIR guidance, with French resources maintained by [[IFB]].
- [[Recherche Data Gouv]] is the national multidisciplinary research data repository recommended by [[ANR Open Science Policy]], [[CNRS Open Science]], and [[Inserm Open Science]].
- [[Software Heritage]] is the universal software source code archive providing SWHIDs and integrated with [[HAL]] for code deposit under French open science mandates.
- [[Zenodo]] is the CERN and [[OpenAIRE]] general-purpose repository assigning DOIs to any research output, recommended for EU-funded projects.

## Filtering

`type:` — `repository` | `platform`

`domain:` — `neuroimaging` | `genomics` | `bioimaging` | `clinical` | `multimodal` | `health`

`scope:` — `french` | `european` | `international`
