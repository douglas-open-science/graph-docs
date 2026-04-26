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
sources:
  - https://recherche.data.gouv.fr
verified: true
dg-publish: true
---

# Recherche Data Gouv

## Overview
Recherche Data Gouv is the French national multidisciplinary research data repository, launched in 2021 by the Ministry of Higher Education and Research (MESR) within the [[data.gouv.fr]] ecosystem. It is the primary recommended deposit destination for research data from French publicly funded projects, fulfilling the data deposit mandates of [[ANR Open Science Policy]], [[CNRS Open Science]], [[Inserm Open Science]], and [[Ouvrir la Science]]. It fills a distinct role from [[data.gouv.fr]] (government open data), [[Health Data Hub]] (clinical/health data), [[HAL]] (publications), and [[Zenodo]] (general-purpose EU repository).

## What Recherche Data Gouv Provides

### Repository Features
Every deposited dataset receives a persistent DOI. Metadata is structured and FAIR-compliant, based on [[DCAT]] / DCAT-AP (EU profile) and [[Dublin Core]]. Datasets can be updated with new versions while preserving access to previous versions, deposited with an embargo period, or set to require access request approval for sensitive but non-health research data. Open licences include CC0, CC-BY, and the Etalab Licence Ouverte.

### Disciplinary Nodes
Recherche Data Gouv operates through disciplinary data nodes (entrepôts disciplinaires) providing domain-specific metadata schemas and workflows. Progedo covers social sciences and humanities data. Nakala ([[Huma-Num]]) hosts humanities and cultural heritage collections. SEANOE covers ocean sciences data (Ifremer). Didomena covers education sciences. The life sciences node, coordinated by [[IFB]] (ELIXIR-FR), provides bioinformatics-specific guidance and FAIR-Checker integration. The disciplinary nodes are aggregated into the Recherche Data Gouv catalogue for unified discoverability and EOSC harvesting.

### OPIDoR Integration
Recherche Data Gouv is tightly integrated with [[OPIDoR]]: **DMP OPIDoR** links directly to Recherche Data Gouv as the recommended deposit destination for French research data; **Cat OPIDoR** catalogues Recherche Data Gouv among French RDM services; **JurisDoR** provides legal guidance for deposits under GDPR and French law.

### European Discoverability
- Metadata is harvested by [[EOSC]] via DCAT-AP, making French research datasets discoverable across European research infrastructure
- [[OpenAIRE]] harvests Recherche Data Gouv metadata for EU open science monitoring
- Deposits with DOIs are indexed in DataCite, enabling citation tracking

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
