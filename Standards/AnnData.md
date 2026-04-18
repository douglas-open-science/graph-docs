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
dg-publish: true
---

# AnnData — Annotated Data (h5ad format)

## Overview
AnnData (Annotated Data) is the de facto standard data format and Python object for single-cell genomics data, developed by the Theislab at Helmholtz Munich (Fabian Theis group) and now co-maintained with the Broad Institute. The `.h5ad` file format (HDF5-based) is the serialisation of AnnData objects, and has become the universal exchange format for single-cell RNA-seq, single-cell ATAC-seq, spatial transcriptomics, and multi-omics data.

## Data Structure
An AnnData object stores a **count matrix** alongside all associated metadata:

```
AnnData object
  .X         — n_obs × n_vars matrix (cells × genes; sparse or dense)
  .obs        — cell/observation metadata DataFrame (cell type, cluster, patient ID…)
  .var        — gene/variable metadata DataFrame (gene names, IDs, highly variable…)
  .uns        — unstructured metadata dictionary (UMAP params, colour schemes…)
  .obsm       — multi-dimensional cell embeddings (UMAP, PCA, spatial coordinates)
  .varm       — multi-dimensional gene embeddings
  .obsp       — cell-cell connectivity matrices (neighbours graph)
  .layers     — additional data matrices (raw counts, normalised, log-normalised)
```

## Ecosystem: Scanpy and Scverse
AnnData is the core data structure of **Scanpy** and the broader **scverse** ecosystem:
- **Scanpy** is the single-cell analysis toolkit for Python, equivalent to Seurat in R.
- **scverse** is the umbrella organisation for interoperable single-cell Python tools, including Scanpy, scvi-tools (deep learning), squidpy (spatial), muon (multi-omics), scirpy (TCR/BCR), and cellrank (trajectory analysis).

## Spatial Transcriptomics
AnnData is also used for spatial transcriptomics data (10x Visium, Slide-seq, MERFISH, Xenium). Spatial coordinates are stored in `.obsm["spatial"]` and high-resolution tissue images in `.uns["spatial"]`. The [[BIDS]] Microscopy extension (BEP031) is developing alignment with AnnData for BIDS-compatible spatial transcriptomics datasets.

## CELLxGENE and [[BICAN]] Alignment
- The **CELLxGENE Data Portal** (https://cellxgene.cziscience.com) is the largest public single-cell dataset collection. All datasets are in h5ad format with standardised [[Cell Ontology]] and [[UBERON]] annotations.
- **[[BICAN]]** distributes BRAIN Initiative cell atlas data in h5ad via NeMO Archive and AWS Open Data.
- The **Human Cell Atlas** uses h5ad as its primary data exchange format.

## Connections
- Developed by: Theislab / Helmholtz Munich, Broad Institute
- Part of: scverse ecosystem (Scanpy, scvi-tools, squidpy, muon)
- Used by: [[BICAN]], CELLxGENE, Human Cell Atlas, [[iGENSEQ]] workflows
- Annotations use: [[Cell Ontology]] (cell types), [[UBERON]] (anatomy), [[HPO]] / [[MONDO]] (disease context)
- Related format: [[NWB]] (analogous role for electrophysiology)
- Spatial integration: [[BIDS]] Microscopy BEP031 (emerging alignment)

## Resources
- https://anndata.readthedocs.io
- https://github.com/scverse/anndata (AnnData GitHub)
- https://scverse.org (scverse ecosystem)
- https://cellxgene.cziscience.com (CELLxGENE — largest h5ad dataset portal)
- https://scanpy.readthedocs.io (Scanpy — primary single-cell analysis toolkit)
