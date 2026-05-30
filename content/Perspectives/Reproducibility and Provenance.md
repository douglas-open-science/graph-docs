---
hideInGraph: true
tags:
  - type/perspective
  - domain/multimodal

---

# Reproducibility and Provenance

## Advocacy and frameworks

[[GFRN]] coordinates national reproducibility networks, including the French Reproducibility Network (RFRR), advocating for open and rigorous research practices across disciplines. [[The Turing Way]] is a community-led open handbook covering reproducible research, project design, collaboration, and research ethics, serving as a cross-cutting methodological reference across the open science ecosystem. [[ECoC]] (ALLEA European Code of Conduct for Research Integrity) is the foundational institutional framework for research integrity across European disciplines, formally recognised by the European Commission as the primary standard for all Horizon-funded projects. Its 2023 revision explicitly addressed open science practices and updated data management guidance in line with GDPR.

## Pre-registration and protocols

[[OSF]] provides the infrastructure for pre-registration and registered reports, through which researchers commit study designs and analysis plans before data collection begins. Registered Reports, adopted by over 300 journals as of 2022, extends this model further: peer review and provisional acceptance occur before data collection, making acceptance conditional on study design quality rather than outcome. [[arXiv]], founded in 1991, established the preprint model for immediate open sharing of scientific work prior to peer review. This practice is now central to open science and has been adopted across biology and medicine through [[bioRxiv]] and [[medRxiv]]. The quantitative biology section of arXiv (q-bio.NC) is a widely used preprint venue for theoretical and computational neuroscience. [[Protocols.io]] provides a platform for sharing versioned, citable step-by-step research protocols, addressing the methods reporting gap that contributes to irreproducibility in published research.

## Computational provenance

Computational reproducibility infrastructure centres on [[ReproNim]], which develops [[NIDM]] as a [[PROV-O]]-based provenance standard and integrates [[DataLad]] for distributed dataset versioning and re-executable workflows. [[DataLad]] itself is co-produced by [[INM Jülich]] (Institut für Neurowissenschaften und Medizin, Forschungszentrum Jülich) and the [[Center for Open Neuroscience]] (CON) at Dartmouth, which also co-leads the [[DANDI Archive]] and maintains NeuroDebian; its director serves on both the [[BIDS]] Steering Committee and the [[NWB]] technical advisory committee, making CON a central node in the reproducibility tooling ecosystem. [[BrainLife.io]] implements this stack in a cloud environment, applying automatic provenance tracking to neuroimaging pipelines run against [[BIDS]]-organised data. Together, [[PROV-O]], [[NIDM]], and [[DataLad]] constitute the provenance layer that makes computational workflows machine-readable and re-executable independent of local infrastructure.

For pre-registration and data management planning, see [[Study Registration and Data Management]]. For a practical guide to open data deposit across modalities, see [[Sharing your data]].
