---
name: openEHR
aliases:
  - openEHR Foundation
  - openEHR specification
website: https://openehr.org
type: standard
scope: international
domain:
  - clinical
  - health
status: active
founded: 1999
parent_org: openEHR Foundation
sources:
  - https://openehr.org
  - https://ckm.openehr.org
verified: true
dg-publish: true
---

# openEHR

## Overview
openEHR is an open specification for electronic health records that separates clinical knowledge (expressed as **archetypes** and **templates**) from the underlying technical infrastructure, enabling vendor-neutral, semantically rich EHR systems. Its key innovation is that clinical concepts — a neurological examination, a medication prescription, a seizure event — are defined once as archetypes in a shared repository (CKM, Clinical Knowledge Manager) and then reused across any openEHR-compliant system. This makes it highly suitable for clinical neuroscience research where structured, reusable phenotype data is essential. openEHR integrates bidirectionally with [[HL7 FHIR]] and is used in national EHR rollouts in several European countries.

## Key Concepts
An **archetype** is a reusable clinical concept definition (e.g. Blood Pressure, Neurological Examination Finding) in a formal, queryable format. A **template** combines archetypes for a specific use case (e.g. ICU admission form, epilepsy clinic note). **AQL** (Archetype Query Language) is a SQL-like query language for openEHR data. The **CKM** (Clinical Knowledge Manager) is the international archetype library at https://ckm.openehr.org.

## Connections
- Maps to: [[HL7 FHIR]] (bidirectional mapping supported)
- Maps to: [[SNOMED CT]] (archetypes use SNOMED CT terms)
- Maps to: [[OMOP CDM]] (ETL pipeline from openEHR to OMOP)
- Relevant context: [[AP-HP]] informatics ecosystem, [[Health Data Hub]]
- Related standards: [[CDISC]] (clinical trials), [[OMOP CDM]] (observational)

## Resources
- https://openehr.org
- https://ckm.openehr.org (Clinical Knowledge Manager — archetype library)
