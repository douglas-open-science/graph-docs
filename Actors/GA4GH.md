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
dg-publish: true
---

# GA4GH - Global Alliance for Genomics and Health

## Overview
GA4GH is the international standards-setting body for genomics and health-related data sharing, analogous to [[INCF]] for neuroscience. Founded in 2013 by a consortium of research and clinical institutions, it develops a coordinated suite of technical standards and policy frameworks to enable responsible, federated sharing of genomic and clinical data at scale. Its standards are directly relevant to [[Paris Brain Institute]] through neurogenomics research, rare neurological disease diagnostics, and compliance with [[EHDS]] secondary use requirements.

## Standards Governed
- [[VCF]] — Variant Call Format; the universal standard for genomic variant data
- [[Phenopackets]] — computable phenotype + genomic data exchange standard (ISO approved)
- [[SAM-BAM-CRAM]] — sequence alignment formats for raw and aligned sequencing reads
- Data Use Ontology (DUO) — machine-readable consent and data access conditions
- Beacon API — protocol for querying variant presence across federated datasets
- Variation Representation Specification (VRS) — unambiguous computational representation of genomic variants
- Crypt4GH — encryption standard for genomic files (BAM, CRAM, VCF)
- Data Repository Service (DRS), Workflow Execution Service (WES), Task Execution Service (TES) — cloud-native APIs for data access and analysis

## Organisation
GA4GH works through eight thematic Work Streams (Clinical & Phenotypic Data Capture, Data Security, Genomic Knowledge Standards, Large Scale Genomics, Metadata, Network & Cloud, Regulatory & Ethics, and Variant Interpretation) and is informed by 24+ Driver Projects representing major genomics initiatives.

## GA4GH Neuroscience Community
The **GA4GH Neuroscience Community** (https://www.ga4gh.org/community/neuroscience-community/) is a cross-cutting community of practice co-led by GA4GH and [[INCF]], focused on applying GA4GH genomic data standards to neuroscience research. It works on:
- Adapting [[Phenopackets]] and [[VCF]] for neurological disease genomics
- Connecting brain disease genomics with clinical phenotype data ([[HPO]], [[ORDO]])
- Interoperability between genomics repositories ([[EGA]], [[dbGaP]]) and neuroscience data archives ([[DANDI Archive]], [[OpenNeuro]])
- Relevant to [[Paris Brain Institute]] through neurogenomics programmes and [[iGENSEQ]] data deposition

## Connections
- Standards produced: [[VCF]], [[Phenopackets]], [[SAM-BAM-CRAM]]
- Ontologies used: [[HPO]] (Human Phenotype Ontology, integrated in Phenopackets)
- Interoperates with: [[HL7 FHIR]], [[OMOP CDM]], [[SNOMED CT]]
- Adopted by: [[BBMRI-ERIC]], [[ELIXIR]], [[UK Biobank]], [[Health Data Hub]]
- Required by: [[EHDS]] (genomic data secondary use from March 2031)
- Partners: [[INCF]] (GA4GH–INCF Neuroscience Community co-lead programme)
- Related: [[BBMRI-ERIC]], [[EATRIS]], [[ECRIN]]

## Resources
- https://www.ga4gh.org
- https://www.ga4gh.org/genomic-data-toolkit/
