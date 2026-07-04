---
name: Observational Medical Outcomes Partnership Common Data Model
aliases:
  - OMOP CDM
  - OMOP
website: https://ohdsi.org/omop/
status: active
founded: 2009
parent_org: OHDSI
tags:
  - icm/uses
  - type/datamodel
  - domain/clinical
  - domain/health
verified: true
last_reviewed: 2026-06-27
---

# OMOP CDM — Observational Medical Outcomes Partnership Common Data Model

## Overview
The OMOP Common Data Model (CDM) is the open standard for structuring observational health data, including hospital record systems (EHR), insurance claims, and registries, into a common format that enables federated analytical studies across institutions without sharing raw patient data. It was developed within the OMOP initiative, a public-private partnership involving the FDA, academic institutions, and pharmaceutical companies, and is now maintained by [[OHDSI]]. It supports federated distributed network studies in which each site runs the same analytical code locally and shares only aggregate results. The [[TEHDAS]] joint action recommended OMOP CDM as the common data model for secondary use under the [[EHDS]], though the Regulation text does not name it explicitly.

## Interoperability
OMOP CDM and [[HL7 FHIR]] interoperability is being developed through a joint initiative between OHDSI and the HL7 Vulcan Accelerator, with a FHIR-to-OMOP transformation specification under active development as of 2025. Converting data into the model is a build step that reads from source systems, reshapes the records, and writes them into the CDM tables. OMOP-to-FHIR tooling exists but a fully standardised bidirectional mapping is not yet complete. OMOP CDM also maps to [[CDISC]] SDTM for clinical trial data integration, with conversion guidance maintained by the [[OHDSI Clinical Trials Working Group]].

## CDM Structure
The OMOP CDM organises clinical data into domain tables. Each domain table that carries a codeable clinical fact maps to one designated external vocabulary: conditions and procedures to [[SNOMED CT]], drugs to [[RxNorm]], procedures also to [[CCAM]], and measurements to [[LOINC]]. Drug class analyses additionally draw on [[ATC]] (Anatomical Therapeutic Chemical Classification), crosswalked to RxNorm Ingredient concepts within the OMOP vocabulary. Tables such as Person, Visit, or Death hold demographic or administrative data and are not coded against an external standard. Source codes from [[ICD-10]], [[MedDRA]], and local systems are mapped to OMOP standard concepts via [Athena](https://athena.ohdsi.org), which also covers [[ICD-11]], [[MeSH]], [[HPO]], [[MONDO]], [[ORDO]], and NDC. [[MedDRA]] concepts largely lack a full "maps to" equivalence to OMOP standard concepts, so adverse events coded in MedDRA typically require manual mapping. The ratified Oncology CDM Extension, targeted for CDM v6.1 and not yet part of the core released model, represents cancer diagnoses using [[ICD-O-3]] histology and topography codes, mapped to precoordinated [[SNOMED CT]] concepts.

| Domain | Table | Contents |
|---|---|---|
| **Person** | PERSON | Demographics, one row per patient |
| **Observation Period** | OBSERVATION_PERIOD | Periods of clinical data availability |
| **Visit** | VISIT_OCCURRENCE | Hospital stays, outpatient visits, ED |
| **Condition** | CONDITION_OCCURRENCE | Diagnoses (coded to [[SNOMED CT]]) |
| **Drug** | DRUG_EXPOSURE | Prescriptions and administrations (coded to [[RxNorm]]) |
| **Procedure** | PROCEDURE_OCCURRENCE | Clinical procedures (coded to [[SNOMED CT]], [[CCAM]]) |
| **Measurement** | MEASUREMENT | Lab results and vitals (coded to [[LOINC]]) |
| **Observation** | OBSERVATION | Clinical findings not fitting other domains |
| **Note** | NOTE | Unstructured clinical notes |
| **Death** | DEATH | Date and cause of death |
| **Specimen** | SPECIMEN | Biological samples |

```mermaid
graph TD
  omop([OMOP CDM<br/>common data model])

  omop -->|codes with| snomed([SNOMED CT<br/>conditions, procedures])
  omop -->|codes with| rxnorm([RxNorm<br/>drugs])
  omop -->|codes with| loinc([LOINC<br/>measurements])
  omop -->|codes with| ccam([CCAM<br/>procedures])
  omop -.->|oncology extension, codes with| icdo([ICD-O-3<br/>cancer diagnosis])
```
^omop-cdm-vocab-mapping

*Each codeable OMOP CDM domain table maps to one designated external vocabulary, with the dotted line marking the not-yet-core Oncology Extension.*

## Connections
- governedBy: [[OHDSI]]
- relatedTo: [[EHDS]] (de facto secondary-use data model for HealthData@EU, not explicitly named in the Regulation text)
- recommendedBy: [[TEHDAS]]
- implements: [[SNOMED CT]]
- implements: [[LOINC]]
- implements: [[ICD-10]]
- implements: [[RxNorm]]
- relatedTo: [[ATC]] (drug-class classification, crosswalked to RxNorm Ingredient concepts within the OMOP vocabulary)
- relatedTo: [[ICD-O-3]] (mapped via the ratified Oncology CDM Extension, targeted for CDM v6.1 and not yet part of the core released model)
- relatedTo: [[MedDRA]] (source terminology for adverse events, incomplete mapping to OMOP standard concepts)

## Resources
- https://hl7vulcan.org/projects/fhir-to-omop/ (HL7 Vulcan FHIR-to-OMOP project)
- https://ohdsi.org
- https://ohdsi.github.io/CommonDataModel/ (CDM specification)
- https://ohdsi.github.io/CommonDataModel/oncology.html (Oncology CDM Extension specification)
- https://github.com/OHDSI/CommonDataModel (GitHub)
- https://athena.ohdsi.org (OMOP vocabulary browser and download)
- https://doi.org/10.1093/jamia/ocad247 (Reich et al. 2024, JAMIA, OHDSI vocabularies)
- https://doi.org/10.1200/CCI.20.00079 (Belenkaya et al. 2021, JCO Clinical Cancer Informatics, ICD-O-3 to SNOMED CT mapping for the Oncology Extension)
- https://doi.org/10.1186/s12874-021-01434-3 (Biedermann et al. 2021, BMC Medical Research Methodology, on the incomplete MedDRA to OMOP standard-concept mapping encountered when standardising three pulmonary hypertension registries)
- https://www.ohdsi.org/wp-content/uploads/2019/09/ATC_poster_V2-copy.pdf (OHDSI, ATC to RxNorm crosswalk within the OMOP vocabulary)
