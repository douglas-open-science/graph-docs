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

- [[DANDI Archive]] — [[NIH BRAIN Initiative]] archive for neurophysiology ([[NWB]] required)
- [[EBRAINS]] — EU brain research infrastructure; [[BIDS]] + [[NWB]] + [[openMINDS]]; [[Paris Brain Institute|ICM]] is member
- [[NeuroVault]] — unthresholded statistical maps, parcellations, atlases; meta-analysis via Neurosynth
- [[OpenNeuro]] — leading open [[BIDS]] repository (MRI, EEG, MEG, iEEG, PET); CC0/PDDL; DataLad

## Neuroimaging Data Management

- [[BrainLife.io]] — cloud platform for [[BIDS]]/[[NWB]] analysis with provenance tracking
- [[LORIS]] — open-source multisite neuroimaging data management; developed at McGill/MNI; used by [[ADNI]], [[CONP]], [[TOSI]], [[Ontario Brain Institute]]
- [[Neurobagel]] — federated participant-level cohort search across [[BIDS]] datasets; DataLad backend
- [[XNAT]] — [[DICOM]] management and pipeline platform; used at [[EBRAINS]] member sites

## Neuroscience Multiomics

- [[Brain-CODE]] — [[OBI]] neuroinformatics platform; 240+ researchers; [[LORIS]]/[[XNAT]]/[[CONP]] federation; FAIR; multimodal brain disorder data
- [[Synapse AMP-AD]] — Sage Bionetworks; AMP-AD Knowledge Portal; CommonMind; PsychENCODE; open Alzheimer's and psychiatric brain multiomics

## Genomics and Sequence Archives

- [[dbGaP]] — NIH controlled-access repository for GWAS and human genotype-phenotype data
- [[DDBJ]] — Japanese national sequence database; INSDC partner (mirrors NCBI/ENA)
- [[EGA]] — [[EMBL]]-EBI/CRG controlled-access repository for human genomics and phenotypic data
- [[ENA]] — [[EMBL]]-EBI open-access raw sequence archive; INSDC partner (mirrors NCBI SRA/[[DDBJ]])
- [[EVA]] — [[EMBL]]-EBI open-access variant archive; short variants and structural variants
- [[NCBI GEO]] — primary open-access repository for gene expression and functional genomics data
- [[NeMO Archive]] — primary [[NIH BRAIN Initiative]] / [[BICAN]] multi-omics repository; single-cell brain atlas data

## Bioimaging

- [[IDR]] — [[EMBL]]-EBI reference image repository ([[OMERO]]-based); published microscopy datasets
- [[OMERO]] — [[OME]]'s institutional image management platform; deployed at [[Euro-BioImaging]] and [[France BioImaging]] nodes

## Clinical Research

- [[CleanWEB]] — Telemedicine Technologies eClinical suite; [[AP-HP]] institutional eCRF platform since 2003; regulatory-grade clinical trials
- [[ClinicalTrials.gov]] — world's largest clinical trial registry and results database (NLM/NIH)
- [[EDS AP-HP]] — AP-HP clinical data warehouse; 19M patients; [[OMOP CDM]] + [[HL7 FHIR]]; Cohort360; CNIL-authorised since 2017
- [[Health Data Hub]] — French national health data platform; SNDS (67M people); secure Datalab; [[OMOP CDM]]; [[EHDS]] national HDAB candidate
- [[i2b2]] — clinical data warehousing platform; deployed at [[AP-HP]] alongside [[OMOP CDM]]
- [[REDCap]] — secure web-based eCRF and clinical data capture platform; supported at [[Paris Brain Institute|ICM]] by [[DAC]]
- [[SNDS]] — Systeme National des Donnees de Sante; French national health data system; managed by [[Health Data Hub]]; core resource for epidemiological and health economics research
- [[VIVLI]] — global clinical trial individual patient data sharing platform; controlled access enclave

## General Research Data and Publications

- [[data.gouv.fr]] — French government open data portal; umbrella for [[Recherche Data Gouv]] and [[Health Data Hub]]; operated by Etalab/DINUM
- [[DataCite]] — international DOI registration agency for research data and software; persistent identifier infrastructure underlying [[Zenodo]], [[OpenNeuro]], [[DANDI Archive]] and [[Recherche Data Gouv]]
- [[HAL]] — French national open access publication archive; mandatory deposit under [[ANR Open Science Policy|ANR]], [[CNRS Open Science|CNRS]], [[Inserm Open Science|Inserm]] mandates; CCSD/CNRS operated
- [[NIF]] — Neuroscience Information Framework; RRID identifiers for research resources; neuroscience repository registry
- [[OpenAIRE]] — EU open science infrastructure; operates [[Zenodo]]; harvests 900+ repositories; Horizon Europe OA compliance monitoring
- [[OPIDoR]] — French national RDM tools suite; DMP OPIDoR, Cat OPIDoR, DORANum, JurisDoR; INIST-CNRS operated
- [[OSF]] — Open Science Framework / Center for Open Science; pre-registration, data/code sharing, preprints
- [[ORCID]] — persistent digital identifier for researchers; embedded across all repositories, funders and publishers in the graph
- [[Preprint Servers]] — bioRxiv (life sciences) and medRxiv (clinical research); open access by default; DOI; ORCID
- [[RDMkit]] — [[ELIXIR]] research data management toolkit; life sciences FAIR guidance; French resources via [[IFB]]
- [[Recherche Data Gouv]] — national multidisciplinary research data repository; recommended by [[ANR Open Science Policy|ANR]], [[CNRS Open Science|CNRS]], [[Inserm Open Science|Inserm]]
- [[Software Heritage]] — universal software source code archive; SWHIDs; French open science mandate for code deposit; [[HAL]] integration
- [[Zenodo]] — CERN/[[OpenAIRE]] general-purpose repository; DOIs; recommended for EU-funded projects

## Filtering

`type:` — `repository` | `platform`

`domain:` — `neuroimaging` | `genomics` | `bioimaging` | `clinical` | `multimodal` | `health`

`scope:` — `french` | `european` | `international`