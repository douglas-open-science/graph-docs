---
name: EBRAINS
aliases:
  - EBRAINS Research Infrastructure
website: https://ebrains.eu
type: infrastructure
scope: european
domain:
  - neuroimaging
  - multimodal
status: active
founded: 2020
parent_org: Human Brain Project / EU Horizon
tags:
  - icm/participates
icon: https://ebrains.eu/favicon.ico
dg-publish: true
---

# EBRAINS

## Overview
EBRAINS is the open neuroscience research infrastructure created by the [[Human Brain Project]] (HBP) and launched as an independent infrastructure in 2020. It is the central European hub for brain data sharing, brain atlas services, simulation, and HPC for neuroscience, integrated into [[EOSC]] as a key service provider. [[Paris Brain Institute]] is a participating institution, contributing data and using EBRAINS services for data sharing and computational neuroscience.

EBRAINS is currently on the path to becoming an **ERIC** (European Research Infrastructure Consortium), which will give it permanent legal and funding status comparable to [[BBMRI-ERIC]], [[ELIXIR]], and [[EATRIS]].

## Key Services

### EBRAINS Data and Knowledge
- **Dataset sharing** uses the [[openMINDS]] metadata framework; datasets receive DOIs and are discoverable via the EBRAINS Knowledge Graph.
- [[openMINDS]] is the required metadata framework for EBRAINS data, describing experimental metadata, data provenance, file formats, and linked entities.
- [[BIDS]] (neuroimaging) and [[NWB]] (neurophysiology) datasets are supported alongside custom modalities.
- The **EBRAINS Knowledge Graph** is a semantic graph database linking datasets, models, software, publications, and researchers, queryable via API.

### Brain Atlases
- The **Human Brain Atlas** is a multi-scale probabilistic atlas including the Julich Brain Atlas with cytoarchitectonic maps of 200+ brain areas.
- A **Mouse Brain Atlas** integrates the Allen Common Coordinate Framework.
- **Multi-species atlases** cover rat, macaque, and other species.
- Brain region annotations use [[UBERON]] for cross-species interoperability.
- The **Interactive Atlas Viewer** provides web-based 3D brain atlas visualisation.

### Simulation and HPC
- **Neuromorphic Computing** provides access to SpiNNaker (Manchester) and BrainScaleS (Heidelberg) neuromorphic hardware platforms for energy-efficient neural simulation.
- **HPC access** via the FENIX Research Infrastructure connects EBRAINS to European Tier-0 and Tier-1 supercomputing centres (CSCS, JSC, CINECA).
- **NEST, NEURON, and TVB** are simulation engines available via EBRAINS Lab.

### Live Papers
**Live Papers** — interactive, reproducible scientific publications that embed data, code, and simulations directly in the paper; readers can re-execute analyses; built on EBRAINS infrastructure.

## EBRAINS and EOSC
EBRAINS is one of the flagship neuroscience services within [[EOSC]]: EBRAINS datasets and services are discoverable via the EOSC Portal; openMINDS metadata is harvested by [[OpenAIRE]] for EU open science monitoring; EBRAINS is a model for domain-specific EOSC service integration.

## Connections
- Created by: [[Human Brain Project]]
- Part of: [[EOSC]] (key service provider)
- Standards: [[BIDS]], [[NWB]], [[openMINDS]] (required metadata), [[UBERON]]
- Partners: [[INCF]], [[ELIXIR]], [[ECRIN]], [[Paris Brain Institute]], [[Donders Institute]], [[GA4GH]]
- Atlases: Julich Brain Atlas, Allen CCF ([[UBERON]] annotation)
- Simulation: SpiNNaker, BrainScaleS, NEST, NEURON

## Resources
- https://ebrains.eu
- https://openminds.ebrains.eu ([[openMINDS]] metadata framework)
- https://ebrains.eu/services/data-and-knowledge (data sharing services)
- https://interactive-viewer.apps.ebrains.eu (Interactive Atlas Viewer)
- https://ebrains.eu/services/live-papers (Live Papers)
