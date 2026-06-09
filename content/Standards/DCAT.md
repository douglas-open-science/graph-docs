---
name: Data Catalog Vocabulary
aliases:
  - DCAT
  - W3C DCAT
website: https://www.w3.org/TR/vocab-dcat/
status: active
founded: 2014
parent_org: W3C (World Wide Web Consortium)
verified: true
tags:
  - type/datamodel
  - domain/multimodal

---

# DCAT — Data Catalog Vocabulary

## Overview
DCAT is the W3C standard for describing datasets and data catalogues in RDF (Resource Description Framework). It lets a dataset described once in one catalogue be discovered automatically through others, which is how researchers find openly shared brain data spread across many separate repositories. Published as a W3C Recommendation (v1: 2014, v2: 2020, v3: 2024), it is widely used internationally, with profiles such as the European DCAT-AP adapting it for specific catalogue networks.

## Core Classes
| Class | Description |
|---|---|
| `dcat:Dataset` | A logical collection of data (e.g. a neuroimaging cohort) |
| `dcat:Distribution` | A specific form/download of a dataset (e.g. a ZIP file, an API endpoint) |
| `dcat:Catalog` | A curated collection of dataset metadata (e.g. Recherche Data Gouv catalogue) |
| `dcat:DataService` | An API or endpoint providing access to data |

## Connections
- extends: [[Dublin Core]] (builds on DC terms)
- relatedTo: [[EOSC]] (DCAT-AP is the European application profile of DCAT required for data discovery across EOSC data spaces)
- recommendedBy: [[1+MG Framework]] (DCAT specified for the 1+MG User Portal data catalog layer for cross-border genomic data discovery)

## Resources
- https://www.w3.org/TR/vocab-dcat/ (W3C DCAT specification)
- https://joinup.ec.europa.eu/collection/semantic-interoperability-community-semic/solution/dcat-application-profile-data-portals-europe (DCAT-AP)
