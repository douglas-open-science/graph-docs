---
name: Dublin Core Metadata Initiative
aliases:
  - Dublin Core
  - DCMI
  - DC
website: https://dublincore.org
type: standard
scope: international
domain:
  - multimodal
status: active
founded: 1995
parent_org: Dublin Core Metadata Initiative
sources:
  - https://dublincore.org
  - https://www.dublincore.org/specifications/dublin-core/dcmi-terms/
verified: true
dg-publish: true
---

# Dublin Core — Dublin Core Metadata Initiative

## Overview
Dublin Core is the simplest and most widely deployed metadata standard, providing 15 basic elements (title, creator, subject, description, publisher, contributor, date, type, format, identifier, source, language, relation, coverage, rights) for describing any resource. Originating from a 1995 workshop in Dublin, Ohio, it became an ISO standard (ISO 15836) and is used as the base metadata layer in many research data repositories, publication archives, and digital libraries.

## The 15 Dublin Core Elements
| Element | Description | Example |
|---|---|---|
| `dc:title` | Name of the resource | "MEMENTO cohort MRI data" |
| `dc:creator` | Author or PI | "Stéphanie Dupont" |
| `dc:subject` | Keywords or topic | "Alzheimer, neuroimaging, longitudinal" |
| `dc:description` | Abstract or summary | Free-text description |
| `dc:publisher` | Institution or repository | "Recherche Data Gouv" |
| `dc:date` | Publication date | "2024-03-15" |
| `dc:identifier` | DOI or persistent ID | "https://doi.org/10.57745/..." |
| `dc:format` | File format | "NIfTI, BIDS" |
| `dc:rights` | License | "CC BY 4.0" |

## Role in the Open Science Ecosystem
Dublin Core is used as the base metadata layer beneath DCAT, DataCite, and schema.org in major repositories. It is automatically generated when depositing data in most repositories and is harvested by aggregators for cross-portal search.

## Connections
- Governed by: Dublin Core Metadata Initiative
- Extended by: [[DCAT]] (adds dataset-specific concepts)
- Implements: [[FAIR Principles]] (F1, F2, F4 at a basic level)

## Resources
- https://dublincore.org
- https://www.dublincore.org/specifications/dublin-core/dcmi-terms/ (full terms)
- https://validator.dublincore.org (metadata validator)
