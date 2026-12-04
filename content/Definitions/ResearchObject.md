---
title: ResearchObject
verified: true
tags:
  - definition
  - type:node
---

The *ResearchObject* node represents various research outputs, which may include any of the the following:
- Pre-registration
- Preprint
- Journal publication
- Dataset
- Software
- Poster
- Presentation
- News article
- Multimedia object

## Naming conventions
If the *ResearchObject* node has a [[DOI]], the node file should be named using the DOI's alphanumeric characters, replacing all punctuation with a standard keyboard hyphen, `prefix-suffix.md`.
 
## Required metadata
- [[ResearchObjectTitle]]
- [[ResearchObjectType]]
- [[Date]]

## Optional metadata
- [[DOI]]
- [[Link]]
- [[Access]]
- [[License]]

## Allowable connections
* SupportedBy: [[FundingSource]]
* SupportedBy: [[Organization]]
* AuthoredBy: [[Researcher]]
* Uses: [[ResearchOutput]]
* Uses: [[ResearchResource]]