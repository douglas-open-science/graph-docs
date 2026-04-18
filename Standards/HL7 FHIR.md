---
name: Fast Healthcare Interoperability Resources
aliases:
  - HL7 FHIR
  - FHIR
  - FHIR R4
  - FHIR R5
website: https://hl7.org/fhir/
type: standard
scope: international
domain:
  - clinical
  - health
status: active
founded: 2011
parent_org: HL7 International
tags:
  - icm/uses
icon: https://hl7.org/favicon.ico
dg-publish: true
---

# HL7 FHIR — Fast Healthcare Interoperability Resources

## Overview
HL7 FHIR (Fast Healthcare Interoperability Resources) is the modern standard for electronic health data exchange, developed by HL7 International and first published in 2011. FHIR uses RESTful APIs, JSON/XML/Turtle serialisation, and a modular **resource** model to enable systems to exchange health data in a standardised, machine-readable way. It is now the dominant health interoperability standard globally and is mandated by the [[EHDS]] for European health data spaces, by the US ONC 21st Century Cures Act, and by national health IT agencies in France (ANS), the UK (NHS England), and Australia (ADHA).

## Resource Model
FHIR organises all health information into **Resources** — discrete units of clinical information, each with a defined structure, mandatory and optional fields, and a REST API endpoint. There are 150+ resources covering all clinical domains. Key resources relevant to neuroscience research:
- **Patient** stores demographic and administrative information.
- **Condition** captures diagnoses and clinical problems, coded with [[SNOMED CT]] and [[ICD-10]].
- **Observation** records lab results, vitals, and cognitive assessments, coded with [[LOINC]].
- **Procedure** covers clinical procedures, coded with [[SNOMED CT]] and [[CCAM]].
- **MedicationRequest** and **MedicationAdministration** handle drug prescriptions and administration.
- **ImagingStudy** links to [[DICOM]] imaging studies via WADO-RS endpoints.
- **DiagnosticReport** provides structured clinical reports for radiology and pathology.
- **ResearchStudy** and **ResearchSubject** carry clinical trial metadata, with alignment to [[CDISC]].
- **Consent** records patient consent, important for [[EHDS]] secondary use scenarios.
- **DocumentReference** links to unstructured documents such as discharge summaries.

## Versioning
FHIR has gone through several major versions. DSTU2 and STU3 are widely deployed legacy versions. R4 (2019) is the current stable international baseline used by [[EHDS]], NHS, and ANS. R4B (2022) is a minor update adding medication knowledge and clinical reasoning resources. R5 (2023) is the latest version with improved data modelling, subscriptions, and cross-version mapping. Most production deployments in France ([[AP-HP]], [[Health Data Hub]]) use R4.

## SMART on FHIR
**SMART on FHIR** (Substitutable Medical Applications, Reusable Technologies) is the OAuth2/OpenID Connect-based authorisation framework built on top of FHIR. It enables third-party applications to securely access patient data from FHIR servers with patient or clinician consent, and is the standard for EHR app ecosystems (Epic, Cerner, Oracle Health) and clinical research portal applications.

## FHIR in France
- **[[ANS]]** (Agence du Numérique en Santé) publishes French national FHIR Implementation Guides (IGs) that constrain FHIR resources to the French healthcare context.
- **[[EDS AP-HP]]** exposes some data via FHIR R4 endpoints, and the Hôpital Numérique programme requires FHIR compliance.
- **[[Health Data Hub]]** uses FHIR as part of its interoperability framework alongside [[OMOP CDM]] for secondary data use.

## FHIR and OMOP
FHIR and [[OMOP CDM]] serve complementary roles. FHIR is the operational and clinical data exchange standard enabling real-time API access, while OMOP CDM is the analytical standard for retrospective research using batch ETL from EHR systems. ETL pipelines convert FHIR resources to OMOP tables (OHDSI provides FHIR-to-OMOP mapping tools). [[EHDS]] mandates both standards for primary and secondary use respectively.

## Connections
- Maps to: [[OMOP CDM]] (ETL pathway), [[openEHR]] (bidirectional mapping), [[DICOM]] (ImagingStudy resource), [[CDISC]] (ResearchStudy / clinical trial data)
- Coded values use: [[SNOMED CT]], [[LOINC]], [[ICD-10]], [[ICD-11]], [[MedDRA]]
- Adopted by: [[Health Data Hub]], [[AP-HP]], [[ECRIN]], [[i2b2]]
- Mandated by: [[EHDS]] (primary EHR interoperability standard across EU)
- French coordination: [[ANS]] (national FHIR IGs and profiles)

## Resources
- https://hl7.org/fhir/ (FHIR R4 specification)
- https://hl7.org/fhir/R5/ (FHIR R5 specification)
- https://smarthealthit.org (SMART on FHIR)
- https://esante.gouv.fr/ans-nationale/convergences-fhir (ANS French FHIR IGs)
- https://github.com/OHDSI/ETL-CDMBuilder (FHIR to OMOP ETL)
