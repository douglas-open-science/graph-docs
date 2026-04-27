---
name: DataLad
aliases:
  - DataLad
website: https://www.datalad.org
type: platform
scope: international
domain:
  - multimodal
status: active
founded: 2013
parent_org: Forschungszentrum Jülich / Dartmouth College
sources:
  - https://www.datalad.org
  - https://doi.org/10.21105/joss.03834
verified: true
dg-publish: true
---

# DataLad

## Overview
DataLad is a free and open-source distributed data management system for the joint version control of code, data, and the relationships between them, built on top of Git and git-annex. Developed from 2013 through a collaboration between the Institute of Neuroscience and Medicine at Forschungszentrum Jülich and the Center for Open Neuroscience at Dartmouth College, it was initially designed for neuroscience but has since expanded to any domain requiring reproducible data workflows. A DataLad dataset is a Git repository extended with git-annex to support large file versioning without centralised infrastructure. Datasets can be nested into superdataset-subdataset hierarchies, enabling modular composition of research projects while preserving precise version linkage between components. DataLad supports actionable provenance capture — recording not just what data exists but the exact commands that produced it, enabling re-execution.

## Role in the Ecosystem
DataLad is the versioning and distribution backend for [[OpenNeuro]], where all datasets are published as DataLad datasets and accessible at github.com/OpenNeuroDatasets. [[CONP]] uses DataLad as its distributed data management backend. [[ReproNim]] develops and integrates DataLad into its reproducibility toolchain alongside [[NIDM]]. [[Neurobagel]] uses DataLad to manage the [[BIDS]] datasets it indexes for federated cohort search.

## Connections
- Versioning backend for: [[OpenNeuro]], [[CONP]]
- Integrated with: [[ReproNim]], [[Neurobagel]]

## Resources
- https://www.datalad.org
- https://handbook.datalad.org (DataLad Handbook)
- https://github.com/datalad/datalad
- https://doi.org/10.21105/joss.03834 (Halchenko et al. 2021, JOSS)
