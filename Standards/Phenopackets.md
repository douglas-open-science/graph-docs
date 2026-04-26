---
name: GA4GH Phenopacket Schema
aliases:
  - Phenopackets
  - GA4GH Phenopackets
website: https://www.ga4gh.org/product/phenopackets/
type: standard
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 2019
parent_org: GA4GH
sources:
  - https://www.ga4gh.org/product/phenopackets/
  - https://phenopacket-schema.readthedocs.io
verified: true
dg-publish: true
---

# Phenopackets — GA4GH Phenopacket Schema

## Overview
The GA4GH Phenopacket Schema is a community standard for the computable exchange of clinical and phenotypic data linked to genomic information. It provides a human- and machine-readable structure that captures a patient's phenotypic features (using [[HPO]] terms), diagnoses, biosample data, genomic variants (via [[VCF]] / VRS), medical actions, and pedigree information in a single coherent package. Adopted as an ISO standard (ISO/TS 5435:2022), it is the key bridge between the clinical phenotype world and the genomics world.

## Created / Governed By
- [[GA4GH]] — Clinical & Phenotypic Data Capture Work Stream
- ISO approved as ISO/TS 5435:2022

## Key Features
- Phenopackets links phenotypic descriptions (using [[HPO]]) to genomic variant data ([[VCF]] and VRS).
- It supports rare disease, complex disease, and cancer use cases.
- It integrates pedigree data for Mendelian disease analysis.
- Its modular design makes it compatible with any ontology or terminology.
- It is interoperable with [[HL7 FHIR]] via a published FHIR implementation guide.
- It is interoperable with [[OMOP CDM]] for EHR-linked cohorts.

## Use Cases in Neuroscience
- Rare neurological disease diagnostics (e.g. rare epilepsies, rare dementias)
- Neurogenomics cohort phenotyping for GWAS and rare variant studies
- Patient stratification in precision neurology
- Data submission to [[BBMRI-ERIC]] biobank network and [[EHDS]] secondary use

## Connections
- Governed by: [[GA4GH]]
- Ontology used: [[HPO]] (Human Phenotype Ontology — primary phenotype vocabulary)
- Variant format: [[VCF]], GA4GH VRS
- Interoperates with: [[HL7 FHIR]], [[OMOP CDM]], [[SNOMED CT]]
- Adopted by: [[BBMRI-ERIC]], [[ELIXIR]], [[EHDS]] (genomic secondary use)

## Resources
- https://www.ga4gh.org/product/phenopackets/
- https://phenopacket-schema.readthedocs.io
- https://github.com/phenopackets/phenopacket-schema
