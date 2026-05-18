---
hideInGraph: true
tags:
  - type/perspective
  - domain/genomics

---

# Genomics and Single-Cell Data

Genomic sequencing produces data at three successive levels, each with its own formats and repositories.

## Sequencing pipeline

Raw reads in [[FASTQ]] format are the direct sequencer output. Open-access reads are deposited in [[ENA]], [[SRA]], and [[DDBJ]]. Sensitive human data is archived in controlled-access repositories such as [[EGA]] and [[dbGaP]]. Aligned reads in [[SAM-BAM-CRAM]] format are produced by mapping raw reads to a reference genome and form the working format for all downstream analyses. Human BAM/CRAM is typically archived in [[EGA]] or [[dbGaP]] under controlled access. Variants in [[VCF]] format are derived from aligned reads by variant calling and can usually be shared openly as an anonymised summary. They are deposited in [[EVA]] (Europe) or [[dbSNP]] (US). [[VRS]] is the [[GA4GH]] standard for computationally precise, globally unique variant identifiers that complement VCF notation across genome builds. For expression studies, the endpoint is count matrices rather than VCF, deposited in [[NCBI GEO]] (open) or [[EGA]] (controlled access). All of these formats and repositories are governed by [[GA4GH]] standards for data access and interoperability.

## Single-cell data

Single-cell data uses [[AnnData]] as the exchange format and [[Cell Ontology]] for cell type annotation. [[BICAN]] is building a multi-resolution mammalian brain cell atlas and [[CELLxGENE]] is an open portal for exploring and downloading single-cell data.
