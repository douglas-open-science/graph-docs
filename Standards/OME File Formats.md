---
name: OME File Formats (OME-TIFF and OME-NGFF)
aliases:
  - OME-TIFF
  - OME-NGFF
  - OME-Zarr
  - OME formats
  - OME File Formats
website: https://www.openmicroscopy.org/ome-files/
type: standard
scope: international
domain:
  - bioimaging
status: active
founded: 2005
parent_org: OME Consortium
tags:
  - icm/uses
dg-publish: true
---

# OME File Formats — OME-TIFF and OME-NGFF (OME-Zarr)

## Overview
The OME file formats are the open standards for storing and sharing biological microscopy image data, produced by the [[OME]] consortium. They occupy the same position in the microscopy pipeline that [[NIfTI]] occupies in the MRI pipeline and [[VCF]] occupies in genomics — the universal intermediate format that proprietary acquisition formats are converted into for analysis, sharing, and archiving. There are two complementary formats covering different use cases: **OME-TIFF** for stable archival and publication, and **OME-Zarr (OME-NGFF)** for large-scale, cloud-native analysis.

## Created / Governed By
- [[OME]] Consortium — primary development and governance
- Community specification process via GitHub (OME-NGFF)
- Endorsed by: [[Euro-BioImaging]], [[ELIXIR]], [[EOSC]]

## OME-TIFF
The established standard, combining the widely-supported TIFF image format with embedded OME-XML metadata in the image header. Key features:
- It embeds rich structured metadata (acquisition parameters, instrument, channels, specimen, experimenter) directly within the TIFF file.
- It supports multi-dimensional data including Z-stacks, time series, multichannel images, and tiled large images.
- Pyramidal multi-resolution support enables whole-slide imaging.
- It is produced from proprietary formats via **Bio-Formats**, the [[OME]] conversion library analogous to dcm2niix for DICOM-to-NIfTI.
- It is the required format for deposition to the BioImage Archive and IDR (Image Data Resource at EMBL-EBI).
- It is widely supported by ImageJ/Fiji, QuPath, CellProfiler, OMERO, and napari.

## OME-NGFF (OME-Zarr)
The next-generation format, designed for cloud storage, streaming access, and very large multidimensional datasets (terabyte-scale light-sheet, expansion microscopy, and whole-brain imaging):
- It is based on **Zarr**, a chunked and compressed array format enabling random access to any region without downloading the full file.
- It is cloud-native, reading directly from S3, Google Cloud Storage, or HTTP.
- It supports multi-resolution pyramids for progressive rendering.
- It uses a separate community metadata specification (the OME-NGFF spec, versioned openly).
- It is increasingly adopted by [[Euro-BioImaging]] nodes and the BioImage Archive.
- The OME 2024 NGFF Challenge deposited over 422 TB of public bioimage data in OME-Zarr format.

## Position in the Microscopy Pipeline
```
Microscope → Proprietary format (.czi, .lif, .nd2, ...)
                → [Bio-Formats] → OME-TIFF / OME-Zarr
                                    → OMERO / BioImage Archive / Euro-BioImaging
```

## Connections
- Governed by: [[OME]]
- Conversion tool: Bio-Formats (part of [[OME]])
- Management platform: OMERO (part of [[OME]])
- Adopted by: [[Euro-BioImaging]], [[France BioImaging]], BioImage Archive
- Endorsed by: [[ELIXIR]], [[EOSC]]
- Metadata standards: [[REMBI]] (Recommended Metadata for Biological Images), [[QUAREP-LiMi]] (QC metadata)
- Related formats: [[NIfTI]] (MRI equivalent), [[DICOM]] (clinical imaging), [[VCF]] (genomics equivalent)

## Resources
- https://www.openmicroscopy.org/ome-files/ (OME-TIFF)
- https://ngff.openmicroscopy.org (OME-NGFF specification)
- https://github.com/ome/ngff (community specification repository)
