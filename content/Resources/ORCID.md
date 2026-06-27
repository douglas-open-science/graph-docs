---
name: Open Researcher and Contributor ID
aliases:
  - ORCID
website: https://orcid.org
status: active
founded: 2012
parent_org: Independent non-profit membership organisation
tags:
  - icm/uses
  - type/tool
  - domain/multimodal
verified: true
last_reviewed: 2026-06-27
---

# ORCID — Open Researcher and Contributor ID

## Overview
ORCID is an international non-profit organisation that provides persistent digital identifiers for researchers and contributors to scholarly activity. An ORCID iD is a 16-digit identifier (formatted as a URL: https://orcid.org/0000-0000-0000-0000) that uniquely and persistently identifies a researcher across institutions, name changes and career stages. ORCID has millions of registered researchers and is integrated into hundreds of publishing, funding, repository and research management systems worldwide.

The core problem ORCID solves is name ambiguity: common names, transliterations, middle name conventions and institutional affiliations change over time, making it unreliable to identify researchers by name string alone. The ORCID iD is researcher-controlled and researcher-asserted: the researcher owns their record and grants permissions to trusted organisations to read from or write to it.

## ORCID Record and API
An ORCID record holds biographical information, employment history, education, funding, peer review activity, and works (publications, datasets, software). The record is populated through a combination of self-assertion and trusted organisation assertions. The public API allows any system to read public ORCID data; the member API allows trusted organisations to push and pull data with researcher consent.

A key mechanism is the "push" workflow used by publishers, funders and repositories: when a researcher submits a manuscript, dataset or grant application using their ORCID iD, the system can automatically update their ORCID record with the output. This creates a persistent, machine-readable record of research contributions linked by a stable identifier rather than a name string.

## Integration in the Open Science Ecosystem
ORCID iDs are embedded throughout research infrastructure. Repositories collect ORCID iDs at deposit and embed them in dataset metadata, publication and preprint platforms collect them at submission, and many funders require an ORCID for grant applications. DataCite includes ORCID as the preferred creator identifier in its metadata schema. This near-universal adoption is what makes the iD useful: a single identifier follows a researcher's outputs across otherwise disconnected systems.

## Relationship to ROR and Other Identifiers
ORCID is part of a broader persistent identifier ecosystem. ROR (Research Organization Registry) provides the institutional equivalent: a persistent identifier for research organisations. Together, ORCID (person), ROR (institution), and the DataCite DOI (output) form the core identifier stack for FAIR scholarly communications. The FAIR Principles require globally unique persistent identifiers, and ORCID is the community answer for the researcher dimension.

## Connections
- relatedTo: [[DataCite]] (preferred creator identifier in metadata schema)

## Resources
- https://orcid.org
- ORCID public API: https://pub.orcid.org
- ORCID France: https://www.orcid-france.fr
