---
name: Recherche Data Gouv
aliases:
  - Entrepot national de donnees de recherche
  - RDG
website: https://recherche.data.gouv.fr
type: repository
scope: french
domain:
  - multimodal
status: active
founded: 2021
parent_org: Ministere de l'Enseignement Superieur et de la Recherche (MESR)
tags:
icon: https://www.recherche.data.gouv.fr/favicon.ico
dg-publish: true
---

# Recherche Data Gouv

## Overview
Recherche Data Gouv is the French national multidisciplinary research data repository, launched in 2021 by the Ministry of Higher Education and Research (MESR) within the [[data.gouv.fr]] ecosystem. It is the **primary recommended deposit destination** for research data from French publicly funded projects, fulfilling the data deposit mandates of [[ANR Open Science Policy]], [[CNRS Open Science]], [[Inserm Open Science]], and [[Ouvrir la Science]].

Recherche Data Gouv fills a gap in the French research data landscape: distinct from [[data.gouv.fr]] (which targets government open data, not research); distinct from [[Health Data Hub]] (which targets clinical/health data under the [[Code de la Sante Publique]] framework); distinct from [[HAL]] (which archives publications, not datasets); and the French counterpart to [[Zenodo]] (CERN/EU general-purpose repository) for discipline-agnostic research data with French-specific policy compliance.

## What Recherche Data Gouv Provides

### Repository Features
- **DOI assignment** — every deposited dataset receives a persistent DOI
- **FAIR-compliant metadata** — structured metadata schema based on [[DCAT]] / DCAT-AP (EU profile) and [[Dublin Core]] (base layer) _to be confirmed_
- **Version management** — datasets can be updated with new versions while preserving access to previous versions
- **Embargo** — datasets can be deposited with an embargo period (data accessible only after a specified date)
- **Restricted access** — datasets can require access request approval (relevant for sensitive but non-health research data)
- **Large file support** — up to several TB per dataset _to be confirmed_
- **Open licences** — CC0, CC-BY, Etalab Licence Ouverte

### Disciplinary Nodes
Recherche Data Gouv operates through **disciplinary data nodes** (entrepôts disciplinaires) that provide domain-specific metadata schemas and workflows for specific scientific communities: **Progedo** (social sciences and humanities data); **Nakala** ([[Huma-Num]] — humanities and cultural heritage collections); **SEANOE** (ocean sciences data, Ifremer); **Didomena** (education sciences); **Life sciences node** — coordinated by [[IFB]] (ELIXIR-FR); provides bioinformatics-specific guidance and FAIR-Checker integration. The disciplinary nodes are aggregated into the Recherche Data Gouv catalogue for unified discoverability and EOSC harvesting.

### OPIDoR Integration
Recherche Data Gouv is tightly integrated with [[OPIDoR]]: **DMP OPIDoR** links directly to Recherche Data Gouv as the recommended deposit destination for French research data; **Cat OPIDoR** catalogues Recherche Data Gouv among French RDM services; **JurisDoR** provides legal guidance for deposits under GDPR and French law.

### European Discoverability
- Metadata is harvested by [[EOSC]] via DCAT-AP, making French research datasets discoverable across European research infrastructure
- [[OpenAIRE]] harvests Recherche Data Gouv metadata for EU open science monitoring
- Deposits with DOIs are indexed in DataCite, enabling citation tracking

## Depositing from Paris Brain Institute
For [[Paris Brain Institute]] researchers, Recherche Data Gouv is the appropriate repository for non-sensitive research data not covered by domain-specific repositories (e.g. behavioural data, quantitative microscopy, electrophysiology where [[DANDI Archive]] or [[OpenNeuro]] are not appropriate), software and analysis code (alongside or instead of [[Software Heritage]]), supplementary data associated with publications in [[HAL]], and data that must satisfy ANR or Horizon Europe deposit mandates but lacks a domain-specific FAIR repository.

Neuroimaging data should prefer [[OpenNeuro]] ([[BIDS]]-organised); genomics data should prefer [[NCBI GEO]] (open but US based) or [[EGA]] (controlled access, EU); electrophysiology data should prefer [[DANDI Archive]] ([[NWB]]-formatted).

## Connections
- Part of: [[data.gouv.fr]] ecosystem, [[Ouvrir la Science]]
- Mandated by: [[ANR Open Science Policy]], [[CNRS Open Science]], [[Inserm Open Science]]
- Life sciences node: [[IFB]] (ELIXIR-FR Disciplinary Competence Centre)
- DMP integration: [[OPIDoR]] (DMP OPIDoR → Recherche Data Gouv pipeline)
- Legal guidance: [[OPIDoR]] JurisDoR
- Metadata standards: [[DCAT]] / DCAT-AP (EU profile), [[Dublin Core]] (base)
- European discoverability: [[EOSC]], [[OpenAIRE]] (DCAT-AP harvesting)
- Domain alternatives: [[OpenNeuro]] (neuroimaging), [[DANDI Archive]] (neurophysiology), [[NCBI GEO]] / [[EGA]] (genomics)
- Related general-purpose: [[Zenodo]] (CERN/EU counterpart)
- Implements: [[FAIR Principles]]

## Resources
- https://recherche.data.gouv.fr
- https://recherche.data.gouv.fr/en/depositing-data (deposit guide)
- https://recherche.data.gouv.fr/en/repositories (disciplinary nodes catalogue)
- https://cat.opidor.fr (Cat OPIDoR — discover French RDM services)
