---
name: ReproNim
aliases:
  - Reproducible Neuroimaging
website: https://www.repronim.org
status: active
founded: 2015
parent_org: NIH
verified: true
last_reviewed: 2026-06-27
tags:
  - type/programme
  - domain/neuroimaging
  - domain/reproducibility

---

# ReproNim — Reproducible Neuroimaging

## Overview
ReproNim is a NIH-funded centre dedicated to improving reproducibility in neuroimaging through tools, training, and standards. It develops [[NIDM]] as its primary provenance standard and builds its toolchain on top of [[BIDS]], producing tools that make BIDS-organised datasets computationally re-executable and reproducible across sites and platforms.

## Key Tools
- ReproIn provides [[BIDS]]-compatible data acquisition naming at the scanner, ensuring consistent file naming from the point of acquisition.
- [[DataLad]] handles distributed data management and provenance tracking, versioning datasets and recording the computational steps applied to them.
- ReproMan manages computational environments for consistent and reproducible execution across sites.
- NIDM-Terms extends [[NIDM]] as a shared neuroimaging vocabulary for interoperable metadata annotation.

## Connections
- implements: [[BIDS]]

## Resources
- https://www.repronim.org
- https://github.com/ReproNim (GitHub organisation)
- https://www.repronim.org/train.html (ReproNim training materials)
- https://doi.org/10.3389/fninf.2019.00001 (Kennedy et al. 2019, Frontiers — ReproNim overview)
