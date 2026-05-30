---
hideInGraph: true
tags:
  - type/perspective
  - domain/genomics
  - domain/clinical

---

# Rare Disease and Phenotyping

## Phenotyping and disease classification

[[HPO]] (Human Phenotype Ontology) and [[ORDO]] (Orphanet Rare Disease Ontology) are the primary phenotyping standards for rare neurological disease, used to describe clinical features and disease entities in a computable form. [[MONDO]] harmonises disease classifications across [[ICD-10]], [[OMIM]], and [[ORDO]] into a single unified disease hierarchy, enabling cross-database querying and dataset integration.

## Variant databases and curation

[[ClinVar]] is the NCBI reference database for variant pathogenicity classifications, aggregating submissions from clinical laboratories worldwide and assigning consensus classifications based on submitted evidence. [[ClinGen]] expert panels cover hereditary neurological diseases and provide the highest evidence tier in ClinVar, with curated gene-disease validity and variant pathogenicity classifications used by neurogenetics laboratories globally.

## Data exchange standards

[[Phenopackets]] (the GA4GH Phenopacket Schema) is the standard for computable genotype-phenotype data exchange, capturing [[HPO]] phenotypic features, diagnoses, and variant data in a single structured package. [[BBMRI-ERIC]] promotes [[Phenopackets]] and [[OMOP CDM]] for cross-biobank discoverability across European biobank networks.

For the clinical data models and interoperability infrastructure that connect rare disease phenotyping to health data platforms, see [[Health Data and Interoperability]].
