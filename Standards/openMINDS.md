---
name: Open Metadata Initiative for Neuroscience Data Structures
aliases:
  - openMINDS
website: https://openminds.ebrains.eu
type: framework
scope: european
domain:
  - neuroimaging
  - multimodal
status: active
founded: 2020
parent_org: EBRAINS / Human Brain Project
tags:
icon: https://openminds.ebrains.eu/favicon.ico
sources:
  - https://openminds.ebrains.eu
  - https://github.com/HumanBrainProject/openMINDS
verified: true
dg-publish: true
---

# openMINDS — Open Metadata Initiative for Neuroscience Data Structures

## Overview
openMINDS is the metadata framework developed by [[EBRAINS]] for describing neuroscience research products, including datasets, models, software, and workflows, with FAIR-compliant, machine-readable schemas. Every dataset, model, and software tool shared on the EBRAINS platform is described using openMINDS schemas as part of the curation process.

## Schema Collections
openMINDS is organised into domain-specific schema collections:
- **core** covers fundamental research product metadata including datasets, persons, organisations, licences, protocols, subjects, specimens, and digital identifiers.
- **SANDS** (Spatial Anchoring in Neuroscience Data Structures) handles spatial anchoring of data to brain atlases, using [[UBERON]] for cross-species region terms and mapping to specific atlas versions such as Allen CCF, BigBrain, and MNI.
- **computation** covers computational models, simulations, and workflows, relevant for EBRAINS neuromorphic computing and modelling datasets.
- **controlled terms** is the controlled vocabulary library for openMINDS, covering brain regions, species, techniques, licences, and more.

## FAIR Alignment
openMINDS schemas are designed to fulfil the FAIR principles. Every dataset receives a persistent identifier via the EBRAINS Knowledge Graph. Metadata is retrievable via the EBRAINS Knowledge Graph API. Schemas use [[UBERON]], [[BIDS]] conventions, and linked data via JSON-LD. Rich provenance covering protocols, subjects, techniques, and licences supports reuse.

## Connections
- Required for: [[EBRAINS]] data and model sharing
- Uses: [[UBERON]] (brain region annotation), [[BIDS]] (dataset organisation), [[NWB]] (electrophysiology data format)
- Complements: [[REMBI]] (microscopy metadata), [[BIDS]] (neuroimaging organisation)
- Relevant to: [[EBRAINS]] member institutions, [[Donders Institute]], [[Human Brain Project]]

## Resources
- https://openminds.ebrains.eu
- https://github.com/HumanBrainProject/openMINDS (GitHub repository)
- https://kg.ebrains.eu (EBRAINS Knowledge Graph, powered by openMINDS)
