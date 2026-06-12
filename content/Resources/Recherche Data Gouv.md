---
name: Recherche Data Gouv
aliases:
  - Entrepot national de donnees de recherche
  - RDG
website: https://recherche.data.gouv.fr
status: active
founded: 2021
parent_org: Ministere de l'Enseignement Superieur et de la Recherche (MESR)
tags:
  - icm/uses
  - type/repository
  - domain/multimodal
verified: true
---

# Recherche Data Gouv

## Overview
Recherche Data Gouv is the French national multidisciplinary research data repository, launched in 2021 by the Ministry of Higher Education and Research (MESR) within the [[data.gouv.fr]] ecosystem. It is the primary recommended deposit destination for research data from French publicly funded projects, fulfilling the data deposit mandates of [[ANR Open Science Policy]], [[CNRS Open Science]], [[Inserm Open Science]], and [[Ouvrir la Science]].

## What Recherche Data Gouv Provides

### Repository Features
The repository runs on the open-source [[Dataverse]] software developed at Harvard. Every deposited dataset receives a persistent DOI. Metadata is structured and FAIR-compliant, based on [[DCAT]] / DCAT-AP (EU profile) and [[Dublin Core]]. Datasets can be updated with new versions while preserving access to previous versions, deposited with an embargo period, or set to require access request approval for sensitive but non-health research data. Open licences include CC0, CC-BY, and the Etalab Licence Ouverte.

### Disciplinary Nodes
Recherche Data Gouv operates through disciplinary data nodes (entrepôts disciplinaires) providing domain-specific metadata schemas and workflows. Progedo covers social sciences and humanities data. Nakala ([[Huma-Num]]) hosts humanities and cultural heritage collections. SEANOE covers ocean sciences data (Ifremer). Didomena covers education sciences. The life sciences node, coordinated by [[IFB]] (ELIXIR-FR), provides bioinformatics-specific guidance and FAIR-Checker integration. The disciplinary nodes are aggregated into the Recherche Data Gouv catalogue for unified discoverability and EOSC harvesting.

### OPIDoR Integration
Recherche Data Gouv is tightly integrated with [[OPIDoR]]: DMP OPIDoR links directly to Recherche Data Gouv as the recommended deposit destination for French research data; Cat OPIDoR catalogues Recherche Data Gouv among French RDM services; JurisDoR provides legal guidance for deposits under GDPR and French law.

### European Discoverability
Metadata is harvested by [[EOSC]] via DCAT-AP, making French research datasets discoverable across European research infrastructure. [[OpenAIRE]] harvests Recherche Data Gouv metadata for EU open science monitoring. Deposits with DOIs are indexed in DataCite, enabling citation tracking.

## Connections
- isPartOf: [[data.gouv.fr]]
- implements: [[Dataverse]] (the national repository runs on the Dataverse platform)
- nationalNodeOf: [[IFB]]
- implements: [[DCAT]] (catalogue metadata is published as DCAT / DCAT-AP for EOSC harvesting)
- recommendedBy: [[Ouvrir la Science]] (the recommended national deposit destination fulfilling the FAIR data pillar of the French national open science plan)
- relatedTo: [[OPIDoR]] (DMP OPIDoR links directly to Recherche Data Gouv as the recommended deposit destination)
- relatedTo: [[Huma-Num]] (Nakala humanities data node is operated by Huma-Num within Recherche Data Gouv)

## Resources
- https://recherche.data.gouv.fr
- https://recherche.data.gouv.fr/en/depositing-data (deposit guide)
- https://recherche.data.gouv.fr/en/repositories (disciplinary nodes catalogue)
- https://cat.opidor.fr (Cat OPIDoR — discover French RDM services)
