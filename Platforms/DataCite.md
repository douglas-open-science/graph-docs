---
name: DataCite
aliases:
  - DataCite
website: https://datacite.org
type: infrastructure
scope: international
domain:
  - health
  - multimodal
status: active
founded: 2009
parent_org: Independent non-profit membership organisation
tags:
  - icm/uses
verified: true
dg-publish: true
---

# DataCite

## Overview

DataCite is an international non-profit organisation that provides persistent identifier infrastructure for research outputs, primarily through DOI (Digital Object Identifier) registration for research datasets, software, preprints, samples and other non-publication scholarly outputs. Founded in 2009 by a consortium of national research libraries and data centres, it now has over 50 member organisations worldwide and has registered hundreds of millions of DOIs for research objects.

DataCite is the primary DOI registration agency for research data in the open science ecosystem, occupying a distinct role from CrossRef, which handles journal articles and book chapters. The two agencies cooperate and their metadata is interoperable, allowing citation relationships between datasets and publications to be expressed and tracked.

## DataCite Metadata Schema

The DataCite Metadata Schema defines the required and recommended metadata fields for a DataCite DOI. The current version (4.x) includes mandatory fields (identifier, creator, title, publisher, publication year, resource type) and an extensive set of recommended fields covering funding, geolocation, related identifiers, subjects, contributors and rights. The schema is aligned with [[Dublin Core]] and [[DCAT]], and supports [[ORCID]] identifiers for creators and contributors and ROR (Research Organization Registry) identifiers for institutions.

The related identifier field is particularly important for open science: it allows datasets to be linked to the associated publication, software, protocol or other dataset using typed relationships (IsSupplementTo, IsDerivedFrom, IsVersionOf, etc.), enabling machine-readable scholarly knowledge graphs.

## Role in the Repository Ecosystem

Virtually every open repository in this graph uses DataCite DOIs as persistent identifiers for deposited objects:

- [[Zenodo]]: all deposits receive a DataCite DOI; Zenodo is itself a DataCite member
- [[DANDI Archive]]: NWB datasets receive DataCite DOIs
- [[OpenNeuro]]: BIDS datasets receive DataCite DOIs
- [[Recherche Data Gouv]]: DataCite DOIs for all deposited datasets; French node via INIST-CNRS
- [[HAL]]: DataCite DOIs for data linked from HAL records
- [[OSF]]: DataCite DOIs for registered projects and datasets

DataCite also operates Make Data Count, a project that tracks dataset views and downloads as equivalent metrics to article citations.

## Relationship to EOSC and RDA

DataCite is a key infrastructure component of [[EOSC]], providing the persistent identifier layer that makes datasets findable and citable across the European open science cloud. DataCite participates actively in [[RDA]] working groups, particularly those dealing with data citation, persistent identifiers and the FAIR data maturity model. DataCite's metadata is harvested by [[OpenAIRE]] and exposed through the EOSC catalogue.

## Connections
- Issues DOIs for: [[Zenodo]], [[DANDI Archive]], [[OpenNeuro]], [[Recherche Data Gouv]], [[OSF]]
- Metadata schema aligns with: [[Dublin Core]], [[DCAT]]
- Supports: [[ORCID]] (creator identifiers)
- Integrated into: [[EOSC]], [[OpenAIRE]]
- Participates in: [[RDA]]

## Resources

- https://datacite.org
- DataCite Metadata Schema: https://schema.datacite.org
- Make Data Count: https://makedatacount.org
- https://www.ouvrirlascience.fr/recommandations-pour-ladoption-des-identifiants-persistants-dans-lenseignement-superieur-et-la-recherche-2/ (CoSO PID recommendations, 2025, FR)
- https://www.ouvrirlascience.fr/recommendations-for-the-adoption-of-persistent-identifiers-in-higher-education-and-research-in-france/ (CoSO PID recommendations, 2025, EN)
