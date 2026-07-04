---
name: European Health Data Space Regulation
aliases:
  - EHDS
  - Regulation (EU) 2025/327
  - HealthData@EU
website: https://health.ec.europa.eu/ehealth-digital-health-and-care/european-health-data-space-regulation-ehds_en
status: active
founded: 2025
parent_org: European Commission / European Parliament / Council of the EU
verified: true
last_reviewed: 2026-06-01
tags:
  - type/policy
  - domain/clinical
  - domain/genomics
  - domain/health

---

# EHDS — European Health Data Space Regulation

## Overview
Regulation (EU) 2025/327, adopted on 11 February 2025 and in force from 26 March 2025, establishes the European Health Data Space (the EU's first sector-specific data space and a stated cornerstone of the European Health Union). It creates a unified legal, technical, and governance framework for accessing, sharing, and reusing electronic health data across all EU Member States, covering both primary use (direct patient care) and secondary use (research, innovation, policy, public health). Most obligations do not apply immediately: general provisions and electronic health record (EHR) interoperability requirements apply from March 2027, and secondary use provisions for most data categories from March 2029.

## Two Pillars

### Primary Use
Grants EU citizens new rights to access, download, and transmit their electronic health records across borders via the **MyHealth@EU** interoperability platform. Mandates EHR system interoperability and certification across all Member States, with technical specifications to be defined through implementing acts. Article 14 defines two priority categories of health data phased in on separate timelines for cross-border exchange (see Implementation Timeline).

### Secondary Use
Requires data holders to make health data available to researchers, innovators, and policymakers through national **Health Data Access Bodies (HDABs)** and the **HealthData@EU** federated infrastructure. Data in scope includes EHRs, medical imaging, lab results, genomic data, clinical trial data, registries, and claims data. Data holders may be compensated for making data available.

```mermaid
graph TD
  ehds([EHDS])
  ehds -->|primary use| mha([MyHealth@EU<br/>patient access])
  ehds -->|secondary use| hdab([national HDABs])
  hdab -->|federated via| hde([HealthData@EU])
  mha -.->|designated format| fhir([HL7 FHIR])
  hde -.->|recommended format| omop([OMOP CDM])
```
^ehds-two-pillars

*EHDS splits into two pillars, primary use for patient access and secondary use for researchers, each converging on a designated exchange format.*

## Implementation Timeline
The EHDS phases in its obligations over roughly a decade from entry into force.

| Date                             | Milestone                                                                                                                                                                                |
| -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 26 March 2025                    | Regulation enters into force                                                                                                                                                             |
| March 2026                       | Member States designate national Digital Health Authorities                                                                                                                              |
| March 2027                       | General provisions and EHR interoperability requirements apply, and the Commission adopts key implementing acts                                                                          |
| March 2029                       | Secondary use rules apply for most data categories (EHRs, registries, claims), and primary use priority category 1 becomes operational (patient summaries, ePrescriptions/eDispensations)  |
| March 2031                       | Secondary use extends to clinical trial and human genetic data, and primary use priority category 2 becomes operational (medical imaging and reports, lab results, discharge reports) |
| ~10 years after entry into force | HealthData@EU opens to third countries and international organisations                                                                                                                   |

## Key Bodies Established
The EHDS Board coordinates implementation across Member States, with two representatives per Member State, one responsible for primary use and one for secondary use. Each Member State must establish at least one Health Data Access Body (HDAB) to receive and process secondary use requests, grant or refuse access, maintain a national dataset catalogue, and operate or designate a secure processing environment (SPE) in which approved analyses are carried out. The HDAB is the single national gateway through which researchers, innovators, and public bodies apply for access to health data held by data holders in that country. In France, this body is referred to as the [[ORAD]] (Organisme Responsable de l'Accès aux Données de Santé), with the [[Health Data Hub]] as the primary candidate for designation given its existing role operating the national secure Datalab and managing access to the [[SNDS]]. Digital Health Authorities are responsible for national oversight of EHR system certification and EHDS implementation. At the infrastructure level, MyHealth@EU is the Commission-operated cross-border platform planned for primary use, and HealthData@EU is the decentralised federated infrastructure planned for secondary use, connecting national HDABs once member state implementation is complete.

## Standards and Interoperability
[[HL7 FHIR]] is the designated standard for EHR data exchange under the EHDS, with a European EHR exchange format to be defined through implementing acts. [[OMOP CDM]] is recommended by the [[TEHDAS]] joint action for secondary use data standardisation and is the de facto common data model being adopted across Member States for HealthData@EU, though it is not explicitly named in the Regulation text. [[SNOMED CT]] is a referenced clinical terminology for EHR content. The secondary use infrastructure is aligned with the [[FAIR Principles]].

## Clinical Trial Data
Clinical trial data relates to EHDS through three distinct layers, easily conflated. A trial's conduct and registration are governed entirely separately, under the EU Clinical Trials Regulation (536/2014) via [[CTIS]], and EHDS does not alter this. Sharing a completed trial's individual patient data (IPD) already has an established route through sponsor-run platforms such as [[VIVLI]] and the [[YODA Project]], operating on a voluntary, contractual basis. EHDS adds a third, regulatory route: from March 2031, clinical trial data becomes a designated EHDS secondary-use category, requiring data holders to make it available through national HDABs and HealthData@EU for purposes beyond the original trial. This route is mandatory rather than sponsor-discretionary, and applies alongside, not instead of, the existing voluntary platforms. See [[Clinical Trials]] for the standards and registries governing trial conduct and existing IPD-sharing infrastructure.

## Connections
- relatedTo: [[GDPR]] (EHDS special-category rules for health data supplement GDPR Article 9)
- relatedTo: [[CNIL]] (EHDS routes supervisory oversight through existing GDPR national authorities under Article 36)
- relatedTo: [[Health Data Hub]] (primary candidate for France's national Health Data Access Body under EHDS)
- relatedTo: [[ORAD]] (French designation for the national health data access body EHDS requires each Member State to establish)
- relatedTo: [[SNDS]] (key French health data asset in scope for EHDS secondary use framework)
- relatedTo: [[HL7 FHIR]] (designated standard for EHR data exchange under EHDS primary use pillar)
- relatedTo: [[TEHDAS]] (recommendations informed the EHDS regulation and continue to guide its technical implementation)
- relatedTo: [[OMOP CDM]] (TEHDAS joint action recommended OMOP CDM for HealthData@EU secondary use harmonisation)
- relatedTo: [[SNOMED CT]] (referenced clinical terminology for EHDS EHR content)
- relatedTo: [[VIVLI]] (EHDS secondary-use access for clinical trial data operates alongside VIVLI's existing voluntary IPD-sharing platform)
- relatedTo: [[YODA Project]] (EHDS secondary-use access for clinical trial data operates alongside YODA's existing voluntary IPD-sharing platform)

## Resources
- https://health.ec.europa.eu/ehealth-digital-health-and-care/european-health-data-space-regulation-ehds_en
- https://eur-lex.europa.eu/eli/reg/2025/327/oj (Official Journal text, see Article 14 for the two priority categories of health data)
- https://www.european-health-data-space.com
