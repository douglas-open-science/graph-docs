---
name: ClinVar
aliases:
  - NCBI ClinVar
website: https://www.ncbi.nlm.nih.gov/clinvar/
type: repository
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 2013
parent_org: National Center for Biotechnology Information (NCBI) / NIH
verified: true
dg-publish: true
---

# ClinVar — NCBI Clinical Variant Database

## Overview
ClinVar is a public database for clinical interpretations of genomic variants, operated by NCBI/NIH. It aggregates variant-phenotype relationships submitted by clinical laboratories, research groups, and expert panels worldwide, and assigns each variant a clinical significance classification based on submitted evidence. ClinVar is the primary reference for variant interpretation in clinical genetics and is directly referenced by [[OMIM]], variant annotation pipelines, and [[Phenopackets]]. Variants in ClinVar are identified using HGVS notation and are increasingly assigned [[VRS]] globally unique computed identifiers to enable reliable cross-system deduplication.

## What ClinVar Contains
ClinVar holds single nucleotide variants, indels, copy number variants, and structural variants. Each variant is associated with diseases coded using [[OMIM]] MIM numbers, MedGen identifiers, [[MONDO]], and [[HPO]] terms. Evidence includes PubMed citations, functional studies, and population frequency data from resources such as gnomAD. Submitters include clinical laboratories, expert panels ([[ClinGen]]), and research groups.

Clinical significance uses a five-tier classification: Pathogenic, Likely pathogenic, Uncertain significance (VUS), Likely benign, and Benign. Evidence is rated using a star system: one star for a single submitter, two stars for multiple submitters with no conflicts, three stars for expert panel review, and four stars for practice guideline classification.

## ClinVar and ClinGen
[[ClinGen]] (Clinical Genome Resource) is a complementary NIH-funded programme that provides expert panel curation of variant pathogenicity and gene-disease validity, submitting curated classifications directly to ClinVar. ClinGen Expert Panels covering areas such as hereditary spastic paraplegia, hereditary ataxia, brain malformations, and epilepsy genetics submit curated classifications that receive ClinVar's highest evidence tier (three or four stars). ClinGen classifications take precedence over individual laboratory submissions. The [[ClinGen]] Allele Registry assigns globally unique identifiers to variants using a framework compatible with [[VRS]].

## Relationship to OMIM and EVA
[[OMIM]] describes the gene-disease relationship; ClinVar describes the specific variant-disease evidence. [[EVA]] is EMBL-EBI's open variant archive and cross-references ClinVar for variants with clinical significance.

## Connections
- Operated by: NCBI / NIH
- Expert curation upstream: [[ClinGen]]
- Accessions forwarded to: [[dbSNP]] (for genome mapping and rs number assignment)
- Cross-references: [[OMIM]] (disease entries), [[HPO]] (phenotype terms), [[MONDO]] (disease ontology)
- Variant formats: [[VCF]], [[VRS]] (computed identifiers)
- Related: [[EVA]] (EMBL-EBI open variant archive), [[Phenopackets]] (variant-phenotype linking)

## Resources
- https://www.ncbi.nlm.nih.gov/clinvar/
- https://clinicalgenome.org (ClinGen — expert variant curation)
- https://gnomad.broadinstitute.org (gnomAD — population allele frequencies)
- https://vrs.ga4gh.org (VRS — globally unique variant identifiers)
