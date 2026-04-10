---
name: SNOMED International Clinical Terms
aliases:
  - SNOMED CT
  - SNOMED
website: https://www.snomed.org
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 1999
parent_org: SNOMED International
tags:
  - icm/uses
icon: https://www.snomed.org/favicon.ico
dg-publish: true
---

# SNOMED CT — Systematized Nomenclature of Medicine Clinical Terms

## Overview
SNOMED CT is the world's most comprehensive and widely used clinical healthcare terminology, maintained by SNOMED International (an international non-profit organisation). It contains over 350,000 active concepts covering diseases, clinical findings, procedures, body structures, substances, organisms, and observable entities — all described with formal, machine-readable definitions and organised in a polyhierarchical structure.

SNOMED CT is the core clinical terminology for [[OMOP CDM]], [[HL7 FHIR]], and [[openEHR]], making it the foundational vocabulary layer for health data interoperability globally. France joined SNOMED International in 2023, enabling French health organisations including [[AP-HP]] to use SNOMED CT under the international licence — directly relevant to the [[Health Data Hub]] and [[EHDS]] ecosystem.

## History
- **1965** — SNOMED precursor (SNOP) created by the College of American Pathologists
- **1999** — SNOMED CT created by merger of SNOMED RT (College of American Pathologists) and Clinical Terms Version 3 (NHS UK)
- **2007** — SNOMED International (then IHTSDO) established as international governing body
- **2010+** — Adopted as mandatory terminology in UK, US, Australia, Canada, Nordic countries
- **2023** — France joins SNOMED International; ANS coordinates French National Release Centre

## Concept Model
SNOMED CT uses a **description logic** model in which every concept is formally defined by its relationships to other concepts:

- **Concepts** — uniquely identified by a SCTID (e.g. `73211009` = Diabetes mellitus)
- **Descriptions** — human-readable names for concepts (Fully Specified Name, Preferred Term, Synonyms)
- **Relationships** — typed semantic links between concepts (IS-A for hierarchy, attribute relationships for clinical meaning)

Key concept hierarchies relevant to neuroscience:
- **Clinical finding** (404684003) — diseases, symptoms, signs; includes all neurological disorders
- **Procedure** (71388002) — clinical procedures including neuroimaging, EEG, surgery
- **Body structure** (123037004) — anatomy including brain regions, cranial nerves
- **Substance** (105590001) — drugs, neurotransmitters, biomarkers
- **Observable entity** (363787002) — lab tests, measurements, cognitive assessments

## SNOMED CT in France
- **ANS (Agence du Numérique en Santé)** manages the French National Release Centre (NRC)
- French National Release provides French-language translations and France-specific extensions
- Mandated for use in French EHR systems under the ANS interoperability framework
- [[AP-HP]] EDS (Entrepôt de Données de Santé) maps clinical data to SNOMED CT
- [[OMOP CDM]] deployments at [[Health Data Hub]] use SNOMED CT as the primary condition and procedure vocabulary (via Athena)

## Role in the Data Ecosystem

| System | SNOMED CT role |
|---|---|
| [[OMOP CDM]] | Primary vocabulary for conditions, procedures, observations (domain: Condition, Procedure) |
| [[HL7 FHIR]] | Coded values in Condition, Procedure, Observation, AllergyIntolerance resources |
| [[openEHR]] | Archetype term bindings; preferred terminology for clinical concepts |
| [[Health Data Hub]] | Core terminology for EDS semantic standardisation |
| [[EHDS]] | Mandated as primary clinical terminology for European health data spaces |

## Connections
- Integrated into: [[OMOP CDM]], [[HL7 FHIR]], [[openEHR]], [[Health Data Hub]]
- Used by: [[AP-HP]] (EDS), [[ECRIN]] (clinical trials), [[EHDS]] member states
- Mandated by: [[EHDS]] (core clinical terminology for EHR content)
- Maps to: [[ICD-10]] / [[ICD-11]] (official WHO cross-maps maintained by SNOMED International)
- Maps to: [[LOINC]] (complementary — SNOMED for findings/procedures, LOINC for lab tests)
- Harmonised by: [[MONDO]] (SNOMED disease concepts integrated into unified ontology)
- Related: [[HPO]] (phenotype layer — more granular for rare disease genomics)
- French coordination: ANS (Agence du Numérique en Santé) — NRC France
- Relevant to: [[Paris Brain Institute]] (OMOP CDM clinical data standardisation, AP-HP EDS linkage, EHDS compliance)

## Resources
- https://www.snomed.org
- https://browser.ihtsdotools.org (SNOMED CT browser)
- https://www.snomed.org/snomed-ct/get-snomed (licensing and national releases)
- https://esante.gouv.fr/terminologies (ANS — French NRC)
