---
name: Sequence Alignment Map / Binary Alignment Map / CRAM
aliases:
  - SAM
  - BAM
  - CRAM
  - SAM/BAM/CRAM
  - htslib formats
website: https://samtools.github.io/hts-specs/
type: standard
scope: international
domain:
  - genomics
status: active
founded: 2009
parent_org: GA4GH / hts-specs community (Heng Li / Sanger Institute)
tags:
  - icm/uses
dg-publish: true
---

# SAM / BAM / CRAM — Sequence Alignment Formats

## Overview
SAM (Sequence Alignment Map), BAM (Binary Alignment Map), and CRAM are the universal formats for storing raw and aligned sequencing reads — the primary output of every next-generation sequencing (NGS) pipeline. Developed originally by Heng Li and colleagues at the Wellcome Sanger Institute in 2009 and now governed by [[GA4GH]] through the hts-specs community, these formats form the backbone of all genomics data processing: every sample sequenced at [[iGENSEQ]] passes through SAM/BAM/CRAM before reaching the endpoint formats ([[VCF]] for variants, [[AnnData]] for single-cell expression counts).

The three formats are tightly related:
- **SAM** is a human-readable tab-delimited text format and the reference specification.
- **BAM** is the BGZF-compressed binary equivalent of SAM and the standard working format.
- **CRAM** uses reference-based compression, achieving 30–60% size reduction over BAM, and is the archival standard.

## What These Formats Store
A SAM/BAM/CRAM file stores every sequencing read alongside its alignment to a reference genome:

| Field | Description |
|---|---|
| Read name | Unique identifier for the read |
| FLAG | Bitwise flag encoding strand, pairing, mapping status |
| Reference name | Chromosome / contig the read aligns to |
| Position | 1-based leftmost mapping position |
| MAPQ | Mapping quality (Phred-scaled probability of wrong alignment) |
| CIGAR | Alignment descriptor (matches, insertions, deletions, soft-clips) |
| Sequence | Base calls |
| Quality | Phred-scaled base quality scores |
| Optional tags | Metadata fields (read group, barcode, UMI, sample ID, aligner details) |

The **header section** (lines beginning `@`) stores reference genome metadata, read group information (sample, library, platform), and program records (alignment tool and parameters) — essential provenance for reproducibility.

## The Three Formats in Practice

### SAM
Plain text; human-inspectable with standard tools (`head`, `grep`); used as interchange format and for debugging. Not used for storage or analysis at scale due to size.

### BAM
The working standard. BGZF (Blocked GNU Zip Format) compression enables random access via `.bai` index files — a key property for variant calling and genome browsers. Tools: **samtools**, **Picard**, **GATK**, **IGV**. Typical size: 10–100 GB per whole-genome sample.

### CRAM
Reference-based compression: instead of storing the full sequence, CRAM stores only differences from the reference genome, achieving 30–60% size reduction over BAM with no information loss (lossless) or minor approximation (lossy, for archiving). Requires access to the reference genome for decoding. Increasingly the archival standard — [[EGA]], SRA, and [[EMBL]]-EBI's [[ENA]] all accept CRAM. Governed by [[GA4GH]]; encrypted CRAM via Crypt4GH is the recommended format for controlled-access human genomic data submission.

## Position in the NGS Pipeline

```
Sequencer → FASTQ (raw reads)
              ↓ alignment (BWA-MEM2, STAR, HISAT2, minimap2)
            SAM/BAM/CRAM (aligned reads)
              ↓ variant calling (GATK HaplotypeCaller, DeepVariant)
            VCF (variants)
              ↓ OR ↓ counting (featureCounts, STARsolo, Cell Ranger)
            Count matrix → AnnData / h5ad (single-cell expression)
```

BAM/CRAM is the format that sits between raw sequencing and all downstream analyses — variant calling, expression quantification, structural variant detection, methylation calling, and chromatin accessibility analysis all operate on aligned BAM/CRAM files.

## Key Tools (htslib ecosystem)
The **htslib** C library underpins all major tools operating on these formats:
- **samtools** is the universal toolkit for viewing, sorting, indexing, merging, and gathering statistics on SAM/BAM/CRAM files.
- **Picard** is a Java toolkit for marking duplicates, collecting metrics, fixing mate pairs, and adding read groups.
- **GATK** is the Broad Institute variant calling pipeline and operates on BAM/CRAM.
- **IGV** (Integrative Genomics Viewer) provides interactive BAM visualisation and is used at [[DAC]] and [[iGENSEQ]].
- **DeepVariant** is Google's deep-learning variant caller and takes BAM/CRAM as input.

## Data Deposition
BAM/CRAM files are the primary submission format for controlled-access human genomics repositories:
- **[[EGA]]** (European Genome-phenome Archive) recommends CRAM for all human WGS/WES submissions and requires Crypt4GH encryption.
- **[[dbGaP]]** accepts BAM/CRAM for GWAS and WGS controlled-access submissions.
- **[[NCBI GEO]]** / SRA accepts BAM for aligned RNA-seq, ATAC-seq, and ChIP-seq data.
- **[[EVA]]** accepts VCF derived from BAM/CRAM processing, with raw reads submitted via [[ENA]].

## GA4GH Standards Integration
[[GA4GH]] governs SAM/BAM/CRAM through the hts-specs repository and has built additional standards on top:
- **Crypt4GH** is an encryption standard that wraps BAM/CRAM files for secure federated access.
- **htsget** is a streaming protocol for retrieving subsets of BAM/CRAM over HTTP.
- **DRS** (Data Repository Service) is a cloud-native URL scheme for referencing BAM/CRAM files in federated analyses.
- **WES** (Workflow Execution Service) runs analysis pipelines on remote BAM/CRAM without data transfer.

## Connections
- Governed by: [[GA4GH]] (hts-specs)
- Upstream format: [[FASTQ]] (raw reads from sequencer)
- Downstream formats: [[VCF]] (variant calling), [[AnnData]] (expression quantification)
- Deposited in: [[EGA]], [[dbGaP]], [[NCBI GEO]] / SRA, [[EVA]] (via [[ENA]])
- Encryption: Crypt4GH ([[GA4GH]] standard for controlled-access submissions)
- Relevant to: [[iGENSEQ]] (primary output of all WGS, WES, RNA-seq, ATAC-seq pipelines); [[DAC]] (analysis pipelines operating on BAM/CRAM); [[Banque ADN et Cellules]] (downstream of banked DNA)

## Resources
- https://samtools.github.io/hts-specs/ (SAM/BAM/CRAM specification)
- https://samtools.github.io/hts-specs/SAMv1.pdf (SAM format specification v1)
- https://samtools.github.io/hts-specs/CRAMv3.pdf (CRAM v3 specification)
- https://www.htslib.org (htslib and samtools)
- https://gatk.broadinstitute.org (GATK variant calling pipeline)
- https://igv.org (IGV — BAM/CRAM visualisation)
