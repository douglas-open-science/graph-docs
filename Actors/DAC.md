---
name: Data Analysis Core
aliases:
  - DAC
  - ICM Data Analysis Core
website: https://dac.institutducerveau.org
type: facility
scope: french
domain:
  - multimodal
  - genomics
  - neuroimaging
status: active
founded: 2010
parent_org: Paris Brain Institute
tags:
  - icm/participates
dg-publish: true
---
![[DAC.png|400]]
# DAC — Data Analysis Core

## Overview
The Data Analysis Core (DAC) is [[Paris Brain Institute]] (ICM)'s bioinformatics and statistical analysis support platform, one of [[Paris Brain Institute|ICM]]'s 10 core technological platforms. It provides computational expertise, analysis pipelines, training, and consultation to [[Paris Brain Institute|ICM]] research teams and external collaborators, bridging the gap between data production (at platforms like [[iGENSEQ]], [[CENIR]], and [[Banque ADN et Cellules]]) and publication-ready scientific outputs.

The DAC is staffed by bioinformaticians, statisticians, and data scientists who work embedded in or in close collaboration with [[Paris Brain Institute|ICM]] research teams. It implements [[FAIR Principles]] in [[Paris Brain Institute|ICM]] data management workflows and serves as the primary interface between [[Paris Brain Institute|ICM]] and national infrastructure providers [[IFB]] and [[OPIDoR]].

## Divisions and Services

The DAC is organised into four divisions serving both internal [[Paris Brain Institute|ICM]] teams and external biomedical research projects, on a fee-for-service.

### Omics Analysis
Processing and visualisation of high-throughput sequencing (NGS) data from [[iGENSEQ]]:
- **Genomics** covers gene panels, whole-exome sequencing (WES), and whole-genome sequencing (WGS).
- **Transcriptomics** covers bulk RNA-seq, non-coding RNA, small RNA, and splice variants.
- **Single-cell RNA-seq** and spatial transcriptomics are supported as primary workflows.
- **Epigenomics** covers DNA methylation, ATAC-seq (chromatin accessibility), and ChIP-seq.
- **Long-read sequencing** using Oxford Nanopore (ONT) is available for selected applications.
- Pipelines are built with Snakemake and Conda for reproducibility and portability.
- **DEJAVU** is an [[Paris Brain Institute|ICM]]-internal tool aggregating exome and genome short variants from approximately 3,000 [[Paris Brain Institute|ICM]] project samples.
- **QUBY** is a [web interface](https://quby.icm-institute.org/) allowing researchers to self-explore RNA-seq, scRNA-seq, and WES data analysed by DAC.

### Biostatistics
The Biostatistics division provides expert statistical support from study design through to data interpretation, including a responsive helpdesk for researchers at any stage of their project. It covers advanced statistical methods for high-dimensional and multimodal data across omics, electrophysiology, cell imaging, neuroimaging, and clinical domains.

### Data Management
The Data Management division handles FAIR data management through databases and secure web interfaces aligned with shared data models. It develops and implements [[Paris Brain Institute|ICM]]'s data management policy and produces Data Management Plans in collaboration with the CDO, legal, data protection, and integrity officers, and the innovation office.

### Training and Outreach
The Training division runs a regular programme spanning bioinformatics, biostatistics, and RDM. Tools covered include Git, OMERO+, [[REDCap]], Tumorotek, and [[OPIDoR]]. DMP writing sessions are mandatory for ANR and Horizon Europe projects. A statistics helpdesk runs every 1st and 3rd Friday, and custom sessions for research teams are available on request. The recent catalogue (Jan–Mar 2026) included survival analysis, MRI segmentation, single-cell workshops, REDCap training, and spatial transcriptomics focus groups.

## Computing Infrastructure
DAC activities run on [[Paris Brain Institute|ICM]] IT-managed high-performance computing equipment including an Illumina DRAGEN Bio-IT Platform, an 800-core compute cluster, high-performance storage and database servers, and application servers.

## Open Science Role
The DAC is [[Paris Brain Institute|ICM]]'s primary interface with the French and European open science infrastructure:
- [[IFB]] — DAC is a member of [[IFB]] and participates in the [[MUDIS4LS]] initiative managed by IFB. IFB computing resources are planned for future use.
- Working groups — DAC participates in [[GT-GeDeM]], [[INCF Working Groups]], and [[GFRN]].
- [[OPIDoR]] — DAC provides DMP training and support using [[OPIDoR]] tools.
- [[FAIR Principles]] — the Data Management division implements FAIR data management across [[Paris Brain Institute|ICM]] through databases, data models, and policy development.
- **Reproducibility** — omics pipelines use Snakemake, Conda, and open-source tools throughout.

## Connections
- Hosted at: [[Paris Brain Institute]]
- Member of: [[IFB]] (participates in IFB missions and executive committee)
- Participates in: [[MUDIS4LS]] initiative (managed by [[IFB]])
- REDCap support: [[REDCap]] (instance management, training, helpdesk for clinical data collection)
- DMP tools: [[OPIDoR]]
- Affiliated to: Sorbonne Université Omics network (Réseau Omique)
- Upstream platforms: [[iGENSEQ]] (omics data production), [[CENIR]] (neuroimaging)
- Standards: [[VCF]], [[FAIR Principles]], [[BIDS]], [[FASTQ]]
- Policy: [[ANR Open Science Policy]], [[Ouvrir la Science]]

## Resources
- https://dac.institutducerveau.org
- https://dac.institutducerveau.org/services/ (full services catalogue)
- https://dac.institutducerveau.org/service/omics/ (omics analysis division)
- https://dac.institutducerveau.org/service/training/ (training programme)
- https://scicrunch.org/resolver/SCR_026138 (RRID:SCR_026138)
