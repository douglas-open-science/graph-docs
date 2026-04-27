---
name: Recommended Metadata for Biological Images
aliases:
  - REMBI
website: https://www.nature.com/articles/s41592-021-01166-8
type: standard
scope: international
domain:
  - bioimaging
status: active
founded: 2021
parent_org: EMBL-EBI / BioImage Archive community
sources:
  - https://www.nature.com/articles/s41592-021-01166-8
  - https://www.ebi.ac.uk/bioimage-archive/rembi/
verified: true
dg-publish: true
---

# REMBI — Recommended Metadata for Biological Images

## Overview
REMBI is a community-developed metadata framework for biological image data, published in 2021 (Sarkans et al., *Nature Methods*) as a consensus output of a broad working group spanning the BioImage Archive (EMBL-EBI), [[Euro-BioImaging]], [[OME]], and the wider bioimaging community. It provides a structured set of recommended metadata fields covering study, biosample, specimen, acquisition, image data, and image analysis — applicable across all biological microscopy modalities. REMBI is the metadata layer used by the BioImage Archive and is increasingly adopted by [[QUAREP-LiMi]], [[France BioImaging]], and [[OME]] tooling. It is the bioimaging equivalent of the structured metadata that [[BIDS]] provides for neuroimaging.

## Created / Governed By
- EMBL-EBI / BioImage Archive — primary development
- [[Euro-BioImaging]] — co-development and adoption
- [[OME]] — integration with OME-Zarr / OME-NGFF metadata
- [[QUAREP-LiMi]] — QC metadata alignment

## Key Metadata Sections
REMBI defines eight metadata sections. Study covers experimental context, funding, and publication links. Study Component describes individual imaging experiments within a study. Biosample covers the organism, tissue, cell type, and genetic background. Specimen describes sample preparation, labelling, and fixation. Image Acquisition covers the instrument, imaging modality, and acquisition parameters. Image Data describes the file format, dimensions, pixel size, and coordinate systems. Image Correlation applies to correlative (CLEM) imaging studies. Image Analysis covers analysis software, algorithms, and output types.

## Connections
- Adopted by: BioImage Archive (EMBL-EBI), [[Euro-BioImaging]]
- Integrated with: [[OME File Formats]] (OME-Zarr RO-Crate metadata)
- Aligned with: [[QUAREP-LiMi]] (QC metadata), [[GT-GeDeM]] (DMP guidelines)
- Complements: [[BIDS]] (BIDS has a microscopy BEP building on REMBI concepts)

## Resources
- https://www.nature.com/articles/s41592-021-01166-8 (Sarkans et al. 2021)
- https://www.ebi.ac.uk/bioimage-archive/rembi/ (BioImage Archive REMBI guide)
