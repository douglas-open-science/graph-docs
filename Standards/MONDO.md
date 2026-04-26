---
name: Monarch Disease Ontology
aliases:
  - MONDO
  - Monarch Disease Ontology
website: https://monarchinitiative.org/disease
type: terminology
scope: international
domain:
  - clinical
  - genomics
status: active
founded: 2018
parent_org: Monarch Initiative (EMBL-EBI, Jackson Laboratory, Oregon Health and Science University)
tags:
  - icm/uses
icon: https://monarchinitiative.org/favicon.ico
sources:
  - https://monarchinitiative.org/disease
  - https://mondo.monarchinitiative.org
verified: true
dg-publish: true
---

# MONDO — Monarch Disease Ontology

## Overview
MONDO is an integrated cross-species disease ontology that harmonises major disease classification systems, including [[ICD-10]], ICD-11, OMIM (Mendelian inheritance), [[ORDO]] (Orphanet rare diseases), DOID (Disease Ontology), and others, into a single coherent hierarchy. Developed by the Monarch Initiative, MONDO provides a unified identifier (e.g. MONDO:0004975 for Alzheimer's disease) that maps to the corresponding codes in every major system, making it the preferred ontology for cross-database disease queries.

## Key Neurological Mappings
| Disease | MONDO ID | Maps to |
|---|---|---|
| Alzheimer's disease | MONDO:0004975 | ICD-10 G30, OMIM 104300, ORDO:26929 |
| Parkinson's disease | MONDO:0005180 | ICD-10 G20, OMIM 168600, ORDO:411 |
| Multiple sclerosis | MONDO:0005301 | ICD-10 G35, OMIM 126200, ORDO:802 |
| Amyotrophic lateral sclerosis | MONDO:0004976 | ICD-10 G12.2, OMIM 105400, ORDO:803 |
| Huntington's disease | MONDO:0007739 | ICD-10 G10, OMIM 143100, ORDO:399 |

## Harmonisation Role
MONDO is part of the OBO Foundry ecosystem and is maintained in close alignment with [[HPO]] for phenotype descriptions linked to MONDO disease concepts, [[ORDO]] whose rare disease codes are integrated as a MONDO sub-hierarchy, OMIM for Mendelian disease entries mapped to MONDO, and [[OMOP CDM]] where MONDO disease concepts are available in the Athena vocabulary.

## Connections
- Integrates: [[ICD-10]], [[ICD-11]], [[ORDO]], [[HPO]], OMIM, DOID
- Used in: [[OMOP CDM]] (disease concepts), [[EBRAINS]], [[BBMRI-ERIC]]
- Complements: [[HPO]] (phenotypes), [[ORDO]] (rare disease specifics)
- Part of: [[OBO Foundry]]

## Resources
- https://monarchinitiative.org/disease
- https://mondo.monarchinitiative.org (MONDO browser)
- https://obofoundry.org/ontology/mondo.html
- https://github.com/monarch-initiative/mondo (GitHub)
