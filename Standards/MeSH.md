---
name: Medical Subject Headings
aliases:
  - MeSH
  - MeSH terms
website: https://www.nlm.nih.gov/mesh/
type: terminology
scope: international
domain:
  - clinical
  - multimodal
status: active
founded: 1960
parent_org: National Library of Medicine (NLM) / NIH
sources:
  - https://www.nlm.nih.gov/mesh/
verified: true
dg-publish: true
---

# MeSH — Medical Subject Headings

## Overview
Medical Subject Headings (MeSH) is the controlled vocabulary thesaurus produced and maintained by the US National Library of Medicine (NLM) for indexing, cataloguing, and searching biomedical and health-related literature. Established in 1960, MeSH is the indexing system for PubMed and provides a hierarchically organised vocabulary of approximately 30,000 descriptors as of 2024, covering diseases, anatomy, organisms, drugs, chemicals, biological processes, and research methodology. It is referenced across clinical research infrastructure including [[ClinicalTrials.gov]] (condition coding), [[OMOP CDM]] (concept mapping), and [[dbGaP]] (phenotype description).

## Structure
MeSH is organised into Descriptor Records (main concepts) and Supplementary Concept Records (chemicals, drugs, rare diseases). Descriptors are arranged in a polyhierarchical tree with 16 top-level categories. The most relevant to neuroscience are: C (Diseases), covering neurological diseases and psychiatric disorders; A (Anatomy), covering brain structures and nervous system anatomy; D (Chemicals and Drugs); G (Phenomena and Processes); and F (Psychiatry and Psychology).

## Role in Clinical Research Infrastructure
All PubMed articles are MeSH-tagged; MeSH terms are the primary controlled vocabulary for literature search. [[ClinicalTrials.gov]] condition and intervention fields use MeSH terms for standardised trial registration and search. [[OMOP CDM]] maps MeSH concepts via the Athena vocabulary for conditions and drug classes. [[dbGaP]] phenotype descriptions in GWAS studies use MeSH disease terms. [[NIF]] uses MeSH for resource categorisation.

## Relationship to Other Disease Terminologies
MeSH, [[ICD-10]], [[SNOMED CT]], and [[MONDO]] serve different purposes but overlap:

| Terminology | Primary use | Granularity |
|---|---|---|
| MeSH | Literature indexing (PubMed) | Moderate; optimised for search |
| [[ICD-10]] | Clinical billing / epidemiology | High; codeable diagnoses |
| [[SNOMED CT]] | Clinical records / EHR | Very high; post-coordinated |
| [[MONDO]] | Cross-database harmonisation | High; maps all others |
| [[HPO]] | Phenotype description | Very high; symptom-level |

## Connections
- Produced by: NLM / NIH
- Used by: PubMed, [[ClinicalTrials.gov]], [[dbGaP]], [[OMOP CDM]], [[NIF]]
- Maps to: [[SNOMED CT]], [[ICD-10]], [[MONDO]], [[HPO]] (via cross-references)
- Complements: [[RxNorm]] (MeSH covers drug classes; RxNorm covers clinical formulations)
- Relevant to: PubMed literature search; ClinicalTrials.gov registration; OMOP CDM concept mapping

## Resources
- https://www.nlm.nih.gov/mesh/ (MeSH homepage)
- https://meshb.nlm.nih.gov (MeSH Browser)
- https://pubmed.ncbi.nlm.nih.gov (PubMed — primary MeSH-indexed literature database)
