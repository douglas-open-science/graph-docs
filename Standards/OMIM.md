---
name: Online Mendelian Inheritance in Man
aliases:
  - OMIM
website: https://omim.org
type: terminology
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 1966
parent_org: Johns Hopkins University / McKusick-Nathans Institute of Genetic Medicine
sources:
  - https://omim.org
verified: true
dg-publish: true
---

# OMIM — Online Mendelian Inheritance in Man

## Overview
Online Mendelian Inheritance in Man (OMIM) is a compendium of human genes and genetic phenotypes, maintained by Johns Hopkins University since 1966 (originally as a print catalogue by Victor McKusick). Each entry has a unique MIM number identifying either a gene or a phenotype, and describes the molecular basis, inheritance pattern, clinical features, and genotype-phenotype relationships. OMIM is used in rare disease genomics, variant interpretation, and neurogenomics workflows.

## MIM Number System
OMIM assigns unique 6-digit identifiers with prefix symbols indicating the entry type. A hash (#) prefix indicates a phenotype with known molecular basis. A percent (%) prefix indicates a phenotype with unknown or suspected genetic basis. A plus (+) prefix indicates a gene of known sequence and phenotype. Gene entries describe the gene, its function, and associated phenotypes. Phenotype entries describe the disease, its clinical features, inheritance, and causative genes.

## Role in Neurological Disease Research
OMIM is used to identify causative genes for rare neurological diseases including rare movement disorders, hereditary ataxias, hereditary spastic paraplegias, lysosomal storage diseases, and channelopathies. Clinical genetics labs use OMIM phenotype entries as a reference when classifying variants as pathogenic.

## Integration with Open Science Standards
[[HPO]] phenotype entries cross-reference OMIM as a source for rare disease phenotype descriptions. [[MONDO]] integrates OMIM MIM numbers, with OMIM cross-references in MONDO rare disease concepts. [[ORDO]] maps its Orphanet identifiers to OMIM MIM numbers. [[Phenopackets]] uses OMIM disease IDs alongside HPO terms to describe rare disease cases.

## Connections
- Produced by: Johns Hopkins University / McKusick-Nathans Institute
- Maps to / cross-references: [[HPO]], [[MONDO]], [[ORDO]], [[Phenopackets]]
- Used by: [[ERN Vocabularies]] (ERN-RND, ERN-EpiCARE rare disease registries), clinical genetics labs
- Related: ClinVar (NCBI clinical variant classifications referencing OMIM)

## Resources
- https://omim.org
- https://omim.org/downloads (bulk data downloads, CC BY-NC-ND licence)
