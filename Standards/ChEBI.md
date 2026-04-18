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
dg-publish: true
---

# ChEBI — Chemical Entities of Biological Interest

## Overview
ChEBI (Chemical Entities of Biological Interest) is a freely available dictionary of molecular entities focused on small chemical compounds relevant to biology. Developed and maintained by EMBL-EBI, ChEBI provides a structured, machine-readable classification of chemical entities including metabolites, drugs, natural products, and environmental chemicals — with precise chemical structure, role, and relationship information. It is an OBO Foundry ontology and a core reference vocabulary for pharmacological, metabolomic, and biochemical research.

## Key Concept Areas
- **Drugs and pharmacological agents** include CNS drugs, anaesthetics, contrast agents, radiopharmaceuticals (PET tracers), and therapeutic antibodies.
- **Neurotransmitters and neuromodulators** include dopamine, serotonin, GABA, glutamate, acetylcholine, and noradrenaline.
- **Metabolites** include amino acids, lipids, nucleotides, and cofactors.
- **Natural products** include plant-derived compounds and toxins.
- **Environmental chemicals** include pollutants relevant to neurological disease risk.

## Role in Clinical and Research Data Standards
ChEBI serves as the chemical entity reference in several interconnected standards:
- In **[[OMOP CDM]]**, ChEBI identifiers are used in drug and ingredient concept mapping alongside RxNorm. ChEBI covers the chemical layer while [[RxNorm]] covers the clinical drug formulation layer.
- In **[[HL7 FHIR]]**, ChEBI codes are used in medication resources for precise chemical identification.
- In **[[Phenopackets]]**, ChEBI is used to describe disease-relevant chemical exposures and drug treatments in phenotypic data packages.
- In **metabolomics**, ChEBI is the standard reference in databases such as MetaboLights and HMDB for compound identification.

## Connections
- Produced by: EMBL-EBI
- Part of: OBO Foundry (https://obofoundry.org)
- Complements: [[RxNorm]] (clinical drug formulations), [[LOINC]] (lab tests), [[OMOP CDM]] (drug concepts), [[GO]] (molecular function of chemical agents)
- Used in: metabolomics, pharmacology, clinical data standardisation

## Resources
- https://www.ebi.ac.uk/chebi/
- https://obofoundry.org/ontology/chebi.html (OBO Foundry entry)
- https://www.ebi.ac.uk/ols/ontologies/chebi (EBI OLS browser)
