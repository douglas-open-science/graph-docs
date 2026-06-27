---
name: openEHR
aliases:
  - openEHR Foundation
  - openEHR specification
website: https://openehr.org
status: active
founded: 1999
parent_org: openEHR Foundation
verified: true
last_reviewed: 2026-06-27
tags:
  - type/datamodel
  - domain/clinical
  - domain/health

---

# openEHR

## Overview
openEHR is an open specification for electronic health records that separates clinical knowledge (expressed as archetypes and templates) from the underlying technical infrastructure, enabling vendor-neutral, semantically rich EHR systems. Its key innovation is that clinical concepts are defined once as archetypes in a shared repository (CKM, Clinical Knowledge Manager) and then reused across any openEHR-compliant system. openEHR integrates bidirectionally with [[HL7 FHIR]] and is used in national EHR rollouts in several European countries.

## Key Concepts
An archetype is a reusable clinical concept definition (e.g. Blood Pressure, Neurological Examination Finding) in a formal, queryable format. A template combines archetypes for a specific use case (e.g. ICU admission form, epilepsy clinic note). AQL (Archetype Query Language) is a SQL-like query language for openEHR data. The CKM (Clinical Knowledge Manager) is the international archetype library at https://ckm.openehr.org.

## Connections
- relatedTo: [[HL7 FHIR]] (bidirectional mapping for clinical data interoperability)
- relatedTo: [[SNOMED CT]] (SNOMED CT terms bound to openEHR archetypes as coded concept references)
- relatedTo: [[OMOP CDM]] (data-conversion pathway for transforming openEHR data to OMOP format for analytics)

## Resources
- https://openehr.org
- https://ckm.openehr.org (Clinical Knowledge Manager — archetype library)
