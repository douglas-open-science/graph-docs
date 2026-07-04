---
name: EBRAINS
aliases:
  - EBRAINS Research Infrastructure
website: https://ebrains.eu
status: active
founded: 2020
parent_org: Human Brain Project / EU Horizon
tags:
  - icm/participates
  - type/repository
  - type/tool
  - domain/neuroimaging
  - domain/electrophysiology
  - domain/bioimaging
  - domain/genomics
  - domain/behavior
  - domain/clinical
  - domain/computational
verified: true
last_reviewed: 2026-06-27
---

# EBRAINS

## Overview
EBRAINS is the open neuroscience research infrastructure created by the [[Human Brain Project]] (HBP) and launched as an independent infrastructure in 2020. It is the central European hub for brain data sharing, brain atlas services, simulation, and HPC for neuroscience. EBRAINS is not a structural or organisational component of [[EOSC]]: it operates independently but is integrated into EOSC as a key service provider, with datasets and services discoverable via the EOSC Portal and openMINDS metadata harvested for EU open science monitoring.

## Key Services

### EBRAINS Data and Knowledge
- Dataset sharing uses the [[openMINDS]] metadata framework, with datasets receiving DOIs and being discoverable via the EBRAINS Knowledge Graph.
- [[BIDS]] (neuroimaging) and [[NWB]] (neurophysiology) datasets are supported alongside custom modalities.
- The EBRAINS Knowledge Graph is a semantic graph database linking datasets, models, software, publications, and researchers, queryable via API.

### Brain Atlases
The EBRAINS Human Brain Atlas includes the Julich Brain Atlas (JBA), a probabilistic cytoarchitectonic atlas of 200+ cortical and subcortical areas developed at [[INM Jülich]], as well as mouse, rat, macaque, and other species atlases. Brain region annotations use [[UBERON]] for cross-species interoperability, and all atlases are accessible via the EBRAINS Interactive Atlas Viewer.

### Simulation and HPC
Neuromorphic Computing provides access to SpiNNaker (Manchester) and BrainScaleS (Heidelberg) neuromorphic hardware platforms. HPC access is provided via FENIX, a federation of five European supercomputing centres (JSC/Jülich, CSCS, CINECA, BSC, and CEA) established by the Human Brain Project specifically to serve EBRAINS. Four of these centres host systems operated by the European High Performance Computing Joint Undertaking (EuroHPC JU), including JUPITER, Europe's first exascale supercomputer deployed at JSC in 2025, making large-scale brain simulation and AI-driven neuroimaging analysis accessible to the neuroscience community. NEST, NEURON, and TVB are simulation engines available via EBRAINS Lab.

### Live Papers
Live Papers are interactive, reproducible scientific publications that embed data, code, and simulations directly in the paper so readers can re-execute analyses.

## Connections
- accepts: [[BIDS]]
- accepts: [[NWB]]
- producedBy: [[Human Brain Project]]
- memberOf: [[EOSC]]
- implements: [[openMINDS]]
- implements: [[UBERON]]

## Resources
- https://ebrains.eu
- https://openminds.ebrains.eu ([[openMINDS]] metadata framework)
- https://ebrains.eu/services/data-and-knowledge (data sharing services)
- https://interactive-viewer.apps.ebrains.eu (Interactive Atlas Viewer)
- https://ebrains.eu/services/live-papers (Live Papers)
