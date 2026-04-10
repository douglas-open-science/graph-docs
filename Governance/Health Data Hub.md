---
name: Health Data Hub
aliases:
  - HDH
  - Plateforme des donnees de sante
website: https://www.health-data-hub.fr
type: infrastructure
scope: french
domain:
  - clinical
  - health
status: active
founded: 2019
parent_org: French Government DNUM / DGOS
tags:
  - icm/uses
icon: https://www.health-data-hub.fr/favicon.ico
dg-publish: true
---

# Health Data Hub

## Overview
The Health Data Hub is the French national platform for health data, providing access to the SNDS (Systeme National des Donnees de Sante, covering 99% of the French population) via a GDPR-compliant secure Datalab. It uses [[OMOP CDM]] and [[HL7 FHIR]] for data standardisation and connects to [[AP-HP]] hospital data.

## Key Resources
- SNDS - National Health Data System (insurance and hospital billing, 67M people)
- Datalab - secure cloud workspace for approved researchers
- Catalog of health datasets from multiple contributors

## Standards and Terminologies
- Data model: [[OMOP CDM]], [[HL7 FHIR]]
- Clinical terminology: [[SNOMED CT]]
- Diagnostic coding: [[ICD-10]] / CIM-10 (SNDS source coding)
- Procedure coding: [[CCAM]] (SNDS source coding)
- Lab results: [[LOINC]]
- Rare diseases: [[ORDO]] (Orphanet codes in rare disease module)
- Data catalogue: [[DCAT]] / [[Dublin Core]] (dataset metadata)

## Connections
- Part of: [[data.gouv.fr]] ecosystem (alongside [[Recherche Data Gouv]])
- French: [[Ouvrir la Science]], [[ANR Open Science Policy]], [[AP-HP]], [[Inserm Open Science]]
- European: [[ECRIN]], [[BBMRI-ERIC]], [[EOSC]], [[ELIXIR]], [[EHDS]] (national HDAB candidate)
- Relevant to [[Paris Brain Institute]]: population-scale neurology data, AP-HP linkage

## Resources
- https://www.health-data-hub.fr

