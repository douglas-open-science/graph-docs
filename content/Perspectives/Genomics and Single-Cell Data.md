---
hideInGraph: true
tags:
  - type/perspective
  - domain/genomics

---

# Genomics and Single-Cell Data

Genomic sequencing produces data at successive stages — raw reads, aligned sequences, and processed variants or expression matrices — each with its own formats, repositories, and governance.

## Raw reads

Raw reads in [[FASTQ]] format are the direct output of sequencing instruments. Open-access data is deposited in the three INSDC partner archives: [[ENA]] (Europe), [[SRA]] (USA), and [[DDBJ]] (Japan), which synchronise their holdings daily. Sensitive human data, where consent or privacy conditions prevent open release, is archived in controlled-access repositories: [[EGA]] (Europe) or [[dbGaP]] (USA).

## Alignment

Aligned reads in [[SAM-BAM-CRAM]] format are produced by mapping raw reads to a reference genome and form the working format for all downstream analyses. Human BAM and CRAM files are typically archived under controlled access in [[EGA]] or [[dbGaP]], using the same access frameworks as the raw reads they derive from.

## Variants and expression

Variants in [[VCF]] format are derived from aligned reads by variant calling and can usually be shared openly as anonymised summary data. Open-access variant submissions go to [[EVA]] (Europe) or [[dbSNP]] (USA). Clinical significance classifications are curated in [[ClinVar]], with authoritative expert panel assessments from [[ClinGen]]. [[VRS]] is the [[GA4GH]] standard for computationally precise, globally unique variant identifiers that complement VCF notation across genome builds. For expression studies, the endpoint is count matrices rather than variants, deposited in [[NCBI GEO]] (open) or [[EGA]] (controlled access).

## Standards and governance

The core sequence and variant formats ([[SAM-BAM-CRAM]], [[VCF]], [[VRS]], [[Phenopackets]]) are standardised by [[GA4GH]], which also provides data access and interoperability APIs adopted by controlled-access repositories including [[EGA]] and [[dbGaP]].

## Single-cell data

Single-cell data uses [[AnnData]] as the exchange format and [[Cell Ontology]] for cell type annotation. [[BICAN]] is building a multi-resolution mammalian brain cell atlas, with data deposited in the [[NeMO Archive]] and [[CELLxGENE]]. [[CELLxGENE]] provides interactive exploration and a programmatic Census API for large-scale cross-dataset analysis.
