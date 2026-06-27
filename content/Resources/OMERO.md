---
name: OMERO
aliases:
  - OME Remote Objects
website: https://www.openmicroscopy.org/omero/
status: active
founded: 2006
parent_org: OME Consortium (University of Dundee)
tags:
  - icm/uses
  - type/tool
  - domain/bioimaging
verified: true
last_reviewed: 2026-06-27
---

# OMERO — OME Remote Objects

## Overview
OMERO is the client-server image data management platform produced by the [[OME]] consortium. It is deployed at imaging core facilities worldwide for managing, annotating, and sharing large microscopy image collections.

## Key Features
- Server-based management supports terabyte-scale image collections.
- Role-based access control enables collaborative and public data sharing.
- An in-browser image viewer (OMERO.web) supports multi-dimensional data.
- Python, Java, MATLAB, and R APIs provide programmatic access.
- Bio-Formats integration imports 150+ proprietary microscopy formats.
- Metadata annotation is supported via key-value pairs, tags, and structured annotations.
- OMERO.figure enables publication-quality figure creation from managed images.
- Links to BioImage Archive support public deposition of managed datasets.

## Connections
- operatedBy: [[OME]]
- relatedTo: [[OME File Formats]] (OMERO natively manages OME-TIFF and OME-Zarr files; Bio-Formats converts proprietary formats to OME on import)
- implements: [[REMBI]]

## Resources
- https://www.openmicroscopy.org/omero/
- https://omero-guides.readthedocs.io
- https://scicrunch.org/resolver/SCR_002629 (RRID: SCR_002629)
