---
name: Observational Medical Outcomes Partnership Common Data Model
aliases:
  - OMOP CDM
  - OMOP
website: https://ohdsi.org/omop/
type: standard
scope: international
domain:
  - clinical
  - health
status: active
founded: 2009
parent_org: OHDSI
tags:
  - icm/uses
sources:
  - https://ohdsi.org
  - https://ohdsi.github.io/CommonDataModel/
  - https://www.ohdsi.org/wp-content/uploads/2024/10/OurJourney-2024.pdf
  - https://doi.org/10.1093/jamia/ocad247
verified: true
icon: https://ohdsi.org/wp-content/uploads/2023/02/OHDSI_logo_flat.png
dg-publish: true
---

# OMOP CDM — Observational Medical Outcomes Partnership Common Data Model

## Overview
The OMOP Common Data Model (CDM) is the open standard for structuring observational health data — EHR records, insurance claims, registries — into a common format that enables federated analytical studies across institutions without sharing raw patient data. Developed within the OMOP initiative (a public-private partnership involving the FDA, academic institutions, and pharmaceutical companies) and now maintained by OHDSI, the OMOP CDM is one of the world's largest distributed health data networks, with 544 data sources representing approximately 974 million unique patient records across 54 countries, as of late 2024.

## CDM Structure
The OMOP CDM organises clinical data into standardised **domain tables**:

| Domain | Table | Contents |
|---|---|---|
| **Person** | PERSON | Demographics; one row per patient |
| **Observation Period** | OBSERVATION_PERIOD | Periods of clinical data availability |
| **Visit** | VISIT_OCCURRENCE | Hospital stays, outpatient visits, ED |
| **Condition** | CONDITION_OCCURRENCE | Diagnoses (coded to [[SNOMED CT]]) |
| **Drug** | DRUG_EXPOSURE | Prescriptions, administrations (coded to [[RxNorm]]) |
| **Procedure** | PROCEDURE_OCCURRENCE | Clinical procedures (coded to [[SNOMED CT]], [[CCAM]]) |
| **Measurement** | MEASUREMENT | Lab results, vitals (coded to [[LOINC]]) |
| **Observation** | OBSERVATION | Clinical findings not fitting other domains |
| **Note** | NOTE | Unstructured clinical notes (text) |
| **Death** | DEATH | Date and cause of death |
| **Specimen** | SPECIMEN | Biological samples (linked to biobanks) |

All clinical concepts are mapped to the OMOP Standard Vocabulary, a harmonised vocabulary space where source codes ([[ICD-10]], [[CCAM]], [[MedDRA]], local codes) are mapped to standard concepts primarily drawn from [[SNOMED CT]], [[LOINC]], [[RxNorm]], and [[MedDRA]].

## OHDSI Vocabulary (Athena)
The OMOP vocabulary system is managed via **Athena** (https://athena.ohdsi.org). Athena allows users to browse and download all OMOP standard vocabularies and map local codes (ICD-10, CCAM, MedDRA, local lab codes) to OMOP standard concepts. It is freely available with regular updates. Vocabularies include [[SNOMED CT]], [[LOINC]], [[ICD-10]], [[ICD-11]], [[MedDRA]], [[RxNorm]], [[CCAM]], [[MeSH]], [[HPO]], [[MONDO]], [[ORDO]], and NDC.

## OHDSI Tools
The OHDSI community develops open-source analytical tools that run on OMOP CDM. ATLAS is a web-based cohort definition, characterisation, and analysis tool requiring no coding, which creates reproducible phenotype algorithms. ACHILLES provides automated data quality characterisation, generating statistics on CDM contents to identify data quality issues. HADES is an R package library for epidemiology, population-level estimation, and patient-level prediction on OMOP data. White Rabbit and Rabbit in a Hat are ETL design tools for profiling source data and designing source-to-CDM mappings.

## Federated Network Analysis
The OMOP CDM's key innovation is enabling federated distributed network studies: each site runs the same analytical code locally on their OMOP database, and only aggregate results are shared — no raw patient data is transferred. This enables large effective sample sizes; OHDSI network studies have included hundreds of millions of patients across dozens of databases. The EHDS secondary use framework and TEHDAS joint actions recommend OMOP CDM as the common data format for secondary use across EU Member States.

## OMOP CDM in France
Health Data Hub has completed OMOP standardisation of a 3-million-patient SNDS cohort (2015–2021), with mapping rules and transformation scripts published openly. AP-HP's EDS AP-HP is OMOP CDM-based and covers data from 38 AP-HP hospitals. Many French hospitals are migrating from i2b2 to OMOP CDM for better international interoperability.

## Connections
- Maintained by: [[OHDSI]]
- Recommended by: [[EHDS]] (OMOP CDM recommended for secondary use through TEHDAS joint actions and implementing guidance)
- Maps to: [[HL7 FHIR]] (OMOP-on-FHIR bidirectional mapping), [[CDISC]] (OMOP↔SDTM mapping; see [[OHDSI Clinical Trials Working Group]])
- Vocabularies: [[SNOMED CT]], [[LOINC]], [[ICD-10]], [[ICD-11]], [[MedDRA]], [[CCAM]], [[RxNorm]], [[MeSH]], [[HPO]], [[MONDO]], [[ORDO]]

## Resources
- https://ohdsi.org
- https://ohdsi.github.io/CommonDataModel/ (CDM specification)
- https://github.com/OHDSI/CommonDataModel (GitHub)
- https://athena.ohdsi.org (OMOP vocabulary browser and download)
- https://atlas-demo.ohdsi.org (ATLAS demo instance)
- https://www.ohdsi.org/wp-content/uploads/2024/10/OurJourney-2024.pdf (OHDSI Our Journey 2024, network size figures)
- https://doi.org/10.1093/jamia/ocad247 (Reich et al. 2024, JAMIA, OHDSI vocabularies)
