---
name: ClinicalTrials.gov
aliases:
  - CTG
website: https://clinicaltrials.gov
type: repository
scope: international
domain:
  - clinical
status: active
founded: 2000
parent_org: National Library of Medicine (NLM) / NIH
tags:
  - icm/uses
dg-publish: true
---

# ClinicalTrials.gov

## Overview
ClinicalTrials.gov is the world's largest registry and results database for clinical trials, operated by the US National Library of Medicine (NLM) / NIH since 2000. It provides public access to information on privately and publicly funded clinical studies conducted around the world. Registration is mandated by the FDA Amendments Act (FDAAA 2007) for US-regulated trials, and is required by the International Committee of Medical Journal Editors (ICMJE) as a condition of publication in most major medical journals worldwide.

For [[Paris Brain Institute]], ClinicalTrials.gov registration is mandatory for all interventional clinical trials involving ICM researchers or [[AP-HP]] as sponsor, and is the primary registry for trials conducted through [[NeurATRIS]] and [[Institut de Myologie]] clinical platforms.

## What ClinicalTrials.gov Provides

### Registry
- Study design, eligibility criteria, interventions, primary and secondary endpoints
- Sponsor and investigator contact information
- Recruitment status and study locations (including French sites)
- Protocol documents (optional upload)
- NCT number — the universal trial identifier used in publications

### Results Database
Since 2017, FDAAA requires results submission within 12 months of primary completion for applicable clinical trials: participant flow and baseline characteristics, outcome measure results with statistical analyses, adverse events, and point-of-care result summaries.

## European Context
ClinicalTrials.gov is complementary to the **EU Clinical Trials Register** (EU CTR, https://www.clinicaltrialsregister.eu) which covers Eudra-CT registered trials. Under EU Clinical Trials Regulation (EU 536/2014), the **CTIS** (Clinical Trials Information System) is replacing EudraCT for EU trials from 2023. Both registries are accepted by ICMJE. French trials are typically registered in both ClinicalTrials.gov and EudraCT/CTIS.

## Data Standards
ClinicalTrials.gov data is accessible via a structured API and uses controlled vocabularies for conditions ([[MeSH]] terms, [[ICD-10]]), interventions (drug names mapped to [[RxNorm]] and [[ChEBI]]), and outcomes (outcome measure terms aligned with [[LOINC]] and [[CDISC]]).

## Connections
- Operated by: NLM / NIH
- Complements: EU CTR / CTIS (European registry), WHO ICTRP (global registry)
- Standards: [[CDISC]] (trial data structure), [[MedDRA]] (adverse events), [[ICD-10]] (condition coding), [[RxNorm]] / [[ChEBI]] (drug coding)
- French trials: registered here + EudraCT/CTIS; sponsored by [[AP-HP]], [[ECRIN]] for multinational trials
- Relevant to: [[Paris Brain Institute]] (trial registration requirement; [[NeurATRIS]] and [[Institut de Myologie]] clinical programmes)

## Resources
- https://clinicaltrials.gov
- https://clinicaltrials.gov/data-api/api (REST API)
- https://www.clinicaltrialsregister.eu (EU CTR — European registry)
