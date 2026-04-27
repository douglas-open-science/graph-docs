---
name: Institut Français de Bioinformatique
aliases:
  - IFB
  - ELIXIR-FR
  - French Bioinformatics Institute
website: https://www.france-bioinformatique.fr
type: infrastructure
scope: french
domain:
  - genomics
  - multimodal
status: active
founded: 2012
parent_org: Investissements d'Avenir PIA / ANR
tags:
  - icm/participates
sources:
  - https://www.france-bioinformatique.fr
  - https://elixir-europe.org/about-us/who-we-are/nodes/france
  - https://anr.fr/ProjetIA-11-INBS-0013
verified: true
dg-publish: true
---

# IFB - Institut Français de Bioinformatique (ELIXIR-FR)

## Overview
The Institut Français de Bioinformatique is the French national bioinformatics infrastructure and the French node of [[ELIXIR]] (ELIXIR-FR). Founded in 2012 under the Investissements d'Avenir programme (ANR project 11-INBS-0013), IFB federates 21 member bioinformatics platforms and 8 contributing platforms across France, providing computing resources, data management tools, training, and FAIR data support to the life sciences research community. [[DAC]] is member platform (https://www.ifb-elixir.fr/ifb-elixir-fr/nos-plateformes/dac/).

## Key Services and Tools

### Data Management and FAIR
- **DSW@IFB** (https://dsw.france-bioinformatique.fr) is IFB's own Data Stewardship Wizard instance, an ELIXIR Recommended Interoperability Resource. IFB uses it primarily for collaborative development of thematic DMP templates for French life sciences infrastructures (France BioImaging, France Génomique, ProFI, MetaboHUB, etc.) and to build machine-actionable DMPs for infrastructure platforms. It is free for academic users and is distinct from DMP OPIDoR.
- **DMP OPIDoR**: IFB recommends DMP OPIDoR (https://dmp.opidor.fr), hosted and operated by INIST-CNRS, as the primary DMP tool for French researchers writing project DMPs for ANR and other funders. IFB's maDMP4LS project has developed programmatic integration between DSW@IFB and DMP OPIDoR so that DMP data can flow between the two systems.
- **FAIR-Checker** (https://fair-checker.france-bioinformatique.fr) is an automated FAIR assessment tool for digital resources, developed by IFB and contributing to [[ELIXIR]] FAIR services.
- **Cat OPIDoR**: IFB's services are listed in Cat OPIDoR, the national RDM service catalogue operated by INIST-CNRS via [[OPIDoR]].

### Computing Infrastructure
- The **National Network of Computing Resources (NNCR)** is a distributed HPC infrastructure comprising the IFB-core cloud (Lyon) and cluster (Orsay) plus 9 regional HPC platforms, open to French and international life sciences research.
- **usegalaxy.fr** is the French instance of the Galaxy open analysis platform, providing FAIR and reproducible bioinformatics workflows.
- **MADBOT** is a web dashboard for research data and metadata management.

### Training
IFB runs an active training programme in bioinformatics, research data management, and FAIR principles. It is the primary organiser of French bioinformatics training events and contributes to the [[ELIXIR]] TeSS training portal.

## Position in the French Ecosystem
IFB is the operational life sciences bioinformatics node sitting between the policy layer ([[Ouvrir la Science]], [[ANR Open Science Policy]]) and individual researchers. It translates FAIR and open science policy into concrete tools and compute infrastructure. It is a Disciplinary Competence Center within the [[Recherche Data Gouv]] ecosystem for life sciences.

## Connections
- European node: [[ELIXIR]] (ELIXIR-FR)
- Disciplinary node: [[Recherche Data Gouv]] (life sciences competence centre)
- DMP tools: DSW@IFB (IFB's own Data Stewardship Wizard instance for life sciences DMP template development); recommends [[OPIDoR]] DMP OPIDoR (operated by INIST-CNRS) for general project DMPs; interoperability between the two in development
- Policy alignment: [[ANR Open Science Policy]], [[Ouvrir la Science]], [[CNRS Open Science]]
- Umbrella: [[INBS]] (French national biology/health infrastructure network)
- Partners: [[France BioImaging]], [[France Life Imaging]], [[GA4GH]] (genomics standards adoption)
- Develops FAIR tools: FAIR-Checker (automated [[FAIR Principles]] assessment), [[OPIDoR]] DMP tooling, usegalaxy.fr reproducible workflows

## Resources
- https://www.france-bioinformatique.fr
- https://fair-checker.france-bioinformatique.fr
- https://usegalaxy.fr
- https://rdmkit.elixir-europe.org/ifb_assembly (RDMkit IFB tool assembly)
