---
name: Open Researcher and Contributor ID
aliases:
  - ORCID
website: https://orcid.org
type: infrastructure
scope: international
domain:
  - health
  - multimodal
status: active
founded: 2012
parent_org: Independent non-profit membership organisation
tags:
  - icm/uses
verified: true
dg-publish: true
---

# ORCID — Open Researcher and Contributor ID

## Overview

ORCID is an international non-profit organisation that provides persistent digital identifiers for researchers and contributors to scholarly activity. An ORCID iD is a 16-digit identifier (formatted as a URL: https://orcid.org/0000-0000-0000-0000) that uniquely and persistently identifies a researcher across institutions, name changes and career stages. ORCID has millions of registered researchers and is integrated into hundreds of publishing, funding, repository and research management systems worldwide.

The core problem ORCID solves is name ambiguity: common names, transliterations, middle name conventions and institutional affiliations change over time, making it unreliable to identify researchers by name string alone. The ORCID iD is researcher-controlled and researcher-asserted: the researcher owns their record and grants permissions to trusted organisations to read from or write to it.

## ORCID Record and API

An ORCID record holds biographical information, employment history, education, funding, peer review activity, and works (publications, datasets, software). The record is populated through a combination of self-assertion and trusted organisation assertions. The public API allows any system to read public ORCID data; the member API allows trusted organisations to push and pull data with researcher consent.

A key mechanism is the "push" workflow used by publishers, funders and repositories: when a researcher submits a manuscript, dataset or grant application using their ORCID iD, the system can automatically update their ORCID record with the output. This creates a persistent, machine-readable record of research contributions linked by a stable identifier rather than a name string.

## Integration in the Open Science Ecosystem

ORCID iDs are embedded throughout the infrastructure in this graph:

- Repositories: [[OpenNeuro]], [[Zenodo]], [[OSF]], [[EGA]], [[DANDI Archive]], [[Recherche Data Gouv]] all collect ORCID iDs at deposit and embed them in dataset metadata
- Publications: [[Preprint Servers]] (bioRxiv, medRxiv), [[HAL]] and all major journals collect ORCID at submission
- Funding: [[ANR Open Science Policy]] and [[EC Open Science Policy]] require ORCID for grant applications through their respective systems; the EC uses ORCID in the Horizon Europe participant portal
- Identifiers: [[DataCite]] metadata schema includes ORCID as the preferred creator identifier; [[DCAT]] profiles in [[EOSC]] and [[Recherche Data Gouv]] recommend ORCID for contributor identification

## Relationship to ROR and Other Identifiers

ORCID is part of a broader persistent identifier ecosystem. ROR (Research Organization Registry) provides the institutional equivalent: a persistent identifier for research organisations. Together, ORCID (person) + ROR (institution) + [[DataCite]] DOI (output) form the core identifier stack for FAIR scholarly communications. The [[FAIR Principles]] explicitly require globally unique persistent identifiers; ORCID is the community answer for the researcher dimension.

## French Context

ORCID France is coordinated by INIST-CNRS and Couperin. French mandates under Ouvrir la Science and ANR Open Science Policy increasingly require ORCID for funded researchers. [[HAL]] integration allows French researchers to synchronise their HAL publication list with their ORCID record automatically.

## Connections

- Embedded in: [[OpenNeuro]], [[Zenodo]], [[OSF]], [[EGA]], [[DANDI Archive]], [[Recherche Data Gouv]], [[HAL]], [[Preprint Servers]]
- Required by: [[ANR Open Science Policy]], [[EC Open Science Policy]]
- Metadata standards: [[DataCite]], [[DCAT]]
- Participates in: [[RDA]], [[EOSC]]

## Resources

- https://orcid.org
- ORCID public API: https://pub.orcid.org
- ORCID France: https://www.orcid-france.fr
- https://www.ouvrirlascience.fr/recommandations-pour-ladoption-des-identifiants-persistants-dans-lenseignement-superieur-et-la-recherche-2/ (CoSO PID recommendations, 2025, FR)
- https://www.ouvrirlascience.fr/recommendations-for-the-adoption-of-persistent-identifiers-in-higher-education-and-research-in-france/ (CoSO PID recommendations, 2025, EN)
