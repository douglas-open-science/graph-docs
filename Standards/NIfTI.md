---
name: Neuroimaging Informatics Technology Initiative File Format
aliases:
  - NIfTI
  - NIfTI-1
  - NIfTI-2
  - .nii
  - .nii.gz
website: https://nifti.nimh.nih.gov
type: standard
scope: international
domain:
  - neuroimaging
status: active
founded: 2004
parent_org: NIfTI Data Format Working Group (NIH / NIMH)
tags:
  - icm/uses
icon: https://nifti.nimh.nih.gov/favicon.ico
sources:
  - https://nifti.nimh.nih.gov
  - https://nifti.nimh.nih.gov/nifti-1
verified: true
dg-publish: true
---

# NIfTI — Neuroimaging Informatics Technology Initiative File Format

## Overview
NIfTI (.nii / .nii.gz) is the standard file format for storing processed neuroimaging data, including structural MRI, functional MRI, diffusion MRI, and PET volumes. Developed in 2004 by a NIH-convened working group to replace the fragmented ANALYZE 7.5 format, NIfTI is the format expected by virtually every neuroimaging analysis tool. It carries spatial coordinate and orientation information essential for cross-study alignment to standard brain spaces, has no proprietary dependencies, and is produced from [[DICOM]] scanner output. NIfTI-2 (2011) extended the format to support the large array dimensions required by high-resolution and high-temporal-resolution datasets.

## Role in the Research Pipeline
[[BIDS]] requires NIfTI as the image format for MRI and PET data. When researchers organise a dataset in BIDS, NIfTI files are placed in the standardised directory structure alongside JSON sidecar files describing acquisition parameters.

## Connections
- Converted from: [[DICOM]]
- Required by: [[BIDS]] (mandatory MRI and PET image format)
- Used by: [[OpenNeuro]], [[LORIS]], [[XNAT]], [[EBRAINS]], [[BrainLife.io]], [[NeuroVault]]
- Related formats: [[CIFTI]] (surface and volume combined, Human Connectome Project)

## Resources
- https://nifti.nimh.nih.gov
- https://nifti.nimh.nih.gov/nifti-1 (NIfTI-1 specification)
- https://nifti.nimh.nih.gov/nifti-2 (NIfTI-2 specification)
