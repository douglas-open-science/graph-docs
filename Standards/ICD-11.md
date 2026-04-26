---
name: International Classification of Diseases, 11th Revision
aliases:
  - ICD-11
website: https://icd.who.int/en
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 2022
parent_org: World Health Organization (WHO)
sources:
  - https://icd.who.int/en
  - https://www.atih.sante.fr/nomenclatures-de-recueil-de-linformation/cim-11
verified: true
dg-publish: true
---

# ICD-11 — International Classification of Diseases, 11th Revision

## Overview
ICD-11 is the WHO's updated disease classification, officially endorsed in 2019 and in effect from 1 January 2022. It replaces [[ICD-10]] with a fully digital, ontology-aligned structure featuring a foundation layer (all concepts) and linearisations (context-specific views including morbidity and mortality). France is in transition toward ICD-11 adoption.

## Key Improvements over ICD-10 for Neuroscience
Chapter 8 (Diseases of the nervous system) is substantially expanded and restructured with better specificity for Parkinson's disease and parkinsonisms, Alzheimer's disease stages, rare neurodegenerative diseases, epilepsy aligned with ILAE classification, and neuromuscular diseases. Chapter 6 (Mental, behavioural, or neurodevelopmental disorders) has a revised taxonomy aligned with DSM-5 and current neuroscience evidence. Structurally, ICD-11 is digital-first with each concept carrying a stable URI linked to SNOMED CT, supports postcoordination to combine codes for complex conditions, and provides an official cross-map between ICD-11 and SNOMED CT.

## French Adoption Timeline
France has committed to ICD-11 adoption, coordinated by ATIH (Agence Technique de l'Information sur l'Hospitalisation). Following an impact study in 2023, ATIH launched pilot experiments in 2025 with voluntary hospital sites doing dual CIM-10/CIM-11 coding in PMSI. ATIH's roadmap targets full morbidity deployment by 2031. The ANS (through its role as French WHO Collaborating Centre) coordinates the CIM-11 French translation and standards work alongside ATIH, the Health Data Hub, and Inserm CépiDC.

## Connections
- Successor to: [[ICD-10]] (replaces CIM-10 in French health systems)
- Official mapping: [[SNOMED CT]] ↔ ICD-11 (WHO-maintained cross-map)
- Harmonised by: [[MONDO]] (integrates ICD-11 into unified disease ontology)
- Used in: [[OMOP CDM]] (ICD-11 vocabulary being integrated in Athena)

## Resources
- https://icd.who.int/en (WHO ICD-11 browser)
- https://icd.who.int/browse/2024-01/mms/en (Mortality and Morbidity Statistics)
- https://www.atih.sante.fr (French ATIH — CIM adoption coordination)
