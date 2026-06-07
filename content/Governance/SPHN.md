---
name: "Swiss Personalized Health Network"
aliases:
  - SPHN
website: "https://sphn.ch"
status: active
founded: 2017
parent_org: "Swiss Academy of Medical Sciences (SAMS) / SIB Swiss Institute of Bioinformatics"
tags:
  - type/network
  - domain/health
  - domain/clinical
verified: true
last_reviewed: 2026-06-06
---

# SPHN — Swiss Personalized Health Network

## Overview
The Swiss Personalized Health Network is a national data infrastructure initiative launched in 2017 by the Swiss federal government and governed by the Swiss Academy of Medical Sciences in collaboration with SIB Swiss Institute of Bioinformatics. Its mission is to make clinical health data from Swiss university hospitals interoperable and securely accessible for research, while ensuring strict compliance with Swiss data protection law and alignment with European Health Data Space requirements. As of early 2026, SPHN covers over 700,000 consented patients across six university hospital sites (Basel, Bern, Geneva, Lausanne, Zurich adult, and Zurich children's) with over 12.5 billion semantically harmonised data points. Data harmonisation uses HL7 FHIR and SNOMED CT as its primary standards. SPHN established the Swiss node of the Federated European Genome-phenome Archive (Swiss FEGA), operated by a consortium including SIB, ETH Zurich, SDSC, Switch, and the Health 2030 Genome Center, which complies with Swiss legal and ethical requirements while remaining interoperable with the European GDI infrastructure.

## Connections
- implements: [[HL7 FHIR]] (primary standard for clinical data harmonisation across hospital sites)
- implements: [[SNOMED CT]] (clinical terminology used alongside HL7 FHIR for semantic harmonisation)
- relatedTo: [[EGA]] (Swiss FEGA is a national node of the Federated European Genome-phenome Archive)
- relatedTo: [[GDI]] (Swiss FEGA is interoperable with the European Genomic Data Infrastructure)
- relatedTo: [[SIB]] (SIB coordinates SPHN and operates BioMedIT and the Swiss FEGA node)
- relatedTo: [[FDPIC]] (SPHN operates under Swiss Federal Data Protection Act oversight)
- relatedTo: [[EHDS]] (SPHN metadata catalogue aligned with EHDS interoperability requirements)

## Resources
- https://sphn.ch
- https://www.sib.swiss/activities/coordination/the-swiss-personalized-health-network-sphn-from-setup-to-sustainability
