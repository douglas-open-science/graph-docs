---
name: REDCap
aliases:
  - Research Electronic Data Capture
  - REDCap+
website: https://www.project-redcap.org
type: platform
scope: international
domain:
  - clinical
status: active
founded: 2004
parent_org: Vanderbilt University
tags:
  - icm/uses
dg-publish: true
---

# REDCap — Research Electronic Data Capture

## Overview
REDCap (Research Electronic Data Capture) is a secure, web-based software platform for building and managing online surveys and databases for research and clinical data collection. Developed at Vanderbilt University in 2004 and now supported by a global consortium of 6,000+ institutional partners, REDCap is the de facto standard electronic data capture (EDC) tool for academic clinical research and clinical trials worldwide. It is used for eCRF (electronic Case Report Form) design, longitudinal study management, survey distribution, and clinical data warehousing.

At [[Paris Brain Institute]], REDCap is used for clinical data management and is supported by the [[DAC]] (Data Analysis Core), which provides REDCap training and helpdesk support to [[Paris Brain Institute|ICM]] researchers and clinicians.

## Key Features

### Data Collection
- **eCRF design** uses a drag-and-drop form builder with 18+ field types including text, numbers, dates, dropdowns, calculated fields, and file uploads.
- **Branching logic** enables conditional field display based on responses.
- **Validation** provides built-in range checks, date formats, and regex patterns.
- **Surveys** offer a public-facing mode for participant self-report.
- **Repeating instruments** support longitudinal data collection across multiple visits.

### Data Management
- An **audit trail** captures the complete change history for regulatory compliance.
- **Data access groups** provide role-based access control for multi-site studies.
- **Field-level permissions** allow granular read and edit rights per user.
- **Data locking** enables record locking for completed CRFs.
- An **e-Consent** module supports electronic informed consent.

### Import / Export
- Exports to CSV, Excel, SPSS, SAS, Stata, R, and CDISC ODM XML are supported.
- Imports are available from Excel and CSV templates.
- The **REDCap API** is a REST API for programmatic data access and integration.
- A **FHIR endpoint** (REDCap on FHIR) enables [[HL7 FHIR]] interoperability.

### Clinical Research Tools
- A **Randomisation** module is built in for clinical trials.
- **Scheduling** supports appointment tracking and visit management.
- **Clinical Data Interoperability Services (CDIS)** pulls data from EHR systems via HL7 FHIR.
- Over 500 community-developed **external modules** extend the platform's functionality.

## REDCap Consortium and Deployment
REDCap is free to non-profit institutions that join the REDCap consortium (https://www.project-redcap.org). Each institution hosts its own REDCap server; the consortium provides software updates, documentation, and community support. In France: [[AP-HP]] operates REDCap instances for clinical data collection across its hospitals; [[ECRIN]] operates a GDPR-compliant REDCap instance available to ECRIN-supported multinational clinical studies; [[Paris Brain Institute]] / [[DAC]] runs an institutional REDCap instance supporting [[Paris Brain Institute|ICM]] research teams.

## Standards Alignment
- **[[CDISC]]** — REDCap exports to CDISC ODM (Operational Data Model) XML; complements SDTM/ADaM pipelines
- **[[HL7 FHIR]]** — REDCap on FHIR enables bidirectional EHR data exchange
- **[[OMOP CDM]]** — REDCap data can be mapped to OMOP CDM via ETL pipelines

## Connections
- Support at [[Paris Brain Institute|ICM]]: [[DAC]] (REDCap training, helpdesk, instance management)
- Deployed at: [[AP-HP]], [[ECRIN]] (multinational trials instance)
- Standards: [[CDISC]] (ODM XML export), [[HL7 FHIR]] (CDIS module)
- Complements: [[OMOP CDM]] (downstream ETL from REDCap to OMOP)
- Related platforms: [[LORIS]] (neuroimaging-specific equivalent), [[XNAT]] (imaging data management), [[CleanWEB]] (regulatory-grade French eClinical alternative used at AP-HP)
- Used in training: [[DAC]] training programme (REDCap sessions Jan–Mar 2026)

## Resources
- https://www.project-redcap.org (REDCap consortium — software and documentation)
- https://redcap.vanderbilt.edu (Vanderbilt REDCap home)
- https://projectredcap.org/resources/videos/ (training videos)
