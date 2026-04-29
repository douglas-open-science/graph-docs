---
name: Neurobagel
aliases:
  - Nipoppy
website: https://neurobagel.org
type: platform
scope: international
domain:
  - neuroimaging
  - clinical
  - multimodal
status: active
founded: 2021
parent_org: McGill University / CONP / ReproNim
verified: true
dg-publish: true
---

# Neurobagel

## Overview
Neurobagel is an open-source ecosystem of tools for federated neuroscience cohort discovery across decentralised BIDS datasets. Developed at McGill University in collaboration with [[CONP]] and [[ReproNim]], it enables participant-level cohort search across multiple institutions simultaneously, without centralising data or requiring data transfer. Each participating institution deploys a local Neurobagel node. The federation API aggregates query results across all nodes while data files remain under local custody and governance.

Neurobagel complements centralised open repositories by providing federated search across both open and restricted datasets, including controlled-access clinical cohorts that cannot be centralised.

## Architecture
Neurobagel uses a hub-and-spoke federated model. Each institution deploys a Neurobagel node (containerised, self-hosted) containing a knowledge graph of harmonised participant-level metadata. The federation API (federate.neurobagel.org) aggregates queries across all public nodes simultaneously. The query tool (query.neurobagel.org) provides a web interface for defining cohort criteria and retrieving matching participant lists.

## Data Model and Standards
- Phenotypic data annotated using [[BIDS]] conventions and [[NIDM]] terms
- Controlled vocabularies: [[SNOMED CT]] (diagnosis), age/sex standardisation, imaging modality from BIDS
- Linked data / semantic web representation (JSON-LD, knowledge graphs)
- DataLad backend for imaging data download from participating nodes

## Public Nodes
As documented at https://neurobagel.org/user_guide/public_nodes/, three public nodes are currently available:
- OpenNeuro: a growing subset of OpenNeuro datasets annotated by the community
- INDI: public datasets from the International Neuroimaging Data-sharing Initiative
- Quebec Parkinson Network: federated access for discovery only; no participant-level details or data download

## Companion Tool: Nipoppy
Nipoppy is a Python package that extends [[BIDS]] for managing neuroimaging pipeline tracking and curation. It standardises the management and monitoring of neuroimaging data processing workflows, producing Neurobagel-ready metadata as output. The Neurobagel+Nipoppy stack provides a complete pipeline from raw data curation to federated discovery.

## Connections
- Developed by: McGill / [[CONP]] / [[ReproNim]]
- Built on: [[BIDS]], [[NIDM]]
- Versioning backend: [[DataLad]]
- Vocabularies: [[SNOMED CT]], [[HPO]]

## Resources
- https://neurobagel.org
- https://query.neurobagel.org (public query tool)
- https://neurobagel.org/user_guide/public_nodes/ (current public nodes list)
- https://github.com/neurobagel (source code)
- https://neurobagel.org/nipoppy/overview/ (Nipoppy documentation)
