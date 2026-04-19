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
dg-publish: true
---

# AP-HP - Assistance Publique Hopitaux de Paris

## Overview
AP-HP is the largest hospital system in Europe (39 hospitals, 100,000+ staff) and a founding partner of [[Paris Brain Institute]] via Pitié-Salpêtrière Hospital. It operates the EDS AP-HP clinical data warehouse ([[OMOP CDM]]) and is a major contributor to [[Health Data Hub]].

## Key Infrastructure
- [[EDS AP-HP]] — Entrepôt de Données de Santé; 19M patients across 38 hospitals; [[OMOP CDM]] + [[HL7 FHIR]]; Cohort360; CNIL-authorised since 2017
- CDW-AP-HP — [[i2b2]]-based clinical data warehouse
- Biological resource centres (biobanks)
- REDCap network for clinical trial data collection
- CIC Neurosciences (at [[Paris Brain Institute]]) — see [[CIC Neurosciences]]

## Standards Used
- [[OMOP CDM]], [[HL7 FHIR]], [[DICOM]], [[SNOMED CT]], [[i2b2]], [[CDISC]]
- Diagnostic coding: [[ICD-10]] / CIM-10 (PMSI billing, SNDS)
- Procedure coding: [[CCAM]] (PMSI billing)
- Lab results: [[LOINC]]
- Adverse events: [[MedDRA]] (clinical trials)

## Connections
- French: [[Health Data Hub]], [[Paris Brain Institute]], [[CATI]], [[Inserm Open Science]], [[data.gouv.fr]]
- European: [[ECRIN]], [[BBMRI-ERIC]]

## Resources
- https://www.aphp.fr
- https://eds.aphp.fr
