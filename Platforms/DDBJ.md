---
name: DNA Data Bank of Japan
aliases:
  - DDBJ
website: https://www.ddbj.nig.ac.jp
type: repository
scope: international
domain:
  - genomics
status: active
founded: 1986
parent_org: National Institute of Genetics (NIG) / Research Organization of Information and Systems (ROIS), Japan
sources:
  - https://www.ddbj.nig.ac.jp
verified: true
dg-publish: true
---

# DDBJ — DNA Data Bank of Japan

## Overview
The DNA Data Bank of Japan (DDBJ) is Japan's national nucleotide sequence database and the Asian partner in the **International Nucleotide Sequence Database Collaboration (INSDC)**, alongside [[NCBI GEO|NCBI SRA]] (USA) and [[ENA]] / [[EMBL]]-EBI (Europe). DDBJ collects, annotates, and distributes nucleotide sequence data submitted by researchers worldwide, synchronising data daily with its INSDC partners so that a submission to any of the three databases is automatically available from all three.

## DDBJ Services
DDBJ operates several specialised archives under a unified submission portal (D-way). The core **DDBJ** database archives annotated nucleotide sequences, equivalent to GenBank and [[ENA]]. **DRA** (DDBJ Sequence Read Archive) stores sequencing data at two levels: raw reads in [[FASTQ]] format as the direct sequencer output, and aligned reads in [[SAM-BAM-CRAM]] format after mapping to a reference genome. It is equivalent to NCBI SRA and [[ENA]]. **GEA** (Genomic Expression Archive) hosts functional genomics data including RNA-seq and microarray datasets, equivalent to [[NCBI GEO]]. **JGA** (Japanese Genotype-phenotype Archive) provides controlled-access storage for sensitive human genomic and phenotypic data, equivalent to [[EGA]].

## Relevance to Open Neuroscience
DDBJ is relevant as part of the global sequence data infrastructure: sequence data from any study deposited in [[ENA]] or NCBI SRA is automatically mirrored in DDBJ. JGA is a controlled-access repository for sensitive Japanese genomic data from neurological disease cohorts, relevant for international collaborations involving Japanese cohorts. DDBJ's GEA hosts Japanese brain transcriptomics datasets accessible to researchers worldwide.

## Connections
- Part of: INSDC (with [[NCBI GEO|NCBI SRA]] and [[ENA]] / [[EMBL]]-EBI; see https://www.insdc.org)
- Operated by: NIG / ROIS (Japan)
- Controlled-access equivalent: JGA (Japanese Genotype-phenotype Archive; equivalent to [[EGA]])
- Open-access expression data: GEA (equivalent to [[NCBI GEO]])
- Standards: [[FASTQ]], [[SAM-BAM-CRAM]], [[VCF]], [[GA4GH]] (Beacon API)

## Resources
- https://www.ddbj.nig.ac.jp
- https://ddbj.nig.ac.jp/resource/sra-submission (DRA submission)
- https://www.insdc.org (INSDC collaboration overview)
