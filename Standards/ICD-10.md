---
name: International Classification of Diseases, 10th Revision
aliases:
  - ICD-10
  - CIM-10
  - International Classification of Diseases
website: https://www.who.int/classifications/icd
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 1994
parent_org: World Health Organization (WHO)
tags:
  - icm/uses
icon: https://www.who.int/images/default-source/infographics/who-emblem.png
dg-publish: true
---

# ICD-10 / CIM-10 — International Classification of Diseases, 10th Revision

## Overview
ICD-10 is the WHO standard classification of diseases, health conditions, and causes of death, used worldwide for clinical coding, epidemiology, and health statistics. The French translation **CIM-10** is the coding system used in French national health data systems. Any cohort built from French health administrative data will use CIM-10 codes.

## Key Neurological Codes
| Code range | Domain |
|---|---|
| G00–G99 | Diseases of the nervous system |
| G20 | Parkinson's disease |
| G30 | Alzheimer's disease |
| G35 | Multiple sclerosis |
| G40 | Epilepsy |
| F00–F99 | Mental and behavioural disorders |
| G10–G13 | Hereditary and degenerative diseases of the nervous system |

## French Health System Context
- The **SNDS** uses CIM-10 for all diagnostic coding.
- The **PMSI** uses CIM-10 for French hospital activity coding.
- The transition to [[ICD-11]] is underway but CIM-10 remains the operational standard in France.

## Relationship to Other Terminologies
- **[[SNOMED CT]]** is a more granular clinical terminology. ICD-10 is used for billing and administration, while SNOMED is used for clinical detail.
- **[[MONDO]]** is a disease ontology that harmonises ICD-10 with research databases such as OMIM and ORDO.
- **[[OMOP CDM]]** maps CIM-10 and ICD-10 codes to standard OMOP concepts via the OHDSI Athena vocabulary.
- **[[HL7 FHIR]]** uses ICD-10 as a standard coding system for Condition resources.

## Connections
- Governed by: WHO
- Source vocabulary in: [[OMOP CDM]]
- Coded in: [[HL7 FHIR]] (Condition resource)
- Maps to: [[SNOMED CT]], [[MONDO]], [[ORDO]], [[ICD-11]]

## Resources
- https://www.who.int/classifications/icd
- https://www.atih.sante.fr/la-classification-cim (French ATIH CIM-10 reference)
- https://athena.ohdsi.org (OMOP CDM ICD-10 vocabulary browser)
