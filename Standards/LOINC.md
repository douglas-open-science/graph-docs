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
LOINC is the universal standard for identifying medical laboratory tests, clinical observations, outcomes measures, imaging studies, and clinical documents. Developed by the Regenstrief Institute (Indiana University), LOINC provides a common language for exchanging clinical results between systems — meaning a serum amyloid-beta measurement at Pitié-Salpêtrière can be unambiguously identified and compared with one from any other institution worldwide. For [[Paris Brain Institute]], LOINC is the key standard for coding biomarker data (CSF amyloid, tau, NfL), imaging reports, and clinical assessment scales.

## Key Uses for [[Paris Brain Institute|ICM]]
- **CSF and blood biomarkers** — amyloid-β 42/40, phospho-tau 181, NfL (neurofilament light chain) used in Alzheimer's and neurodegeneration research
- **Imaging reports** — MRI and PET report coding
- **Clinical scales** — MMSE (Mini-Mental State Examination), MoCA (Montreal Cognitive Assessment), UPDRS (Parkinson's rating scale)
- **Lab panels** — standard blood work in clinical cohorts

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
- **[[OMOP CDM]]** — LOINC is one of the core standard vocabularies for measurement and observation concepts; AP-HP EDS uses LOINC extensively
- **[[HL7 FHIR]]** — Observation resources use LOINC as the primary coding system
- **[[Health Data Hub]]** — LOINC codes present in SNDS lab data
- **[[AP-HP]]** — EDS AP-HP maps hospital lab results to LOINC

## Connections
- Integrated into: [[OMOP CDM]], [[HL7 FHIR]], [[AP-HP]], [[Health Data Hub]]
- Complements: [[SNOMED CT]] (procedures and findings), [[ICD-10]] (diagnoses), [[CCAM]] (French procedures)
- Used with: [[openEHR]] (archetypes reference LOINC codes)
- Relevant to: [[Paris Brain Institute]] (biomarker studies, clinical cohorts)

## Resources
- https://loinc.org
- https://loinc.org/search/ (LOINC search interface)
- https://athena.ohdsi.org (OMOP CDM LOINC vocabulary browser)
