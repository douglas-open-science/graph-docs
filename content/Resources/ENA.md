---
name: European Nucleotide Archive
aliases:
  - ENA
website: https://www.ebi.ac.uk/ena
status: active
founded: 2008
parent_org: EMBL-EBI
verified: true
last_reviewed: 2026-06-27
tags:
  - type/repository
  - domain/genomics

---

# ENA — European Nucleotide Archive

## Overview
The European Nucleotide Archive (ENA) is the primary European open-access repository for raw nucleotide sequence data, operated by [[EMBL]]-EBI. It is one of three partner databases in the International Nucleotide Sequence Database Collaboration (INSDC), alongside [[SRA]] (NCBI, US) and [[DDBJ]] (Japan), synchronising data daily so that a submission to any one archive becomes accessible via all three. ENA accepts and archives raw sequencing reads (FASTQ, BAM, CRAM), assembled sequences, and annotated sequences from all organisms, and is the mandatory European deposition point for raw sequencing data associated with publications. It is the open-access raw data companion to [[EGA]], which handles controlled-access human genomic data that cannot be publicly released.

## Scope
ENA archives three broad categories of sequence data. Raw reads include [[FASTQ]], BAM, and CRAM files from all sequencing technologies. Assembled sequences cover genome assemblies, transcriptome assemblies, and metagenomes. Annotated sequences include genes, coding sequences, non-coding RNA, and regulatory elements, linked to protein databases (UniProt) and genome browsers (Ensembl).

## Relationship to EGA
ENA and [[EGA]] are complementary archives operated by [[EMBL]]-EBI serving distinct use cases:

| Feature | ENA | [[EGA]] |
|---|---|---|
| Access | Fully open | Controlled (DAC approval required) |
| Data sensitivity | Non-sensitive (model organisms, non-human, aggregated) | Sensitive human genomic/phenotypic data |
| Raw format | FASTQ, BAM, CRAM | FASTQ, BAM, CRAM (Crypt4GH encrypted) |
| Governance | EMBL-EBI (INSDC framework) | EMBL-EBI + CRG (Barcelona) |

In practice, a human genomics study will deposit raw FASTQ/CRAM files in [[EGA]] (controlled access), while the non-sensitive processed outputs (normalised expression matrices, variant summaries) may go to [[NCBI GEO]] or [[EVA]].

## Connections
- relatedTo: [[SRA]] (INSDC partner; nucleotide data synchronised globally between ENA, SRA, and DDBJ)
- relatedTo: [[DDBJ]] (INSDC partner; nucleotide data synchronised globally)
- relatedTo: [[EGA]] (controlled-access counterpart for sensitive human genomic data)
- relatedTo: [[EVA]] (short variant data derived from sequences deposited in ENA)
- isPartOf: [[ELIXIR]] (core data resource)

## Resources
- https://www.ebi.ac.uk/ena
- https://www.ebi.ac.uk/ena/browser/submit (submission portal)
- https://www.insdc.org (INSDC collaboration — ENA, NCBI SRA, and DDBJ)
