---
name: NEMAR
aliases:
  - NeuroElectroMagnetic data Archive and tools Resource
website: https://nemar.org
status: active
founded: 2019
parent_org: UCSD Swartz Center for Computational Neuroscience / Stanford University
verified: true
last_reviewed: 2026-06-27
tags:
  - type/repository
  - domain/neuroimaging
  - domain/electrophysiology

---

# NEMAR — NeuroElectroMagnetic Data Archive and Tools Resource

## Overview
NEMAR is an open-access data, tools, and compute portal for human neuroelectromagnetic data (EEG, MEG, and iEEG), operated by UCSD's Swartz Center for Computational Neuroscience in partnership with Stanford University. Funded by NIH BRAIN Initiative since 2019, it functions as a specialised gateway to [[OpenNeuro]] for EEG, MEG, and iEEG datasets. Data is not uploaded to NEMAR directly. Any dataset made public on [[OpenNeuro]] in those modalities is automatically mirrored to NEMAR within 24 hours via [[DataLad]] cloning.

NEMAR adds value over plain [[OpenNeuro]] access through automated data quality checks (flat channels, noise levels), visualisations of EEG/MEG signals, and integration with the Neuroscience Gateway (NSG) for cloud-based HPC processing at the San Diego Supercomputer Center, without requiring data download and re-upload.

## Connections
- fundedBy: [[NIH BRAIN Initiative]]
- relatedTo: [[OpenNeuro]] (NEMAR is a specialised EEG/MEG/iEEG gateway; datasets auto-mirrored from OpenNeuro within 24h)
- implements: [[BIDS]]
- implements: [[DataLad]]

## Resources
- https://nemar.org
- https://doi.org/10.1093/database/baac096 (Delorme et al. 2022, Database)
- https://scicrunch.org/resolver/SCR_019100 (RRID: SCR_019100)
