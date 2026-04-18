---
name: NCI Thesaurus
aliases:
  - NCIT
  - NCIt
  - NCI Thesaurus
website: https://ncithesaurus.nci.nih.gov
type: terminology
scope: international
domain:
  - clinical
  - genomics
status: active
founded: 2003
parent_org: National Cancer Institute (NCI) / US National Institutes of Health
dg-publish: true
---

# NCIT — NCI Thesaurus

## Overview
The NCI Thesaurus (NCIt) is a reference terminology produced by the US National Cancer Institute covering the biomedical and clinical domains with particular depth in oncology, clinical trials, and biomedical research. With 170,000+ concepts and 370,000+ synonyms, it is one of the most comprehensive biomedical terminologies available, and is widely used in clinical trial data management, cancer registries, and regulatory submissions. NCIt is used in [[CDISC]] clinical trial standards, is mapped in [[OMOP CDM]] vocabularies, and underpins the NCI Enterprise Vocabulary Services (EVS).

For [[Paris Brain Institute]], NCIt is relevant through clinical trial data management ([[CDISC]] SDTM uses NCIt as a controlled terminology source), neuro-oncology research, and its broad coverage of clinical research concepts that bridge oncology and neurology (brain tumours, neuroendocrine tumours, paraneoplastic syndromes).

## Key Concept Areas
- **Disease and conditions** covers cancer diagnoses, benign tumours, and syndromes. Brain and CNS tumours are covered in depth, aligned with the WHO CNS tumour classification.
- **Anatomy** covers anatomical structures, organs, and tumour sites.
- **Drugs and agents** covers chemotherapy agents, targeted therapies, biologics, and radiopharmaceuticals, overlapping with [[ChEBI]] and [[RxNorm]].
- **Clinical trial concepts** cover study design, endpoints, and adverse event grades via CTCAE (Common Terminology Criteria for Adverse Events).
- **Genes and molecular targets** cover gene names, biomarkers, and molecular pathways.
- **Procedures and interventions** cover surgical procedures and imaging procedures.

## Role in Clinical Data Standards
- **[[CDISC]]** — NCIt is the primary controlled terminology source for CDISC SDTM (Study Data Tabulation Model) and CDASH; clinical trial submissions to FDA/EMA use NCIt codes for intervention, indication, and adverse event coding
- **[[OMOP CDM]]** — NCIt mapped in OMOP vocabulary for cancer and clinical research concepts; accessible via Athena (https://athena.ohdsi.org)
- **Cancer registries** — NCIt underpins the ICD-O (International Classification of Diseases for Oncology) mapping used in cancer surveillance
- **Regulatory** — FDA and EMA accept NCIt-coded controlled terminology in electronic clinical trial submissions

## Connections
- Produced by: NCI / NIH Enterprise Vocabulary Services (EVS)
- Used in: [[CDISC]] (SDTM controlled terminology), [[OMOP CDM]] (vocabulary)
- Complements: [[SNOMED CT]] (broader clinical), [[ICD-10]] / [[ICD-11]] (disease classification), [[MedDRA]] (adverse events), [[ChEBI]] / [[RxNorm]] (drugs)
- Relevant to: clinical trials, neuro-oncology, CDISC submissions

## Resources
- https://ncithesaurus.nci.nih.gov
- https://evs.nci.nih.gov (NCI Enterprise Vocabulary Services)
- https://obofoundry.org/ontology/ncit.html (OBO Foundry entry)
- https://athena.ohdsi.org (OMOP vocabulary including NCIt)
