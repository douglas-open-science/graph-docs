---
name: BRAIN Initiative Cell Atlas Network
aliases:
  - BICAN
website: https://braininitiative.nih.gov/brain-programs/cell-atlas
type: consortium
scope: international
domain:
  - multimodal
  - genomics
  - neuroimaging
status: active
founded: 2021
parent_org: NIH BRAIN Initiative
dg-publish: true
---

# BICAN — BRAIN Initiative Cell Atlas Network

## Overview
The BRAIN Initiative Cell Atlas Network (BICAN) is a large-scale NIH programme launched in 2021 to generate a comprehensive, multi-resolution cell atlas of the entire mammalian brain — producing definitive reference maps of all cell types, their molecular profiles, anatomical locations, connectivity, and functional properties across human, non-human primate, and mouse brains.

BICAN is the successor to the BRAIN Initiative Cell Census Network (BICCN), which produced the first comprehensive mouse brain cell atlas. BICAN extends this work to human and primate brains at unprecedented scale, integrating single-cell and single-nucleus RNA-seq, ATAC-seq, spatial transcriptomics, epigenomics, and morphological data with whole-brain connectomics.

## Key Outputs and Data
BICAN data is deposited in multiple specialised archives:
- **[[NeMO Archive]]** (https://nemoarchive.org) is the primary BICAN multi-omics repository for single-cell and spatial genomics data.
- The **Brain Image Library (BIL)** hosts large-scale volumetric microscopy including cleared tissue and EM data.
- **[[DANDI Archive]]** holds electrophysiology data in [[NWB]] format.
- **AWS Open Data** provides cloud access to large-scale BICAN datasets.

## Scientific Scope
BICAN spans several complementary projects:
- The **Human Cell Atlas (brain component)** generates human single-cell transcriptomics and epigenomics.
- **Non-human primate (NHP) atlases** cover macaque and marmoset brains.
- The **Mouse brain atlas** continues and expands the prior BICCN work.
- **Spatial transcriptomics** maps cell types to anatomical locations using MERFISH, Slide-seq, Visium, and related technologies.
- **Connectomics** produces electron microscopy volumetric reconstructions at synaptic resolution.

## Data Standards and Integration
- Single-cell data: [[NWB]] (electrophysiology), [[AnnData]]/h5ad (scRNA-seq)
- Spatial data: [[BIDS]] Microscopy extension
- Anatomical reference: [[Allen Institute for Brain Science|Allen Brain Atlas]] / [[UBERON]] for brain region annotation
- Cell type taxonomy: [[Cell Ontology]] (CL) — OBO Foundry
- Multi-omics integration aligned with [[GA4GH]] standards

## Connections
- Parent programme: [[NIH BRAIN Initiative]]
- Data archives: [[NeMO Archive]], [[DANDI Archive]] ([[NWB]]), BIL, AWS Open Data
- Standards: [[NWB]], [[BIDS]], [[UBERON]], [[Cell Ontology]], [[GA4GH]], [[AnnData]]
- Annotation: [[GO]] (gene function)
- Related: [[Allen Institute for Brain Science]] (predecessor atlases), Human Cell Atlas

## Resources
- https://braininitiative.nih.gov/brain-programs/cell-atlas
- https://nemoarchive.org (NeMO Archive — primary BICAN data)
- https://biccnportal.org (BICCN/BICAN data portal)
- https://portal.brain-map.org (Allen Brain Atlas reference)
