---
title: Organization
verified: true
tags:
  - definition
  - type:node
---

The *Organization* node represents an entity with a joint identity, grouping [[Researchers]], [[ResearchResources]], or [[FundingSources]] by shared affiliation. The template for this node type can be found [here]().

## Naming Conventions
*Organization* node files should be named as their ROR, if existing, `0XXXXXXXX.md`. If no organizational ROR exists, the file name should be the *Organization* title, in full, with spaces between separate words.
 
## Required metadata
- [[OrganizationType]]

## Optional metadata
- [[ROR]]
- [[Website]]

## Allowable connections
* SupportedBy: [[FundingSource]]
* SupportedBy: [[Organization]]
