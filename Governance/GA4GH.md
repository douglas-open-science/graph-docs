---
name: Global Alliance for Genomics and Health
aliases:
  - GA4GH
website: https://www.ga4gh.org
type: consortium
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 2013
sources:
  - https://www.ga4gh.org/about-us/
  - https://www.ga4gh.org/genomic-data-toolkit/
verified: true
dg-publish: true
---

# GA4GH — Global Alliance for Genomics and Health

## Overview
GA4GH is the international standards-setting body for genomics and health-related data sharing, analogous to [[INCF]] for neuroscience. Founded in 2013 by a consortium of research and clinical institutions, it develops a coordinated suite of technical standards and policy frameworks to enable responsible, federated sharing of genomic and clinical data at scale. Its standards are directly relevant to [[Paris Brain Institute]] through neurogenomics research, rare neurological disease diagnostics, and compliance with [[EHDS]] secondary use requirements.

## Standards Governed
- [[VCF]] is the Variant Call Format, the universal standard for representing genomic variant data.
- [[Phenopackets]] is a computable standard for exchanging phenotype and genomic data, approved as ISO/TS 5435.
- [[SAM-BAM-CRAM]] are the sequence alignment formats for storing raw and aligned sequencing reads.
- The Data Use Ontology (DUO) provides machine-readable codes for expressing consent and data access conditions.
- The Beacon API is a protocol for querying variant presence across federated datasets without transferring data.
- The Variation Representation Specification (VRS) provides unambiguous computational representations of genomic variants.
- Crypt4GH is an [encryption standard](https://samtools.github.io/hts-specs/crypt4gh.pdf) that wraps genomic files (BAM, CRAM, VCF) for secure federated access.
- The Data Repository Service (DRS), Workflow Execution Service (WES), and Task Execution Service (TES) are cloud-native APIs for data access and remote analysis.

## Organisation
GA4GH works through eight thematic Work Streams (Clinical & Phenotypic Data Capture, Data Security, Genomic Knowledge Standards, Large Scale Genomics, Metadata, Network & Cloud, Regulatory & Ethics, and Variant Interpretation) and is informed by 24+ Driver Projects representing major genomics initiatives.

## GA4GH Neuroscience Community
The **GA4GH Neuroscience Community** (https://www.ga4gh.org/community/neuroscience-community/) is a cross-cutting community of practice co-led by GA4GH and [[INCF]], focused on applying GA4GH genomic data standards to neuroscience research. It works on:
- Adapting [[Phenopackets]] and [[VCF]] for neurological disease genomics
- Connecting brain disease genomics with clinical phenotype data ([[HPO]], [[ORDO]])
- Interoperability between genomics repositories ([[EGA]], [[dbGaP]]) and neuroscience data archives ([[DANDI Archive]], [[OpenNeuro]])

## Connections
- Standards produced: [[VCF]], [[Phenopackets]], [[SAM-BAM-CRAM]]
- Ontologies used: [[HPO]] (Human Phenotype Ontology, integrated in Phenopackets)
- Interoperates with: [[HL7 FHIR]], [[OMOP CDM]], [[SNOMED CT]]
- Adopted by: [[BBMRI-ERIC]], [[ELIXIR]], [[UK Biobank]], [[Health Data Hub]]
- Partners: [[INCF]] (GA4GH–INCF Neuroscience Community co-lead programme)
- Related: [[BBMRI-ERIC]], [[EATRIS]], [[ECRIN]]

## Resources
- https://www.ga4gh.org
- https://www.ga4gh.org/genomic-data-toolkit/
- https://samtools.github.io/hts-specs/crypt4gh.pdf (Crypt4GH specification)
