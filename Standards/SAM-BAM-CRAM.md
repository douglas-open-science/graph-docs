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
# SAM / BAM / CRAM: Sequence Alignment Formats

## Overview
SAM (Sequence Alignment Map), BAM (Binary Alignment Map), and CRAM are the universal formats for storing aligned sequencing reads, produced by mapping [[FASTQ]] reads to a reference genome. Developed originally by Heng Li and colleagues at the Wellcome Sanger Institute in 2009 and now governed by [[GA4GH]] through the hts-specs community, these formats form the backbone of genomics data processing. Aligned reads stored in SAM/BAM/CRAM serve as the input for all downstream analyses, including variant calling (which produces [[VCF]] files) and expression quantification (which produces count matrices consumed by [[AnnData]] in the Python ecosystem and [[Seurat]] in the R ecosystem).

The three formats are tightly related. SAM is a human-readable tab-delimited text format and the reference specification. BAM is the BGZF-compressed binary equivalent of SAM and the standard working format. CRAM uses reference-based compression, achieving 30-60% size reduction over BAM, and is the archival standard.

## What These Formats Store
A SAM/BAM/CRAM file stores every sequencing read alongside its alignment to a reference genome. The SAM format defines 11 mandatory fields:

| Field | Description |
|---|---|
| Read name (QNAME) | Unique identifier for the read or query template |
| FLAG | Bitwise flag encoding strand, pairing, and mapping status |
| Reference name (RNAME) | Chromosome or contig the read aligns to |
| Position (POS) | 1-based leftmost mapping position |
| MAPQ | Mapping quality (Phred-scaled probability of wrong alignment) |
| CIGAR | Alignment descriptor (matches, insertions, deletions, soft-clips) |
| RNEXT | Reference name of the mate or next read in the template |
| PNEXT | Position of the mate or next read in the template |
| TLEN | Observed template length (insert size, negative for reverse strand mate) |
| Sequence (SEQ) | Base calls |
| Quality (QUAL) | Phred-scaled base quality scores |

Beyond the mandatory fields, optional tags carry metadata such as read group, barcode, UMI, sample ID, and aligner-specific details.

The header section (lines beginning with @) stores reference genome metadata, read group information covering sample, library, and platform, and program records documenting the alignment tool and parameters. This provenance is essential for reproducibility.

## The Three Formats in Practice

### SAM
SAM is a plain text format, human-inspectable with standard command-line tools. It is used as an interchange format and for debugging but is not practical for storage or analysis at scale due to its size.

### BAM
BAM is the working standard. BGZF (Blocked GNU Zip Format) compression enables random access via index files, a key property for variant calling and genome browsers. Two index formats are available:

- The `.bai` index is the classical format but is limited to reference sequences up to approximately 512 Mbp.
- The `.csi` index (coordinate-sorted index) supports arbitrary chromosome sizes and is required for large or non-standard references such as some plant genomes and pangenome assemblies.

Typical size is 50-150 GB per 30x whole-genome sample, with tumour/normal paired datasets or high-coverage runs reaching 150-200 GB.

### CRAM
CRAM uses reference-based compression, storing only differences from the reference genome rather than the full sequence. This achieves 30-60% size reduction over BAM. Lossless mode preserves all information, while lossy mode provides additional compression suitable for archiving. Decoding requires access to the reference genome.

CRAM embeds MD5 checksums of reference sequences in the file header, allowing the decoding process to verify reference identity. When a local reference is absent, a conforming implementation may automatically fetch the correct sequence from a reference server such as those maintained by EBI or NCBI. This is practically relevant when working with CRAM files retrieved from public archives.

CRAM is increasingly the archival standard. [[EGA]], SRA, and [[ENA]] all accept CRAM. Encrypted CRAM via Crypt4GH is the recommended format for controlled-access human genomic data submission, as governed by [[GA4GH]].

## Position in the NGS Pipeline
The sequencer produces raw reads in [[FASTQ]] format. These are mapped to a reference genome during the alignment step, producing a SAM/BAM/CRAM file with every read positioned against the reference. The alignment strategy varies by data type: short-read DNA sequencing uses gapped alignment against the genome, RNA-seq data requires splice-aware alignment to account for introns, and long-read data from third-generation sequencing platforms requires alignment methods tolerant of higher per-base error rates.

From aligned BAM/CRAM files, all downstream analyses branch out:

- Variant calling identifies differences from the reference genome, producing [[VCF]] files.
- Expression quantification summarises aligned reads into count matrices per gene or transcript. For single-cell RNA-seq, the result is a cell-by-gene count matrix that feeds into [[AnnData]] (the standard data structure for Python-based single-cell analysis) or [[Seurat]] (the dominant framework for R-based single-cell analysis). For bulk RNA-seq, a simpler count matrix is produced and may be handled in either ecosystem.
- Structural variant detection, methylation calling, and chromatin accessibility analysis also all operate directly on aligned BAM/CRAM files.

## Data Deposition
BAM/CRAM files are the primary submission format for controlled-access human genomics repositories:

- **[[EGA]]** (European Genome-phenome Archive) recommends CRAM for all human WGS/WES submissions and requires Crypt4GH encryption.
- **[[dbGaP]]** accepts BAM/CRAM for GWAS and WGS controlled-access submissions.
- **SRA** (Sequence Read Archive) accepts aligned BAM for RNA-seq, ATAC-seq, and ChIP-seq data. **[[NCBI GEO]]** accepts the corresponding processed data such as count matrices and peak files, and links to SRA accessions rather than hosting raw aligned reads directly.
- **[[EVA]]** accepts VCF derived from BAM/CRAM processing, with raw reads submitted via [[ENA]].

## GA4GH Standards Integration
[[GA4GH]] governs SAM/BAM/CRAM through the hts-specs repository and has built additional standards on top:

- **Crypt4GH** is an encryption standard that wraps BAM/CRAM files for secure federated access.
- **htsget** is a streaming protocol for retrieving subsets of BAM/CRAM over HTTP.
- **DRS** (Data Repository Service) is a cloud-native URL scheme for referencing BAM/CRAM files in federated analyses.
- **WES** (Workflow Execution Service) standardises the submission and monitoring of analysis workflows on remote compute environments, enabling pipelines to run close to remotely held BAM/CRAM files without requiring data transfer.

## Connections
- Governed by: [[GA4GH]] (hts-specs)
- Upstream format: [[FASTQ]] (raw reads from sequencer)
- Downstream formats: [[VCF]] (variant calling), [[AnnData]] (Python ecosystem), [[Seurat]] (R ecosystem)
- Deposited in: [[EGA]], [[dbGaP]], [[NCBI GEO]] / SRA, [[EVA]] (via [[ENA]])
- Encryption: Crypt4GH ([[GA4GH]] standard for controlled-access submissions)

## Resources
- https://samtools.github.io/hts-specs/ (SAM/BAM/CRAM specification)
- https://github.com/samtools/hts-specs (hts-specs GitHub, active spec development)
- https://samtools.github.io/hts-specs/SAMv1.pdf (SAM format specification v1)
- https://samtools.github.io/hts-specs/CRAMv3.pdf (CRAM v3 specification)