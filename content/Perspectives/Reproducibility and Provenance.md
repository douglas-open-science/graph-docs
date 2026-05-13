---
tags:
  - type/perspective
  - domain/multimodal

---

# Reproducibility and Provenance

[[GFRN]] coordinates national reproducibility networks including the [[Ouvrir la Science]]-aligned French network (RFRR), advocating for open and rigorous research practices across disciplines. [[The Turing Way]] is a community-led open handbook covering reproducible research, project design, collaboration, and research ethics, serving as a cross-cutting methodological reference across the open science ecosystem. [[OSF]] provides the pre-registration and registered reports infrastructure through which researchers commit study designs and analysis plans before data collection, reducing publication bias. [[Protocols.io]] is the primary platform for sharing versioned, citable step-by-step research protocols, addressing the methods reporting gap that contributes to irreproducibility in published research. The technical infrastructure for computational reproducibility centres on [[ReproNim]], which develops [[NIDM]] as its primary provenance standard, built formally on [[PROV-O]], and integrates [[DataLad]] for distributed dataset versioning and re-executable analysis workflows. [[BrainLife.io]] implements this stack in a cloud environment, applying automatic provenance tracking to neuroimaging pipelines run against [[BIDS]]-organised data from [[OpenNeuro]] and [[DANDI Archive]]. Together, [[PROV-O]], [[NIDM]], and [[DataLad]] constitute the provenance layer that makes computational workflows machine-readable and re-executable independent of local infrastructure.
