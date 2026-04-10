---
name: Human Phenotype Ontology
aliases:
  - HPO
website: https://hpo.jax.org
type: terminology
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 2008
parent_org: The Jackson Laboratory / Monarch Initiative
icon: https://hpo.jax.org/favicon.ico
dg-publish: true
---

# HPO - Human Phenotype Ontology

## Overview
The Human Phenotype Ontology is the standard controlled vocabulary for describing human disease phenotypes — abnormal morphological, physiological, and behavioural features — in a machine-readable, hierarchically organised format. With 18,000+ terms covering all organ systems including the nervous system, HPO is the primary phenotype language for rare disease genomics globally. It is directly integrated into [[Phenopackets]] and is used by virtually every rare disease gene discovery programme, including neurological disease cohorts relevant to [[Paris Brain Institute]].

## Created / Governed By
- The Jackson Laboratory (JAX) and the Monarch Initiative — primary development
- International rare disease community — community-curated ontology
- Endorsed by: [[GA4GH]] (integrated into [[Phenopackets]])

## Key Features
- 18,000+ terms organised in a directed acyclic graph (DAG) hierarchy
- Covers all organ systems; neurology/psychiatry terms are especially rich (e.g. seizure types, cognitive phenotypes, movement disorders, dementia)
- Linked to OMIM, Orphanet, ClinVar, and DECIPHER disease databases
- Available in OWL and OBO formats for computational use
- Updated monthly; versioned releases with stable term identifiers (HP:XXXXXXX)

## Neuroscience Relevance
HPO's neurological and psychiatric sub-ontologies are among the most detailed, covering terms for epilepsy, intellectual disability, autism spectrum, cerebellar ataxia, movement disorders, dementia, white matter abnormalities, and more. These terms are essential for phenotype-driven gene discovery and patient stratification in rare neurology.

## Connections
- Integrated into: [[Phenopackets]] (primary phenotype vocabulary)
- Used by: [[BBMRI-ERIC]], [[ELIXIR]], Orphanet, DECIPHER, ClinVar
- Governed by: [[GA4GH]] (via Phenopackets Work Stream)
- Maps to: [[SNOMED CT]], [[OMOP CDM]] (via concept mapping)
- Complements: [[MONDO]] (disease-level), [[ORDO]] (rare disease specifics)
- Relevant to: [[Paris Brain Institute]] (rare neurological disease research)
- Related terminologies: MONDO (disease ontology), [[UBERON]] (anatomy ontology)

## Resources
- https://hpo.jax.org
- https://github.com/obophenotype/human-phenotype-ontology
- https://obofoundry.org/ontology/hp.html
