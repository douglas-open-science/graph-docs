---
name: Variant Call Format
aliases:
  - VCF
  - BCF
website: https://samtools.github.io/hts-specs/VCFv4.4.pdf
type: standard
scope: international
domain:
  - genomics
status: active
founded: 2010
parent_org: GA4GH / hts-specs community
icon: https://www.ga4gh.org/favicon.ico
tags:
  - icm/uses
dg-publish: true
---

# VCF - Variant Call Format

## Overview
VCF is the universal file format for storing genomic variant data — single nucleotide polymorphisms (SNPs), insertions/deletions (indels), structural variants, and copy number variants. Originally developed by the 1000 Genomes Project in 2010, it is now maintained by [[GA4GH]] through the hts-specs community and is as foundational to genomics as [[DICOM]] is to medical imaging. Every genomics study, including neurogenomics and psychiatric genetics research, produces and exchanges data in VCF format. BCF (Binary Call Format) is the compressed binary equivalent.

## Created / Governed By
- [[GA4GH]] — maintains the VCF specification via the hts-specs repository
- 1000 Genomes Project — original development (2010)

## Key Features
- VCF is a tab-delimited text format with a structured header and data sections.
- It supports multi-sample genotyping across cohorts of any size.
- It encodes genotype quality scores, read depths, and filter flags.
- BCF is its compressed binary equivalent, enabling efficient storage and random access.
- It is widely supported by all major genomics tools including GATK, bcftools, and Plink.

## Connections
- Governed by: [[GA4GH]]
- Companion formats: [[SAM-BAM-CRAM]] (aligned reads that VCF is derived from; also GA4GH-maintained)
- Used in conjunction with: [[Phenopackets]] (links variants to phenotype)
- Relevant data resources: [[UK Biobank]] (whole-exome/genome data), [[BBMRI-ERIC]] (biobank genomics), [[ADNI]] (genetics)
- Mandated for: [[EHDS]] secondary use of genomic data (from March 2031)
- FAIR deposit: requires persistent identifiers and rich metadata per [[GA4GH]] guidelines

## Resources
- https://samtools.github.io/hts-specs/VCFv4.4.pdf
- https://github.com/samtools/hts-specs
