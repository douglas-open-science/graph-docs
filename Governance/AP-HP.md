---
name: Assistance Publique Hopitaux de Paris
aliases:
  - AP-HP
website: https://www.aphp.fr
type: infrastructure
scope: french
domain:
  - clinical
  - health
status: active
founded: 1849
parent_org: French Ministry of Health
tags:
  - icm/participates
sources:
  - https://www.aphp.fr
  - https://eds.aphp.fr
  - https://www.legifrance.gouv.fr/cnil/id/CNILTEXT000034131750
verified: true
dg-publish: true
---

# AP-HP — Assistance Publique Hôpitaux de Paris

## Overview
AP-HP (Assistance Publique – Hôpitaux de Paris) is the largest hospital system in Europe, comprising 38 hospitals and approximately 100,000 staff. It serves as the university hospital centre for Paris and Île-de-France. AP-HP operates the EDS AP-HP clinical data warehouse.

## Infrastructure
The EDS AP-HP (Entrepôt de Données de Santé) is the AP-HP health data warehouse, structured on [[OMOP CDM]] with [[HL7 FHIR]] interfaces and the Cohort360 query platform.

## Standards Used
AP-HP uses [[OMOP CDM]] and [[HL7 FHIR]] as its core data infrastructure standards, with [[DICOM]] for imaging and [[i2b2]] for an earlier CDW layer. Source coding systems include [[ICD-10]] (CIM-10) for diagnoses in PMSI billing, [[CCAM]] for procedures, [[LOINC]] for lab results, and [[MedDRA]] for adverse events in clinical trials. [[SNOMED CT]] is used as the standard target vocabulary within the OMOP CDM layer. [[CDISC]] standards are used for clinical trial data capture and submission in AP-HP-sponsored trials.

## Connections
- Data warehouse: [[EDS AP-HP]]
- Data model: [[OMOP CDM]], [[HL7 FHIR]]
- Source terminologies: [[ICD-10]], [[CCAM]], [[LOINC]], [[MedDRA]], [[SNOMED CT]], [[CDISC]]

## Resources
- https://www.aphp.fr
- https://eds.aphp.fr
