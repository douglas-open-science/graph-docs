---
name: Chemical Entities of Biological Interest
aliases:
  - ChEBI
website: https://www.ebi.ac.uk/chebi/
type: terminology
scope: international
domain:
  - genomics
  - clinical
status: active
founded: 2004
parent_org: EMBL-EBI
sources:
  - https://www.ebi.ac.uk/chebi/
  - https://obofoundry.org/ontology/chebi.html
verified: true
dg-publish: true
---

# ChEBI — Chemical Entities of Biological Interest

## Overview
ChEBI (Chemical Entities of Biological Interest) is a freely available dictionary of molecular entities focused on small chemical compounds relevant to biology. Developed and maintained by [[EMBL]]-EBI, ChEBI provides a structured, machine-readable classification of chemical entities including metabolites, drugs, natural products, and environmental chemicals, with precise chemical structure, role, and relationship information. It is an [[OBO Foundry]] ontology and a reference vocabulary for pharmacological, metabolomic, and biochemical research.

## Key Concept Areas
ChEBI covers drugs and pharmacological agents including CNS drugs, contrast agents, and PET tracers. It covers neurotransmitters and neuromodulators such as dopamine, serotonin, GABA, and glutamate. It also covers metabolites, natural products, and environmental chemicals relevant to neurological disease research.

## Role in Clinical and Research Data Standards
In [[OMOP CDM]], ChEBI identifiers are used in drug and ingredient concept mapping alongside [[RxNorm]], with ChEBI covering the chemical layer and RxNorm covering the clinical drug formulation layer. In [[HL7 FHIR]], ChEBI codes are used in medication resources for precise chemical identification. In [[Phenopackets]], ChEBI is used to describe disease-relevant chemical exposures and drug treatments. In metabolomics, ChEBI is a reference vocabulary for compound identification.

## Connections
- Produced by: [[EMBL]]-EBI
- Part of: [[OBO Foundry]]
- Complements: [[RxNorm]] (clinical drug formulations), [[LOINC]] (lab tests), [[OMOP CDM]] (drug concepts), [[GO]] (molecular function of chemical agents)
- Used in: metabolomics, pharmacology, clinical data standardisation

## Resources
- https://www.ebi.ac.uk/chebi/
- https://obofoundry.org/ontology/chebi.html (OBO Foundry entry)
- https://www.ebi.ac.uk/ols/ontologies/chebi (EBI OLS browser)
