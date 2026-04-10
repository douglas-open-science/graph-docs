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
- **Population**: ~99% of French residents; longitudinal follow-up possible since 2003
- **SNIIRAM** — health insurance reimbursement data: consultations, prescriptions, medical acts, devices; covers ambulatory care
- **PMSI** — Programme de Médicalisation des Systèmes d'Information; hospital stay records (diagnosis, procedures, DRGs) from all French hospitals
- **CépiDC** — cause-of-death data from INSERM's epidemiology centre
- **MDPH/CNSA** — disability compensation and care data (partial linkage)

## Data Access
- **Authorized research access** via the [[Health Data Hub]] Datalab (secure processing environment; no data export)
- Access tiers: **Permanent access** (CNAM-approved standing committees, e.g. EPI-PHARE); **Project access** (requires CNIL authorisation + CESREES opinion for sensitive projects; INDS pathway); **Simplified access** for pre-approved uses (public health agencies, HAS)
- Data is pseudonymised (not anonymised); individual-level re-identification is prohibited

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
