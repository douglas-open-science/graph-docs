---
name: OSIRIS
aliases:
  - Interoperability and data sharing of clinical and biological data in Oncology
website: https://ig-osiris.cancer.fr/ig/osiris/
type: standard
scope: french
domain:
  - clinical
  - genomics
status: active
founded: 2015
parent_org: INCa (Institut National du Cancer)
tags:
dg-publish: true
---

# OSIRIS

## Overview
OSIRIS (Interoperability and data sharing of clinical and biological data in Oncology) is a French national minimum data set and Common Data Model for clinical and genomic data sharing in oncology, developed through a bottom-up national consensus process launched in 2015. Funded by INCa (the French National Cancer Institute), it was built by a task force of Integrated Cancer Research Sites (SIRICs), comprehensive cancer centres (Unicancer network), and university hospitals. The resulting model specifies 67 clinical items and 65 omics items in an event-based data model that captures longitudinal disease course, treatment, and genomic findings in precision medicine trials. OSIRIS is aligned with [[HL7 FHIR]] (a full FHIR R4 Implementation Guide exists), approved by a National Plan Strategic Committee, and freely released.

## Scope and Model
The OSIRIS event-based data model organises data around Treatment Plan Episodes (TPEs) — clinical moments anchored to treatment decisions — and captures:
- **Patient characteristics** — demographics, family history, clinical trial participation
- **Disease characteristics** — ICD-O-3 tumour histology, ICD-10 diagnosis coding
- **Treatment** — drug administration, surgical procedures, radiotherapy, adverse events
- **Genomics** — sequencing analysis, SNVs, copy number variants, fusions, annotations
- **Response evaluation** — RECIST, biomarker measurements
- **Imaging** — radiomics, imaging study metadata

## Terminologies Used
OSIRIS relies on international standards throughout:
- Diagnosis: [[ICD-10]] (CIM-10), ICD-O-3
- Drugs: [[RxNorm]], [[ATC]] (Anatomical Therapeutic Chemical)
- Adverse events: [[MedDRA]]
- Clinical data exchange: [[HL7 FHIR]] R4
- Genomics: [[VCF]], [[OMOP CDM]] (ETL mapping underway)
- Interoperability: [[i2b2]] CDM (ETL demonstrated in proof-of-concept)

## Key Features
- The model is modular and extensible: the core oncology model can be extended to specific cancer types.
- It supports retrospective and prospective data from EHRs, eCRFs, data warehouses, and cancer registries.
- A FHIR Implementation Guide (v1.1.0) is published at ig-osiris.cancer.fr.
- The model is GDPR-compliant by design and has been reviewed by CNIL.
- A proof-of-concept was demonstrated on a 300-patient cohort across multiple French cancer centres.

## Connections
- Funded by: INCa (Institut National du Cancer)
- Core contributors: [[Institut Curie]], Institut Bergonié, Centre Léon Bérard; AP-HP HEGP
- French governance: [[Code de la Sante Publique]], CNIL, [[ANS]]
- Standards: [[HL7 FHIR]], [[ICD-10]], [[MedDRA]], [[RxNorm]], [[ATC]], [[OMOP CDM]], [[i2b2]]
- Related French oncology infrastructure: SIRICs, Unicancer, [[Health Data Hub]]
- Relevant to [[Paris Brain Institute]]: neuro-oncology data sharing context; OSIRIS is the French standard for multi-centre cancer genomics trials
## Resources
- FHIR IG: https://ig-osiris.cancer.fr/ig/osiris/
- Publication: https://pmc.ncbi.nlm.nih.gov/articles/PMC8140800/
- INCa: https://www.e-cancer.fr
