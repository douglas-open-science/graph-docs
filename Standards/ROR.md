---
name: Research Organization Registry
aliases:
  - ROR
website: https://ror.org
type: standard
scope: international
domain:
  - multimodal
status: active
founded: 2019
parent_org: ROR Community (California Digital Library / Crossref / DataCite / ISNI)
tags:
  - icm/uses
sources:
  - https://ror.org
  - https://ror.org/about
verified: true
dg-publish: true
---

# ROR — Research Organization Registry

## Overview
ROR (Research Organization Registry) is a community-led registry that provides persistent, unique identifiers for research organisations, including universities, research institutes, funders, hospitals, and government agencies. Launched in 2019 and maintained by a coalition of California Digital Library, Crossref, DataCite, and the ISNI International Agency, ROR provides a machine-readable, globally unique identifier for institutions. This enables unambiguous affiliation metadata in publications, datasets, and grant records, complementing [[ORCID]] for individual researchers.

## How ROR Works
Each organisation receives a unique ROR ID in the format `https://ror.org/XXXXXXXXX`. ROR records include the official name, aliases, country, organisation type, external identifiers (ISNI, GRID, Wikidata), and relationships to parent and child organisations. The full ROR dataset is openly available under CC0. ROR IDs are resolved at `https://ror.org/<id>` and via a public API.

## Adoption
ROR is becoming the standard for affiliation metadata in the scholarly communication infrastructure. [[DataCite]] uses ROR for funder and organisation metadata in DOI records. [[ORCID]] integrates ROR for institutional affiliation in researcher profiles. [[OpenAIRE]] uses ROR for organisation disambiguation across EU publications. Crossref uses ROR for its funder registry, replacing the earlier Fundref system. [[Recherche Data Gouv]] uses ROR for depositing institution metadata. [[EOSC]] has adopted ROR across its services for organisation identification.

## Connections
- Complements: [[ORCID]] (persistent identifiers for researchers)
- Used by: [[DataCite]], [[OpenAIRE]], [[ORCID]], [[Recherche Data Gouv]], [[EOSC]]
- Related: [[RRID]] (persistent identifiers for research resources)

## Resources
- https://ror.org
- https://ror.org/about (ROR overview and governance)
