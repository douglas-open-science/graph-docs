---
name: NeMO Archive
aliases:
  - Neuroscience Multi-Omic Archive
website: https://nemoarchive.org
type: repository
scope: international
domain:
  - genomics
  - multimodal
status: active
founded: 2017
parent_org: University of Maryland / NIH BRAIN Initiative
dg-publish: true
---

# NeMO Archive — Neuroscience Multi-Omic Archive

## Overview
The NeMO Archive (Neuroscience Multi-Omic Archive) is the primary data repository for multi-omic single-cell data from the **[[NIH BRAIN Initiative]]** and specifically the primary archive for [[BICAN]] (BRAIN Initiative Cell Atlas Network) datasets. Hosted at the University of Maryland Institute for Genome Sciences, NeMO stores and distributes single-cell and single-nucleus sequencing data — scRNA-seq, snRNA-seq, scATAC-seq, spatial transcriptomics, multi-omics — from human, non-human primate, and mouse brain studies.

## What NeMO Stores
- **scRNA-seq / snRNA-seq** — single-cell and single-nucleus transcriptomics of brain tissue; the primary data type; stored as [[AnnData]]/h5ad files
- **scATAC-seq** — chromatin accessibility at single-cell resolution
- **Spatial transcriptomics** — MERFISH, Slide-seq, Visium brain tissue maps
- **Multi-omics** — joint transcriptome + chromatin accessibility (SHARE-seq, SNARE-seq)
- **Epigenomics** — DNA methylation (snmC-seq, bisulfite sequencing)
- **Processed data** — cell type annotations, dimensionality reductions, clustering results alongside raw counts

## Access Model
NeMO operates a **tiered access model**: **open access** — processed data (cell type annotations, metadata, summary files) freely downloadable without registration; **controlled access** — raw data from human subjects requires data access request (similar to [[dbGaP]]); managed through NeMO Access portal; **NeMO Analytics** — cloud-based analysis workspace for controlled-access data (analogous to [[VIVLI]] Enclave or [[Health Data Hub]] Datalab).

## BICAN Datasets
NeMO is the primary repository for [[BICAN]] data: **Human Brain Cell Atlas** — comprehensive human brain single-cell taxonomy; millions of cells across all major brain regions; **Non-human primate atlases** — macaque and marmoset brain cell atlases; **Mouse brain atlas** — continuation and expansion of BICCN mouse data; **Spatial transcriptomics** — MERFISH brain maps with cell type spatial distributions. These datasets provide the reference cell type framework for neurological disease research at [[Paris Brain Institute]].

## Data Standards
- Primary format: [[AnnData]] / h5ad (processed data)
- Raw reads: FASTQ → deposited in [[NCBI GEO]] / SRA (cross-linked)
- Cell type annotations: [[Cell Ontology]] (CL) terms
- Anatomy: [[UBERON]] brain region terms
- Access: REST API and AWS S3 for large-scale data transfer

## Connections
- Funded by: [[NIH BRAIN Initiative]]
- Primary archive for: [[BICAN]] (BRAIN Initiative Cell Atlas)
- Formats: [[AnnData]] / h5ad, FASTQ (raw reads → [[NCBI GEO]])
- Annotations use: [[Cell Ontology]], [[UBERON]]
- Related: [[DANDI Archive]] (electrophysiology), Brain Image Library (microscopy), [[dbGaP]] (controlled-access human genomics)
- Relevant to: [[Paris Brain Institute]] (reference cell atlas data for neurological disease single-cell studies; [[BICAN]] data access)

## Resources
- https://nemoarchive.org
- https://assets.nemoarchive.org (NeMO Analytics workspace)
- https://nemoarchive.org/data-access-request (controlled access request)
