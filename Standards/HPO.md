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
sources:
  - https://hpo.jax.org
  - https://obofoundry.org/ontology/hp.html
verified: true
dg-publish: true
---

# HPO — Human Phenotype Ontology

## Overview
The Human Phenotype Ontology is the standard controlled vocabulary for describing human disease phenotypes in a machine-readable, hierarchically organised format. With over 18,000 terms as of 2024 covering all organ systems including the nervous system, HPO is the primary phenotype language for rare disease genomics globally. It is directly integrated into [[Phenopackets]] and is used by virtually every rare disease gene discovery programme.

## Created / Governed By
HPO is developed primarily by The Jackson Laboratory (JAX) and the Monarch Initiative. It is a community-curated ontology maintained by the international rare disease community and endorsed by [[GA4GH]] through integration into [[Phenopackets]].

## Key Features
- HPO contains over 18,000 terms organised in a directed acyclic graph (DAG) hierarchy.
- It covers all organ systems, with especially rich coverage of neurology and psychiatry including seizure types, cognitive phenotypes, movement disorders, and dementia.
- Terms are linked to OMIM, Orphanet, ClinVar, and DECIPHER disease databases.
- It is available in OWL and OBO formats for computational use.
- Releases are monthly with stable versioned term identifiers in the format HP:XXXXXXX.

## Neuroscience Relevance
HPO's neurological and psychiatric sub-ontologies are among the most detailed, covering terms for epilepsy, intellectual disability, autism spectrum, cerebellar ataxia, movement disorders, dementia, white matter abnormalities, and more. These terms are essential for phenotype-driven gene discovery and patient stratification in rare neurology.

## Connections
- Integrated into: [[Phenopackets]] (primary phenotype vocabulary)
- Used by: [[BBMRI-ERIC]], [[ELIXIR]], Orphanet, DECIPHER, ClinVar
- Governed by: [[GA4GH]] (via Phenopackets Work Stream)
- Maps to: [[SNOMED CT]], [[OMOP CDM]] (via concept mapping)
- Complements: [[MONDO]] (disease-level), [[ORDO]] (rare disease specifics)
- Part of: [[OBO Foundry]] (https://obofoundry.org/ontology/hp.html)

## Resources
- https://hpo.jax.org
- https://github.com/obophenotype/human-phenotype-ontology
- https://obofoundry.org/ontology/hp.html
