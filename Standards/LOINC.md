---
name: Logical Observation Identifiers Names and Codes
aliases:
  - LOINC
website: https://loinc.org
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 1994
parent_org: Regenstrief Institute
tags:
  - icm/uses
icon: https://loinc.org/favicon.ico
dg-publish: true
---

# LOINC — Logical Observation Identifiers Names and Codes

## Overview
LOINC is the universal standard for identifying medical laboratory tests, clinical observations, outcomes measures, imaging studies, and clinical documents. Developed by the Regenstrief Institute (Indiana University), LOINC provides a common language for exchanging clinical results between systems — meaning a serum amyloid-beta measurement can be unambiguously identified and compared with one from any other institution worldwide.

## Key Neuroscience Uses
- **CSF and blood biomarkers** — LOINC codes cover amyloid-β 42/40, phospho-tau 181, and NfL (neurofilament light chain) used in Alzheimer's and neurodegeneration research.
- **Imaging reports** — MRI and PET reports are coded with LOINC.
- **Clinical scales** — standardised instruments including the MMSE (Mini-Mental State Examination), MoCA (Montreal Cognitive Assessment), and UPDRS (Parkinson's rating scale) have LOINC codes.
- **Lab panels** — standard blood work in clinical cohorts is LOINC-coded.

## Selected Neuroscience LOINC Codes
| LOINC Code | Description |
|---|---|
| 71585-7 | Amyloid beta 42/40 ratio [Moles/volume] in CSF |
| 33203-0 | Tau protein [Mass/volume] in CSF |
| 72153-3 | Phospho-tau 181 [Mass/volume] in CSF |
| 99771-2 | Neurofilament light chain [Mass/volume] in Serum |
| 11523-5 | EEG study |
| 36643-5 | Brain MRI |
| 72106-1 | MMSE total score |

## Integration in the Data Ecosystem
- **[[OMOP CDM]]** uses LOINC as one of its core standard vocabularies for measurement and observation concepts. AP-HP EDS uses LOINC extensively.
- **[[HL7 FHIR]]** uses LOINC as the primary coding system for Observation resources.
- **[[Health Data Hub]]** carries LOINC codes in SNDS lab data.
- **[[AP-HP]]** maps hospital lab results to LOINC in the EDS AP-HP.

## Connections
- Integrated into: [[OMOP CDM]], [[HL7 FHIR]], [[AP-HP]], [[Health Data Hub]]
- Complements: [[SNOMED CT]] (procedures and findings), [[ICD-10]] (diagnoses), [[CCAM]] (French procedures)
- Used with: [[openEHR]] (archetypes reference LOINC codes)

## Resources
- https://loinc.org
- https://loinc.org/search/ (LOINC search interface)
- https://athena.ohdsi.org (OMOP CDM LOINC vocabulary browser)
