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
dg-publish: true
---

# ClinVar — NCBI Clinical Variant Database

## Overview
ClinVar is the authoritative public database for clinical interpretations of genomic variants, operated by NCBI/NIH. It aggregates variant-phenotype relationships submitted by clinical laboratories, research groups, and expert panels worldwide, and assigns each variant a **clinical significance classification** based on submitted evidence. ClinVar is the primary reference for variant interpretation in clinical genetics and is directly referenced by [[OMIM]], [[VCF]] annotation pipelines, and [[Phenopackets]].

## What ClinVar Contains
- **Variants** include single nucleotide variants (SNVs), indels, copy number variants, and structural variants, identified by chromosomal position and HGVS notation.
- **Clinical significance** uses a five-tier classification: Pathogenic, Likely pathogenic, Uncertain significance (VUS), Likely benign, and Benign.
- **Conditions** associate each variant with diseases coded using [[OMIM]] MIM numbers, MedGen identifiers, [[MONDO]], and [[HPO]] terms.
- **Evidence** includes PubMed citations, functional studies, and population data from gnomAD.
- **Submitters** include clinical laboratories, expert panels (ClinGen), and research groups.

## ClinVar and ClinGen
**ClinGen** (Clinical Genome Resource, https://clinicalgenome.org) is a complementary NIH-funded resource that provides expert panel curation of variant pathogenicity and gene-disease validity:
- ClinGen Expert Panels (e.g. Hereditary Spastic Paraplegia, Hereditary Ataxia, Brain Malformations) submit curated classifications to ClinVar
- ClinGen Gene Curation establishes which genes are definitively associated with specific diseases using standardised evidence frameworks
- ClinGen classifications supersede individual laboratory submissions in ClinVar

## Relationship to OMIM and EVA
ClinVar sits at the intersection of variant databases and disease databases:
- **[[OMIM]]** — describes the gene-disease relationship; ClinVar describes the specific variant-disease evidence
- **[[EVA]]** — EMBL-EBI's open variant archive; EVA and ClinVar cross-reference each other for variants with clinical significance
- **gnomAD** — population allele frequency database used by ClinVar submitters to calibrate pathogenicity (rare variants more likely pathogenic)

## Connections
- Operated by: NCBI / NIH
- Cross-references: [[OMIM]] (disease entries), [[HPO]] (phenotype terms), [[MONDO]] (disease ontology), [[VCF]] (variant format for data download)
- Used in: variant annotation pipelines (Ensembl VEP, ANNOVAR, Franklin)
- Related: [[EVA]] (EMBL-EBI open variant archive), ClinGen (expert curation)
- Standards: [[VCF]] (variant format), [[Phenopackets]] (variant-phenotype linking)

## Resources
- https://www.ncbi.nlm.nih.gov/clinvar/
- https://clinicalgenome.org (ClinGen — expert variant curation)
- https://gnomad.broadinstitute.org (gnomAD — population allele frequencies)
- https://www.ncbi.nlm.nih.gov/clinvar/docs/ftp_primer/ (ClinVar FTP data download)
