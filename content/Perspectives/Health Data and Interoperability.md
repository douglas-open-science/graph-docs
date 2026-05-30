---
hideInGraph: true
tags:
  - type/perspective
  - domain/health
  - domain/clinical

---

# Health Data and Interoperability

## Interoperability standards

[[OMOP CDM]], [[HL7 FHIR]], and [[SNOMED CT]] are the interoperability standards connecting hospital clinical data warehouses, national health data platforms, and the European [[EHDS]]. The [[OMOP CDM]] vocabulary draws on [[ICD-10]], [[LOINC]], [[RxNorm]], and [[CCAM]] as source terminologies to map heterogeneous clinical data into a common representation. [[HL7 FHIR]] serves as the API standard for EHR data exchange and is the designated interface for primary care data under the EHDS.

## National and European health data platforms

[[EDS AP-HP]] is the clinical data warehouse of the AP-HP hospital group, covering 19 million patients across 38 Paris hospitals, with [[OMOP CDM]] as its primary data model and [[HL7 FHIR]] as the API layer. [[Health Data Hub]] is the French national platform for secondary use of health data, jointly controlling the [[SNDS]] and hosting a broader catalogue of datasets from hospitals, registries, and cohorts. The [[EHDS]] (European Health Data Space) is the EU regulatory framework for primary and secondary use of health data across EU member states, mandating [[HL7 FHIR]] for EHR exchange and recommending [[OMOP CDM]] for secondary use.

## Governance

[[OMOP CDM]] is maintained by [[OHDSI]] and promoted by [[BBMRI-ERIC]] for cross-biobank data standardisation across European biobank networks.

For the European regulatory framework governing health data access and secondary use, see the [[Europe]] perspective.
