---
name: Gene Ontology
aliases:
  - GO
  - Gene Ontology Consortium
website: https://geneontology.org
type: terminology
scope: international
domain:
  - genomics
  - multimodal
status: active
founded: 1998
parent_org: Gene Ontology Consortium
sources:
  - https://geneontology.org
  - https://doi.org/10.1038/s41586-023-06424-z
verified: true
dg-publish: true
---

# GO — Gene Ontology

## Overview
The Gene Ontology is a controlled vocabulary for describing gene product attributes across all organisms, developed by the Gene Ontology Consortium since 1998. It is organised into three independent ontologies covering biological processes, molecular functions, and cellular components. GO terms are used to annotate gene products in databases worldwide, enabling systematic cross-species functional analysis of genomic and transcriptomic data.

## Three Ontology Domains
- **Biological Process (BP)**: the larger biological processes accomplished by multiple molecular activities (e.g. synaptic transmission, myelination, axon guidance)
- **Molecular Function (MF)**: the biochemical activities of individual gene products (e.g. kinase activity, ion channel activity, receptor binding)
- **Cellular Component (CC)**: the locations where a gene product is active (e.g. synapse, mitochondrion, nucleus)

## Usage in Neuroscience
GO enrichment analysis is used in transcriptomics to identify biological processes dysregulated in neurological disease conditions. In single-cell RNA-seq workflows, GO terms support cell type annotation and cluster functional characterisation. Cross-species functional comparison uses GO annotations from model organisms. GO Molecular Function terms are also used to identify molecular pathways relevant to drug target identification.

## Integration with Other Standards
[[OMOP CDM]] uses GO terms in pharmacogenomics and biomarker modules. GO complements [[HPO]] in rare disease genomics workflows, with GO covering gene function and HPO covering phenotype. Variant functional annotation pipelines map variants to GO terms via affected genes, linking [[VCF]] data to functional context.

## Connections
- Produced by: Gene Ontology Consortium (founding members include EBI, ZFIN, MGI, FlyBase, SGD, WormBase)
- Hosted at: EBI (QuickGO browser), Gene Ontology Consortium (AmiGO browser)
- Used by: [[IFB]] (bioinformatics pipelines)
- Complements: [[HPO]] (phenotype), [[MONDO]] (disease), [[ChEBI]] (chemical entities)
- Part of: [[OBO Foundry]] (https://obofoundry.org)

## Resources
- https://geneontology.org
- https://amigo.geneontology.org (AmiGO browser)
- https://www.ebi.ac.uk/QuickGO (QuickGO browser, EBI)
- https://obofoundry.org/ontology/go.html (OBO Foundry entry)
