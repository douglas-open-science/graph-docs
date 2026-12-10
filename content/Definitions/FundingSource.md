---
title: FundingSource
verified: true
tags:
  - definition
  - type:node
---
 
The [[FundingSource]] node represents named sources of funding (e.g. grants or awards) which are used to support a [[ResearchObject]], [[ResearchResource]], [[Organization]] or [[Researcher]]. Note that the [[Organization]] which provides a [[FundingSource]] should be listed as its own node which the [[FundingSource]] itself is `SupportedBy`, without a direct relationship to the node which is `SupportedBy` the [[FundingSource]].

## Required metadata
- FundingSourceTitle
- DateAwarded

## Optional metadata
- DOI
- FundingReferenceNumber

## Allowable connections
* SupportedBy: [[Organization]] 

