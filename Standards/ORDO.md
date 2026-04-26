---
name: Orphanet Rare Disease Ontology
aliases:
  - ORDO
  - Orphanet
  - ORPHA
website: https://www.orpha.net
type: terminology
scope: international
domain:
  - clinical
  - genomics
status: active
founded: 2012
parent_org: Orphanet (INSERM / European Commission)
tags:
  - icm/uses
icon: https://www.orpha.net/favicon.ico
sources:
  - https://www.orpha.net
  - https://www.orphadata.com
verified: true
dg-publish: true
---

# ORDO — Orphanet Rare Disease Ontology

## Overview
ORDO is the Orphanet Rare Disease Ontology, providing the European standard classification of rare diseases with 10,000+ rare conditions as of 2024, including their clinical descriptions, genetic causes, epidemiological data, and relationships. Maintained by the Orphanet consortium (coordinated by INSERM in France), ORDO is the mandatory coding system for rare diseases in European Reference Networks (ERNs) and is deeply integrated into French rare disease research infrastructure.

## Structure
ORDO organises rare diseases using ORPHA codes at five levels of classification. Disorder denotes a specific rare condition (e.g. ORPHA:899 Rett syndrome). Group of disorders covers clinical or aetiological groupings. Subtype denotes clinical or genetic subtypes. Morphological anomaly covers structural malformations. Biological anomaly covers abnormal biological findings.

## French Relevance
Orphanet is headquartered in Paris and coordinated by INSERM. All French Centres de Référence Maladies Rares (CRMR) use ORPHA codes. The [[Health Data Hub]] rare disease module uses ORDO for coding. European Reference Networks, including ERN-RND (rare neurological diseases) and ERN-EpiCARE (rare epilepsies), use ORDO for patient registry coding.

## Key Neurological ORPHA Codes
| ORPHA Code | Disease |
|---|---|
| ORPHA:411 | Parkinson's disease |
| ORPHA:26929 | Alzheimer's disease |
| ORPHA:282 | Huntington's disease |
| ORPHA:98895 | Rare cerebellar ataxia (group) |
| ORPHA:208 | Friedreich's ataxia |
| ORPHA:306695 | CARASIL |

## Connections
- Part of: [[MONDO]] (ORDO integrated as MONDO sub-hierarchy)
- Complements: [[HPO]] (phenotype description alongside ORPHA disease codes)
- Integrated in: [[Health Data Hub]] (rare disease), [[BBMRI-ERIC]] (biobank coding)
- French parent: INSERM (→ [[Inserm Open Science]])
- Part of: [[OBO Foundry]] ecosystem

## Resources
- https://www.orpha.net
- https://www.orphadata.com (ORDO SPARQL endpoint and downloads)
- https://www.orpha.net/consor/cgi-bin/Disease.php (disease browser)
