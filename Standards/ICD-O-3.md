---
name: International Classification of Diseases for Oncology, 3rd Edition
aliases:
  - ICD-O-3
  - ICD-O
  - ICD-O-3.2
website: https://www.who.int/standards/classifications/other-classifications/international-classification-of-diseases-for-oncology
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 2000
parent_org: WHO / IARC (International Agency for Research on Cancer)
verified: true
dg-publish: true
---

# ICD-O-3 — International Classification of Diseases for Oncology, 3rd Edition

## Overview
ICD-O-3 is the internationally recognised dual-axis classification for coding tumours in cancer registries, developed by the WHO and the International Agency for Research on Cancer (IARC). First published in 2000 and currently in its third revision (ICD-O-3.2, 2019), it classifies every tumour along two independent axes: topography (anatomical site of origin) and morphology (histological type, behaviour, and grade). ICD-O-3 is used by cancer registries worldwide, including all French registries (FRANCIM network), and is the required coding system for OSIRIS, the French oncology clinical data model. A fourth edition (ICD-O-4) is in development by IARC, harmonised with ICD-11.

## Two-Axis Structure

The topography axis provides four-character codes (C00–C80) describing where in the body the tumour arose. These codes are shared with ICD-10's malignant neoplasm chapter, extending them to cover all neoplasm types including benign and in situ. Haematopoietic and lymphatic tumours have their own dedicated topography codes not present in ICD-10. The morphology axis provides five-digit codes in the range M-8000/0 to M-9989/3. The first four digits specify the histological type (e.g. M-9440 = glioblastoma). The fifth digit after the slash encodes biological behaviour: /0 benign, /1 uncertain, /2 in situ, /3 malignant primary, /6 malignant metastatic, /9 malignant uncertain whether primary or secondary. An additional one-digit grading code specifies differentiation (1–4 or special codes for lymphomas and leukaemias).

## Neuroscience Relevance
ICD-O-3 is directly relevant to neuro-oncology: brain and CNS tumours are among the most histologically complex of all tumour groups, and ICD-O-3 provides the only coding system that distinguishes them at the level of pathological entity. Glioblastoma (M-9440/3), astrocytoma IDH-mutant (M-9400/3), oligodendroglioma (M-9450/3), meningioma (M-9530/0), and medulloblastoma (M-9470/3) each have distinct morphology codes. The FRANCIM neuro-oncology registry and clinical data collections at AP-HP use ICD-O-3 for tumour coding, making it relevant to clinical data reuse in French neuroscience. [[OSIRIS]], the French oncology clinical data model, mandates ICD-O-3 for morphology fields.

## Connections
- Published by: WHO / IARC
- Required by: [[OSIRIS]] (French oncology data model)
- Topography aligned with: [[ICD-10]] (shared site codes)
- Morphology adopted by: [[SNOMED CT]] (ICD-O morphology codes incorporated)

## Resources
- https://www.who.int/standards/classifications/other-classifications/international-classification-of-diseases-for-oncology (WHO page)
- https://www.iarc.who.int/tools-and-services/tools/icd-o-3/ (IARC ICD-O-3 page)
- https://apps.who.int/iris/handle/10665/42344 (ICD-O-3 manual PDF)
- https://www.sciencedirect.com/science/article/abs/pii/S1877782126000044 (ICD-O-4 overview, 2026)
