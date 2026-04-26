---
name: RxNorm
aliases:
  - RxNorm
  - NLM Drug Terminology
website: https://www.nlm.nih.gov/research/umls/rxnorm/
type: terminology
scope: international
domain:
  - clinical
  - health
status: active
founded: 2001
parent_org: US National Library of Medicine (NLM)
sources:
  - https://www.nlm.nih.gov/research/umls/rxnorm/
verified: true
dg-publish: true
---

# RxNorm — NLM Drug Terminology

## Overview
RxNorm is a normalised naming system for clinical drugs produced and maintained by the US National Library of Medicine (NLM). It provides standard names and identifiers for medications at the clinical level, covering drug ingredients, strengths, dose forms, and branded and generic names, and links them to many drug vocabularies commonly used in pharmacy management and drug interaction software. RxNorm is the primary drug terminology used in [[OMOP CDM]] medication records, making it directly relevant to any institution using OMOP for clinical data standardisation, including [[AP-HP]] and [[Health Data Hub]] in France.

## Concept Hierarchy
RxNorm organises drug concepts into a hierarchy from most general to most specific. An **Ingredient** is the active moiety (e.g. levodopa, carbidopa). A **Clinical Drug Component** adds strength (e.g. levodopa 100 mg). A **Clinical Drug Form** adds dose form (e.g. levodopa oral tablet). A **Clinical Drug** specifies ingredient, strength, and dose form together (e.g. levodopa 100 mg oral tablet). A **Branded Drug** is the trade name version (e.g. Sinemet). **Clinical Pack** and **Branded Pack** represent multi-drug combination products.

## Role in Clinical Data Standards
**[[OMOP CDM]]** uses RxNorm as its standard drug vocabulary; all medication records are mapped to RxNorm concept IDs via the OMOP Vocabulary (browsable at https://athena.ohdsi.org), with [[ATC]] used alongside RxNorm for drug class grouping. **[[HL7 FHIR]]** uses RxNorm codes in Medication and MedicationRequest resources as the standard US drug terminology; in European contexts SNOMED CT drug concepts or national terminologies are used alongside RxNorm. **[[Health Data Hub]]** maps French SNDS drug codes (UCD, Unité Commune de Dispensation) to RxNorm via the OMOP vocabulary for international interoperability. RxNorm is also a standard target terminology for medication extraction from clinical notes using NLP tools such as cTAKES and MedSpaCy.

## French Context
France uses its own drug coding systems in administrative health data. **UCD** (Unité Commune de Dispensation) codes drug dispensation in hospitals. **CIS** (Code Identifiant de Spécialité) is the drug product identifier managed by ANSM. **[[ATC]]** (WHO Anatomical Therapeutic Chemical classification) is used for drug class grouping. These are mapped to RxNorm within [[OMOP CDM]] deployments at [[AP-HP]] and [[Health Data Hub]] to enable international federated analyses.

## Connections
- Produced by: US National Library of Medicine (NLM) / UMLS
- Used in: [[OMOP CDM]] (primary drug vocabulary), [[HL7 FHIR]] (medication resources)
- Complements: [[ChEBI]] (chemical layer), [[SNOMED CT]] (clinical findings), [[LOINC]] (lab tests), ATC (drug class grouping)
- French mapping: UCD/CIS → RxNorm via OMOP vocabulary
- Relevant to: [[AP-HP]], [[Health Data Hub]] (clinical trial drug coding, OMOP CDM medication records)

## Resources
- https://www.nlm.nih.gov/research/umls/rxnorm/
- https://mor.nlm.nih.gov/RxNav/ (RxNav browser)
- https://athena.ohdsi.org (OMOP Vocabulary including RxNorm)
