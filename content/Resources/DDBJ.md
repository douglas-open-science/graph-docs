---
name: DNA Data Bank of Japan
aliases:
  - DDBJ
website: https://www.ddbj.nig.ac.jp
status: active
founded: 1986
parent_org: National Institute of Genetics (NIG) / Research Organization of Information and Systems (ROIS), Japan
verified: true
tags:
  - type/repository
  - domain/genomics

---

# DDBJ — DNA Data Bank of Japan

## Overview
The DNA Data Bank of Japan (DDBJ) is Japan's national nucleotide sequence database and the Asian partner in the International Nucleotide Sequence Database Collaboration (INSDC), alongside [[SRA|NCBI SRA]] (USA) and [[ENA]] / [[EMBL]]-EBI (Europe). DDBJ collects, annotates, and distributes nucleotide sequence data submitted by researchers worldwide, synchronising data daily with its INSDC partners so that a submission to any of the three databases is automatically available from all three.

## DDBJ Services
DDBJ operates several specialised archives under a unified submission portal (D-way). The core DDBJ database archives annotated nucleotide sequences, equivalent to GenBank and [[ENA]]. DRA (DDBJ Sequence Read Archive) stores sequencing data at two levels: raw reads in [[FASTQ]] format as the direct sequencer output, and aligned reads in [[SAM-BAM-CRAM]] format after mapping to a reference genome. It is equivalent to NCBI SRA and [[ENA]]. GEA (Genomic Expression Archive) hosts functional genomics data including RNA-seq and microarray datasets, equivalent to [[NCBI GEO]]. JGA (Japanese Genotype-phenotype Archive) provides controlled-access storage for sensitive human genomic and phenotypic data, equivalent to [[EGA]].

## Connections
- relatedTo: [[ENA]] (INSDC partner; nucleotide data synchronised globally between DDBJ, ENA, and NCBI SRA)
- relatedTo: [[SRA]] (INSDC partner; nucleotide data synchronised globally)
- relatedTo: [[EGA]] (JGA is DDBJ's controlled-access equivalent for sensitive human genomic data)

## Resources
- https://www.ddbj.nig.ac.jp
- https://ddbj.nig.ac.jp/resource/sra-submission (DRA submission)
- https://www.insdc.org (INSDC collaboration overview)
