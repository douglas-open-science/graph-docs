---
title: ResearchOutput
verified: true
tags:
  - definition
  - type:node
---

The *ResearchOutput* node represents various research outputs, which may include any of the the following:
- Journal publication
- Dataset
- Software
- Poster
- Presentation
- News article
- Multimedia object
 
## Required metadata
- OutputTitle
- OutputDate
- [DataCiteType](https://datacite-metadata-schema.readthedocs.io/en/4.7/properties/resourcetype/)

## Optional metadata
- DOI (introduce conditional requirement)
- Link
- License

## Allowable connections
* SupportedBy: [[FundingSource]]
* SupportedBy: [[Organization]]
* AuthoredBy: [[Researcher]]
* Uses: [[ResearchOutput]]
* Uses: [[ResearchResource]]