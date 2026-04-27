---
name: Cell Ontology
aliases:
  - CL
  - Cell Ontology CL
website: https://cell-ontology.github.io
type: terminology
scope: international
domain:
  - genomics
  - multimodal
status: active
founded: 2004
parent_org: OBO Foundry
sources:
  - https://cell-ontology.github.io
  - https://obofoundry.org/ontology/cl.html
verified: true
dg-publish: true
---

# Cell Ontology (CL)

## Overview
The Cell Ontology (CL) is the [[OBO Foundry]] standard ontology for describing cell types across all organisms. It provides a controlled vocabulary of approximately 2,500 cell type terms as of 2024, organised in parent-child relationships so that querying a broad term such as "neuron" retrieves all its subtypes. CL has become an important resource for annotating cell type identities in single-cell datasets produced by projects such as [[BICAN]] and [[Human Brain Project]].

## Neuroscience Coverage
CL has detailed coverage of neural and glial cell types. Terms are organised from broad classes down to specific subtypes (examples given for each):
- Neurons: excitatory, inhibitory, dopaminergic, serotonergic, cholinergic, glutamatergic, GABAergic
- Interneurons: parvalbumin+, somatostatin+, VIP+
- Astrocytes: fibrous, protoplasmic
- Oligodendrocytes: mature myelinating, oligodendrocyte precursor cells (OPCs)
- Microglia: homeostatic, activated, disease-associated
- Ependymal cells, radial glia, neural stem cells
- Vascular cells: endothelial cells, pericytes, smooth muscle cells

## Integration with Single-Cell Workflows
CL terms are used for cell type annotation in single-cell data. The CELLxGENE Data Portal (Chan Zuckerberg Initiative) requires CL terms for all cell type annotations. [[BICAN]] uses CL for all annotated cell types in the mammalian brain atlas. [[Human Brain Project]] brain cell types in [[EBRAINS]] data are linked to CL.

## OBO Foundry Integration
[[UBERON]] provides the anatomical location of cell types. [[GO]] covers biological processes carried out by cell types. [[HPO]] uses cell type changes as phenotypic features. [[MONDO]] links cell type involvement to diseases.

## Connections
- Part of: [[OBO Foundry]] (with [[HPO]], [[UBERON]], [[MONDO]], [[GO]])
- Used by: [[BICAN]] (brain cell atlas), CELLxGENE (CZI data portal)
- Integrates with: [[UBERON]] (anatomy), [[GO]] (function), [[HPO]] (phenotypes)
- Format: OWL and OBO; terms identified as `CL:XXXXXXX`
- Used in: AnnData/h5ad single-cell data, [[EBRAINS]] data deposits

## Resources
- https://cell-ontology.github.io
- https://obofoundry.org/ontology/cl.html (OBO Foundry CL page)
- https://www.ebi.ac.uk/ols/ontologies/cl (EBI Ontology Lookup Service)
- https://cellxgene.cziscience.com (CELLxGENE — requires CL annotations)
