---
name: Data Catalog Vocabulary
aliases:
  - DCAT
  - W3C DCAT
website: https://www.w3.org/TR/vocab-dcat/
type: standard
scope: international
domain:
  - multimodal
status: active
founded: 2014
parent_org: W3C (World Wide Web Consortium)
icon: https://www.w3.org/favicon.ico
dg-publish: true
---

# DCAT — Data Catalog Vocabulary

## Overview
DCAT is the W3C standard for describing datasets and data catalogues in RDF (Resource Description Framework), enabling federated data discovery across distributed repositories. Published as a W3C Recommendation (DCAT v1: 2014, DCAT v2: 2020, DCAT v3: 2024), it is the vocabulary that makes data catalogues interoperable: a dataset described with DCAT in [[Recherche Data Gouv]] can be harvested and found through the [[EOSC]] portal, [[data.gouv.fr]], and other DCAT-compliant catalogues without any manual re-entry. For [[Paris Brain Institute]], DCAT is the "invisible" standard that powers discoverability of ICM datasets in the French and European open science ecosystem.

## Core Classes
| Class | Description |
|---|---|
| `dcat:Dataset` | A logical collection of data (e.g. a neuroimaging cohort) |
| `dcat:Distribution` | A specific form/download of a dataset (e.g. a ZIP file, an API endpoint) |
| `dcat:Catalog` | A curated collection of dataset metadata (e.g. Recherche Data Gouv catalogue) |
| `dcat:DataService` | An API or endpoint providing access to data |

## Where DCAT is Used in the ICM Ecosystem
- **[[Recherche Data Gouv]]** — uses DCAT as the underlying metadata model; all deposited datasets are described in DCAT-AP (the EU profile of DCAT)
- **[[EOSC]]** — uses DCAT-AP for cross-portal data discovery across European repositories; ICM datasets on Recherche Data Gouv are automatically harvested into the EOSC catalogue
- **[[data.gouv.fr]]** — uses DCAT for all government open data catalogue entries
- **[[Health Data Hub]]** — catalogue of health datasets uses DCAT-AP

## DCAT-AP
DCAT-AP is the European Application Profile of DCAT — a specification that adds requirements and recommendations specific to European public sector data. It is the standard for data portals in the EU Open Data Portal and for EOSC.

## Connections
- Implements: [[FAIR Principles]] F4 (data registered in a searchable resource)
- Used by: [[Recherche Data Gouv]], [[EOSC]], [[data.gouv.fr]], [[Health Data Hub]]
- Complements: Dublin Core (simpler metadata), [[PROV-O]] (provenance)
- Related: [[OPIDoR]] (DMP tools produce DCAT-compatible metadata)

## Resources
- https://www.w3.org/TR/vocab-dcat/ (W3C DCAT specification)
- https://joinup.ec.europa.eu/collection/semantic-interoperability-community-semic/solution/dcat-application-profile-data-portals-europe (DCAT-AP)
