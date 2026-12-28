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
- Postprint
- Dataset
- Software
- Poster
- Presentation
- News article
- Multimedia object

## Naming conventions
If the *ResearchObject* node has a [[DOI]], the node file should be named using the DOI's alphanumeric characters, replacing all punctuation with a standard keyboard hyphen, i.e. `10.123/prefix.suffix` would become `10-123-prefix-suffix.md`.
 
## Required metadata
- [[ResearchObjectType]]
- [[Date]]

## Optional metadata
- [[DOI]]
- [[Link]]
- [[Access]] <!-- Restricted or open -->
- [[License]]

## Node content
- [[Title]]
- [[Description]]

## Allowable connections
* SupportedBy: [[FundingSource]]
* SupportedBy: [[Organization]]
* AuthoredBy: [[Researcher]]
* Uses: [[ResearchObject]]
* Uses: [[ResearchResource]]