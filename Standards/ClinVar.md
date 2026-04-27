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
sources:
  - https://www.ncbi.nlm.nih.gov/clinvar/
  - https://www.ncbi.nlm.nih.gov/clinvar/docs/ftp_primer/
verified: true
dg-publish: true
---

# ClinVar — NCBI Clinical Variant Database

## Overview
ClinVar is a public database for clinical interpretations of genomic variants, operated by NCBI/NIH. It aggregates variant-phenotype relationships submitted by clinical laboratories, research groups, and expert panels worldwide, and assigns each variant a clinical significance classification based on submitted evidence. ClinVar is the primary reference for variant interpretation in clinical genetics and is directly referenced by [[OMIM]], variant annotation pipelines, and [[Phenopackets]].

## What ClinVar Contains
ClinVar holds single nucleotide variants, indels, copy number variants, and structural variants, identified by chromosomal position and HGVS notation. Each variant is associated with diseases coded using [[OMIM]] MIM numbers, MedGen identifiers, [[MONDO]], and [[HPO]] terms. Evidence includes PubMed citations, functional studies, and population frequency data. Submitters include clinical laboratories, expert panels (ClinGen), and research groups.

Clinical significance uses a five-tier classification:
- Pathogenic
- Likely pathogenic
- Uncertain significance (VUS)
- Likely benign
- Benign

## ClinVar and ClinGen
ClinGen (Clinical Genome Resource, https://clinicalgenome.org) is a complementary NIH-funded resource that provides expert panel curation of variant pathogenicity and gene-disease validity. ClinGen Expert Panels covering areas such as hereditary spastic paraplegia, hereditary ataxia, and brain malformations submit curated classifications to ClinVar. ClinGen Gene Curation establishes which genes are definitively associated with specific diseases using standardised evidence frameworks. ClinGen classifications take precedence over individual laboratory submissions in ClinVar.

## Relationship to OMIM and EVA
[[OMIM]] describes the gene-disease relationship; ClinVar describes the specific variant-disease evidence. [[EVA]] is EMBL-EBI's open variant archive and cross-references ClinVar for variants with clinical significance. gnomAD is a population allele frequency database used by ClinVar submitters to calibrate pathogenicity assessments.

## Connections
- Operated by: NCBI / NIH
- Cross-references: [[OMIM]] (disease entries), [[HPO]] (phenotype terms), [[MONDO]] (disease ontology), [[VCF]] (variant format for data download)
- Related: [[EVA]] (EMBL-EBI open variant archive), ClinGen (expert curation)
- Standards: [[VCF]] (variant format), [[Phenopackets]] (variant-phenotype linking)

## Resources
- https://www.ncbi.nlm.nih.gov/clinvar/
- https://clinicalgenome.org (ClinGen, expert variant curation)
- https://gnomad.broadinstitute.org (gnomAD, population allele frequencies)
