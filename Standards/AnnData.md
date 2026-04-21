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
# AnnData: Annotated Data (h5ad format)

## Overview
AnnData (Annotated Data) is a widely adopted data format and Python object for single-cell genomics data, developed by the Theislab at Helmholtz Munich (Fabian Theis group) and now co-maintained with the Broad Institute. The `.h5ad` file format (HDF5-based) is the serialisation of AnnData objects, and has become a common exchange format for single-cell RNA-seq, single-cell ATAC-seq, spatial transcriptomics, and multi-omics data in the Python ecosystem.

## Data Structure
An AnnData object stores a count matrix alongside all associated metadata:

| Attribute | Contents |
|---|---|
| .X | n_obs x n_vars matrix (cells x genes, sparse or dense) |
| .obs | cell/observation metadata DataFrame (cell type, cluster, patient ID) |
| .var | gene/variable metadata DataFrame (gene names, IDs, highly variable) |
| .uns | unstructured metadata dictionary (UMAP params, colour schemes) |
| .obsm | multi-dimensional cell embeddings (UMAP, PCA, spatial coordinates) |
| .varm | multi-dimensional gene embeddings |
| .obsp | cell-cell connectivity matrices (neighbours graph) |
| .layers | additional data matrices (raw counts, normalised, log-normalised) |

## Ecosystem: Python and R

### Scanpy and Scverse
AnnData is the core data structure of Scanpy and the broader scverse ecosystem:
- **Scanpy** is a widely used single-cell analysis toolkit for Python.
- **scverse** is the umbrella organisation for interoperable single-cell Python tools, including Scanpy, scvi-tools (deep learning), squidpy (spatial), muon (multi-omics), scirpy (TCR/BCR), and cellrank (trajectory analysis).

### Seurat and the R Ecosystem
The dominant counterpart to AnnData in the R ecosystem is **[[Seurat]]**, developed by the Satija Lab at NYU. Seurat is a widely used single-cell analysis framework in R and occupies a broadly similar position in the R ecosystem to Scanpy in Python. It uses its own native Seurat object format rather than AnnData.

The two ecosystems are parallel rather than integrated. Both consume count matrices produced from the same upstream [[SAM / BAM / CRAM]] alignment and quantification pipeline, but they operate in distinct languages with distinct object formats and toolchains. Conversion between AnnData and Seurat objects is possible but requires an explicit step, typically via interchange formats such as loom or via dedicated conversion tools. This remains a known friction point for teams working across both ecosystems.

## Spatial Transcriptomics
AnnData is also used for spatial transcriptomics data (10x Visium, Slide-seq, MERFISH, Xenium). Spatial coordinates are stored in `.obsm["spatial"]` and high-resolution tissue images in `.uns["spatial"]`. The [[BIDS]] Microscopy extension (BEP031) is developing alignment with AnnData for BIDS-compatible spatial transcriptomics datasets.

## CELLxGENE and [[BICAN]] Alignment
- The **CELLxGENE Data Portal** (https://cellxgene.cziscience.com) is a well-curated public single-cell dataset collection maintained by the Chan Zuckerberg Initiative. All datasets are in h5ad format with standardised [[Cell Ontology]] and [[UBERON]] annotations.
- **[[BICAN]]** distributes BRAIN Initiative cell atlas data in h5ad via NeMO Archive and AWS Open Data.
- The **Human Cell Atlas** uses h5ad as a common data exchange format.

## Connections
- Developed by: Theislab / Helmholtz Munich, Broad Institute
- Part of: scverse ecosystem (Scanpy, scvi-tools, squidpy, muon)
- R counterpart: [[Seurat]] (Satija Lab, NYU)
- Upstream source: count matrices from [[SAM / BAM / CRAM]] alignment and quantification
- Used by: [[BICAN]], CELLxGENE, Human Cell Atlas
- Annotations use: [[Cell Ontology]] (cell types), [[UBERON]] (anatomy), [[HPO]] / [[MONDO]] (disease context)
- Related format: [[NWB]] (analogous role for electrophysiology)
- Spatial integration: [[BIDS]] Microscopy BEP031 (emerging alignment)

## Resources
- https://anndata.readthedocs.io
- https://github.com/scverse/anndata (AnnData GitHub)
- https://scverse.org (scverse ecosystem)
- https://cellxgene.cziscience.com (CELLxGENE, CZI single-cell data portal)
- https://scanpy.readthedocs.io (Scanpy, single-cell analysis toolkit for Python)
- https://satijalab.org/seurat/ (Seurat, single-cell analysis framework for R)