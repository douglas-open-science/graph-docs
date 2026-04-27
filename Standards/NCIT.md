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
sources:
  - https://evs.nci.nih.gov
  - https://ncithesaurus.nci.nih.gov
verified: true
dg-publish: true
---

# NCIT — NCI Thesaurus

## Overview
The NCI Thesaurus (NCIt) is a reference terminology produced by the US National Cancer Institute covering the biomedical and clinical domains with particular depth in oncology, clinical trials, and biomedical research. According to NCI EVS, it covers approximately 120,000 key biomedical concepts as of 2024. It is widely used in clinical trial data management, cancer registries, and regulatory submissions. NCIt is used in [[CDISC]] clinical trial standards and is mapped in [[OMOP CDM]] vocabularies.

## Key Concept Areas
NCIt covers diseases and conditions, anatomy, drugs and therapeutic agents, clinical trial concepts including study design and adverse event grades (via the Common Terminology Criteria for Adverse Events, CTCAE), genes and molecular targets, and surgical and imaging procedures. Its coverage of oncology is particularly deep, making it the standard terminology for cancer registries and cancer clinical trial submissions.

## Role in Clinical Data Standards
[[CDISC]] uses NCIt as the primary controlled terminology source for SDTM and CDASH. Clinical trial submissions to the FDA and EMA use NCIt codes for intervention, indication, and adverse event coding. NCIt concepts are included in the [[OMOP CDM]] vocabulary set, accessible via the OHDSI Athena vocabulary browser (https://athena.ohdsi.org). Cancer registries use NCIt for ICD-O mapping in cancer surveillance.

## Connections
- Produced by: NCI / NIH Enterprise Vocabulary Services (EVS)
- Used in: [[CDISC]] (SDTM controlled terminology), [[OMOP CDM]] (vocabulary)
- Complements: [[SNOMED CT]] (broader clinical), [[ICD-10]] / [[ICD-11]] (disease classification), [[MedDRA]] (adverse events), [[ChEBI]] / [[RxNorm]] (drugs)
- Relevant to: clinical trials, neuro-oncology, CDISC submissions

## Resources
- https://ncithesaurus.nci.nih.gov
- https://evs.nci.nih.gov (NCI Enterprise Vocabulary Services)
- https://obofoundry.org/ontology/ncit.html (OBO Foundry entry)
