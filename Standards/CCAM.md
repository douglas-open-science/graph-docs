---
name: Classification Commune des Actes Médicaux
aliases:
  - CCAM
website: https://www.atih.sante.fr/les-nomenclatures-de-facturation/ccam
type: terminology
scope: french
domain:
  - clinical
  - health
status: active
founded: 2005
parent_org: ATIH / Assurance Maladie (French Ministry of Health)
tags:
  - icm/uses
verified: true
dg-publish: true
---

# CCAM — Classification Commune des Actes Médicaux

## Overview
CCAM is the French national classification of medical procedures, used for billing all medical and surgical acts in French hospitals and outpatient settings. It replaced the older NGAP classification and is maintained by the ATIH (Agence Technique de l'Information sur l'Hospitalisation) together with the Assurance Maladie.

## Key Neurological Procedure Codes
| CCAM Code | Procedure |
|---|---|
| ADQP001 | Brain MRI (IRM cérébrale) |
| ACQP001 | Brain CT scan (Scanner cérébral) |
| ADQJ001 | EEG recording |
| ADLB001 | Lumbar puncture (ponction lombaire) |
| ADFA001 | Intracranial electroencephalography (stereo-EEG) |
| ADNB001 | Deep brain stimulation implantation |
| ADQP003 | Functional brain MRI |
| EALB001 | Nerve conduction study |

## French Health Data Context
- **PMSI** uses CCAM codes alongside ICD-10 diagnoses for French hospital billing.
- **SNDS** outpatient billing data (DCIR) contains CCAM procedure codes.
- **OMOP CDM** deployments in France map CCAM to OMOP procedure concepts via the Athena vocabulary.

## Relationship to Other Standards
- **[[SNOMED CT]]** — SNOMED provides more granular semantic procedure descriptions; CCAM is French billing classification
- **[[ICD-10]]** — used alongside CCAM; diagnoses (ICD-10) + procedures (CCAM) together describe a hospital stay
- **[[OMOP CDM]]** — CCAM maps to OMOP procedure concepts (via Athena vocabulary)
- **[[LOINC]]** — LOINC codes lab tests; CCAM codes the clinical procedure

## Connections
- Maintained by: ATIH / Assurance Maladie
- Source vocabulary in: [[OMOP CDM]] (CCAM procedure concepts via Athena)
- Coded in: [[HL7 FHIR]] (Procedure resource in French deployments)
- Maps to: [[SNOMED CT]] (cross-map for procedure semantics)

## Resources
- https://www.atih.sante.fr/les-nomenclatures-de-facturation/ccam
- https://www.ameli.fr/accueil-de-la-ccam/index.php (Ameli CCAM browser)
- https://athena.ohdsi.org (OMOP CCAM vocabulary)
