---
name: Baromètre Français de la Science Ouverte
aliases:
  - French Open Science Monitor
  - BSO
website: https://frenchopensciencemonitor.esr.gouv.fr
type: platform
scope: french
domain:
  - multimodal
status: active
founded: 2019
parent_org: Ministère de l'Enseignement Supérieur et de la Recherche (MESR)
sources:
  - https://frenchopensciencemonitor.esr.gouv.fr
  - https://www.ouvrirlascience.fr/the-open-science-monitor/
verified: true
dg-publish: true
---

# Baromètre Français de la Science Ouverte

## Overview
The Baromètre Français de la Science Ouverte (BSO — French Open Science Monitor) is an open-data dashboard developed by the French Ministry of Higher Education and Research (MESR) to track the progress of open science practices across French publicly funded research. Launched in 2019, it measures and publishes annual statistics on open access to publications, open research data, and open source software, providing the empirical evidence base for French open science policy implementation under [[Ouvrir la Science]].

The BSO is built entirely on open data and open-source methodology, with all code available on GitHub, making it a model of open science applied to open science monitoring itself.

## What It Measures

### Open Access to Publications
- Open access rate of French scientific publications by year, discipline, publisher type, and funding source
- Breakdown by access type: gold (publisher OA), green (repository deposit in [[HAL]]), hybrid, bronze
- Compliance rates with [[ANR Open Science Policy]] mandates
- Institutional breakdown (by university, research organisation)

### Research Data
- Proportion of French publications with associated open data statements
- Data availability by discipline and funder
- Deposits in [[Recherche Data Gouv]] and discipline-specific repositories

### Software
- Open source software publication rates
- Software Heritage deposits

## Technical Implementation
The BSO uses **Unpaywall** and **OpenAlex** for publication open access status, **[[HAL]]** metadata for French repository deposits, **DOI** resolution for publication identification, and **[[DCAT]]** / **[[Dublin Core]]** for dataset metadata. All source code: https://github.com/dataesr/bso-publications (publications) and https://github.com/dataesr/bso-ui (interface).

## Institutional Adaptations
The BSO methodology has been adapted by individual institutions to create local open science monitors: **BSO3** — institutional version deployed at universities and research organisations including Inserm, CNRS, and Sorbonne Université; **Institut Pasteur Barometer** — Pasteur's local adaptation tracking its 90%+ open access rate. These local monitors feed into the national BSO aggregation.

## Connections
- Produced by: MESR (French Ministry of Higher Education and Research)
- Measures: [[HAL]] (publication deposits), [[Recherche Data Gouv]] (data), [[Ouvrir la Science]] (policy compliance)
- Implements: [[FAIR Principles]] (methodology is open and reproducible)
- Policy context: [[ANR Open Science Policy]], [[CoSO]]
- Related: [[OpenAIRE]] (European equivalent monitoring — Open Science Monitor EU)

## Resources
- https://frenchopensciencemonitor.esr.gouv.fr
- https://github.com/MinistereSupRecherche/bso (source code)
