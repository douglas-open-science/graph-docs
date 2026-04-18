---
name: SNDS
aliases:
  - Système National des Données de Santé
  - National Health Data System
  - SNIIRAM
website: https://www.health-data-hub.fr/page/acces-aux-donnees-du-snds
type: repository
scope: french
domain:
  - clinical
  - health
status: active
founded: 2017
parent_org: Health Data Hub / CNAM
tags:
  - icm/uses
dg-publish: true
---

# SNDS

## Overview
The Système National des Données de Santé (SNDS) is the French national health data system, covering virtually the entire French population (67+ million people). It consolidates claims data from health insurance (SNIIRAM), hospital discharge summaries (PMSI), causes of death (CépiDC), and disability data. It is the primary resource for large-scale epidemiological, pharmacological, and clinical research in France, and is governed and made accessible via the [[Health Data Hub]].

## Scope and Coverage
- The **population** covers approximately 99% of French residents with longitudinal follow-up possible since 2003.
- **SNIIRAM** covers health insurance reimbursement data including consultations, prescriptions, medical acts, and devices for ambulatory care.
- **PMSI** (Programme de Médicalisation des Systèmes d'Information) provides hospital stay records covering diagnosis, procedures, and DRGs from all French hospitals.
- **CépiDC** provides cause-of-death data from INSERM's epidemiology centre.
- **MDPH/CNSA** provides disability compensation and care data with partial linkage.

## Data Access
- **Authorised research access** is provided via the [[Health Data Hub]] Datalab, a secure processing environment with no data export.
- **Permanent access** is available to CNAM-approved standing committees such as EPI-PHARE.
- **Project access** requires CNIL authorisation and a CESREES opinion for sensitive projects via the INDS pathway.
- **Simplified access** applies to pre-approved uses by public health agencies and HAS.
- Data is pseudonymised but not anonymised. Individual-level re-identification is prohibited.

## Coding and Terminologies
- Diagnostic coding: [[ICD-10]] / CIM-10 (PMSI and causes of death)
- Procedure coding: [[CCAM]] (PMSI) and NGAP (ambulatory acts)
- Drug coding: ATC (Anatomical Therapeutic Chemical) via CIS/CIP codes
- Laboratory: [[LOINC]] (in progress via ANS interoperability mandates)
- Rare diseases: [[ORDO]] codes used in rare disease PMSI module (PMSI-CMD)
- Standardisation pivot: [[OMOP CDM]] (via [[Health Data Hub]] Datalab transformation)

## Standards and Interoperability
- [[OMOP CDM]] — HDH transforms SNDS extracts to OMOP for federated research
- [[HL7 FHIR]] — ANS-mandated interoperability profiles for future EHDS alignment
- [[DCAT]] / [[Dublin Core]] — dataset catalogue metadata for discoverability
- [[EHDS]] — SNDS is designated as the primary dataset for France's EHDS obligations; HDH is France's candidate HDAB (Health Data Access Body)

## Connections
- Hosted and governed by: [[Health Data Hub]]
- Hospital data source: [[AP-HP]] (PMSI contribution from Assistance Publique)
- Standards: [[ICD-10]], [[CCAM]], [[OMOP CDM]], [[HL7 FHIR]], [[LOINC]], [[ORDO]]
- European context: [[EHDS]], [[BBMRI-ERIC]], [[EOSC]]
- French governance: [[ANS]], [[Ouvrir la Science]], [[Code de la Sante Publique]]
- Relevant to [[Paris Brain Institute]]: population-scale neurology and psychiatry cohorts, linkage with CENIR neuroimaging, AP-HP clinical data, pharmacoepidemiology
## Resources
- https://www.health-data-hub.fr/page/acces-aux-donnees-du-snds
- https://documentation-snds.health-data-hub.fr (community documentation portal)
- CNAM SNDS documentation: https://www.assurance-maladie.ameli.fr/etudes-et-statistiques/open-data
