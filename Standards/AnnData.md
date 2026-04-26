---
name: AnnData
aliases:
  - h5ad
  - AnnData format
  - Annotated Data
website: https://anndata.readthedocs.io
type: standard
scope: international
domain:
  - genomics
  - multimodal
status: active
founded: 2017
parent_org: Theislab / Helmholtz Munich / Broad Institute
sources:
  - https://anndata.readthedocs.io
  - https://doi.org/10.1101/2021.12.16.473007
verified: true
dg-publish: true
---
# AnnData — Annotated Data (h5ad format)

## Overview
AnnData (Annotated Data) is a data format and Python object for single-cell genomics, developed by the Theislab at Helmholtz Munich (Fabian Theis group) and now co-maintained with the Broad Institute. The `.h5ad` file format (HDF5-based) is the serialised form of AnnData objects and has become a common exchange format for single-cell RNA-seq, ATAC-seq, spatial transcriptomics, and multi-omics data in the Python ecosystem. It stores a cell-by-gene count matrix together with cell metadata, gene metadata, and dimensionality reduction embeddings in a single file.

## Role in the Ecosystem
AnnData is the standard data structure for Python-based single-cell analysis. The [[BICAN]] cell atlas distributes data in h5ad format via NeMO Archive. The CELLxGENE Data Portal (Chan Zuckerberg Initiative) hosts curated public single-cell datasets in h5ad format with standardised [[Cell Ontology]] and [[UBERON]] annotations.

## Connections
- Developed by: Theislab / Helmholtz Munich, Broad Institute
- Upstream source: count matrices from [[SAM-BAM-CRAM]] alignment and quantification
- Used by: [[BICAN]], Human Cell Atlas
- Annotations use: [[Cell Ontology]] (cell types), [[UBERON]] (anatomy), [[HPO]] and [[MONDO]] (disease context)

## Resources
- https://anndata.readthedocs.io
- https://github.com/scverse/anndata