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
SNOMED CT is the world's most comprehensive and widely used clinical healthcare terminology, maintained by SNOMED International (an international non-profit organisation). It contains over 370,000 active concepts covering diseases, clinical findings, procedures, body structures, substances, organisms, and observable entities — all described with formal, machine-readable definitions and organised in a polyhierarchical structure.

SNOMED CT is the core clinical terminology for [[OMOP CDM]], [[HL7 FHIR]], and [[openEHR]], making it the foundational vocabulary layer for health data interoperability globally. France joined SNOMED International in 2023, enabling French health organisations including [[AP-HP]] to use SNOMED CT under the international licence — directly relevant to the [[Health Data Hub]] and [[EHDS]] ecosystem.

## History
SNOMED CT's origins lie in the Systematized Nomenclature of Pathology (SNOP), created by the College of American Pathologists in 1965. SNOP was progressively expanded into SNOMED (1975), SNOMED II (1979), and SNOMED International / SNOMED 3.0 (1993). The current SNOMED CT was created from the merger of SNOMED RT (the description-logic-based reference terminology developed by the College of American Pathologists) and Clinical Terms Version 3 (CTV3, formerly the Read Codes, developed by the UK NHS), with the merger process beginning in 1999 and the first release published in January 2002. In 2007, the International Health Terminology Standards Development Organisation (IHTSDO) was established as the international governing body, acquiring the IP from CAP; IHTSDO now operates as SNOMED International. Adoption as a mandatory terminology followed across the UK, US, Australia, Canada, and Nordic countries from 2010 onwards. France joined SNOMED International in October 2023, with ANS designated as the National Release Centre.

## Concept Model
SNOMED CT uses a **description logic** model in which every concept is formally defined by its relationships to other concepts. **Concepts** are uniquely identified by a SCTID (e.g. `73211009` = Diabetes mellitus). **Descriptions** provide human-readable names for concepts including the Fully Specified Name, Preferred Term, and Synonyms. **Relationships** are typed semantic links between concepts (IS-A for hierarchy, attribute relationships for clinical meaning).

Key concept hierarchies relevant to neuroscience:
- **Clinical finding** (404684003) covers diseases, symptoms, and signs including all neurological disorders.
- **Procedure** (71388002) covers clinical procedures including neuroimaging, EEG, and surgery.
- **Body structure** (123037004) covers anatomy including brain regions and cranial nerves.
- **Substance** (105590001) covers drugs, neurotransmitters, and biomarkers.
- **Observable entity** (363787002) covers lab tests, measurements, and cognitive assessments.

## SNOMED CT in France
[[ANS]] (Agence du Numérique en Santé) manages the French National Release Centre (NRC), announced in October 2023 when France officially joined SNOMED International. The initial French deployment targets anatomy data (for imaging requests) and microbiology (biology reports) as the first two use cases within the CI-SIS interoperability framework. A French-language translation, developed collaboratively with Belgium, Canada, Switzerland, and Luxembourg, is being progressively published. [[OMOP CDM]] deployments at [[Health Data Hub]] use SNOMED CT as the primary condition and procedure vocabulary via Athena.

## Role in the Data Ecosystem

| System | SNOMED CT role |
|---|---|
| [[OMOP CDM]] | Primary vocabulary for conditions, procedures, observations (domain: Condition, Procedure) |
| [[HL7 FHIR]] | Coded values in Condition, Procedure, Observation, AllergyIntolerance resources |
| [[openEHR]] | Archetype term bindings; preferred terminology for clinical concepts |
| [[Health Data Hub]] | Core terminology for EDS semantic standardisation |
| [[EHDS]] | Referenced clinical terminology for EHR content; used by Member States in OMOP CDM deployments |

## Connections
- Integrated into: [[OMOP CDM]], [[HL7 FHIR]], [[openEHR]], [[Health Data Hub]]
- Used by: [[AP-HP]] (EDS), [[ECRIN]] (clinical trials), [[EHDS]] member states
- Mandated by: [[EHDS]] (referenced clinical terminology for EHR content and OMOP CDM deployments)
- Maps to: [[ICD-10]] / [[ICD-11]] (official WHO cross-maps maintained by SNOMED International)
- Maps to: [[LOINC]] (complementary — SNOMED for findings/procedures, LOINC for lab tests)
- Harmonised by: [[MONDO]] (SNOMED disease concepts integrated into unified ontology)
- Related: [[HPO]] (phenotype layer — more granular for rare disease genomics)
- French coordination: ANS (Agence du Numérique en Santé) — NRC France

## Resources
- https://www.snomed.org
- https://browser.ihtsdotools.org (SNOMED CT browser)
- https://www.snomed.org/snomed-ct/get-snomed (licensing and national releases)
- https://esante.gouv.fr/terminologies (ANS — French NRC)
