---
name: Image Data Resource
aliases:
  - IDR
website: https://idr.openmicroscopy.org
type: repository
scope: international
domain:
  - bioimaging
  - multimodal
status: active
founded: 2016
parent_org: EMBL-EBI / University of Dundee / OME Consortium
sources:
  - https://idr.openmicroscopy.org
  - https://doi.org/10.1038/nmeth.4326
verified: true
dg-publish: true
---

# IDR — Image Data Resource

## Overview
The Image Data Resource (IDR) is a public repository for reference image datasets from published scientific studies, hosted at EMBL-EBI and operated jointly with the University of Dundee [[OME]] team. It is the primary open-access archive for biological microscopy and biomedical imaging data associated with peer-reviewed publications, analogous to what [[OpenNeuro]] is for neuroimaging. IDR focuses on curated reference datasets that support reproducibility and reanalysis of published findings, rather than raw data submissions. All datasets are FAIR-compliant and linked to their source publications, with structured metadata following [[REMBI]] and [[OME File Formats]] standards.

## Scope and Content
IDR hosts imaging datasets across a wide range of biological modalities. Light microscopy is well represented, including fluorescence, confocal, super-resolution, and high-content screening data. Electron microscopy modalities (TEM, SEM, and correlative CLEM) are also covered, as are medical imaging datasets from clinical radiology and pathology, high-content phenotypic screens with associated compound libraries, and spatial transcriptomics and multiplexed imaging.

## Technical Infrastructure
IDR runs on [[OME]]'s [[OMERO]] platform. It provides programmatic access via OMERO Python, Java, and R APIs, as well as web-based image browsing and annotation. Datasets can be analysed remotely via integration with Jupyter notebooks, without downloading the underlying files. Metadata is stored in [[OME File Formats]] (OME-TIFF and OME-Zarr) for interoperability, and DOIs are assigned through the EMBL-EBI data submission system.

## Relationship to BioImage Archive
[[BioImage Archive]] and IDR are complementary EMBL-EBI services that serve different purposes within the open bioimaging ecosystem. IDR is a curated repository of reference datasets from published studies, built on OMERO and providing rich metadata, programmatic access, and tools for remote reanalysis. [[BioImage Archive]] is a broader submission repository for all biological image data submitted to meet open access mandates, analogous to what [[ENA]] is for sequence data.

## Connections
- Part of / governed by: [[EMBL]] (EMBL-EBI) / University of Dundee [[OME]]
- Part of: [[Euro-BioImaging]] data services ecosystem
- Built on: [[OME]] / [[OMERO]]
- File formats: [[OME File Formats]] (OME-TIFF, OME-Zarr)
- Metadata standard: [[REMBI]]
- Complements: [[BioImage Archive]] (broader image submission), [[OpenNeuro]] (neuroimaging)
- Used by: [[France BioImaging]] nodes (data deposition pathway)

## Resources
- https://idr.openmicroscopy.org
- https://idr.openmicroscopy.org/about/
- https://doi.org/10.1038/nmeth.4326 (Williams et al. 2017, IDR primary publication)
