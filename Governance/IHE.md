---
name: Integrating the Healthcare Enterprise
aliases:
  - IHE
website: https://www.ihe.net
type: working-group
scope: international
domain:
  - clinical
  - health
status: active
founded: 1998
parent_org: HIMSS / RSNA (founding sponsors; now independent)
tags:
sources:
  - https://www.ihe.net
  - https://www.ihe-europe.net
verified: true
dg-publish: true
---

# IHE — Integrating the Healthcare Enterprise

## Overview
IHE is an international initiative that produces implementation specifications called integration profiles, which define precisely how health IT standards such as [[HL7 FHIR]], [[DICOM]], and [[SNOMED CT]] should be applied together to solve specific clinical interoperability problems. Founded in 1998 as a collaboration between HIMSS and the Radiological Society of North America (RSNA) and now governed as an independent international organisation, IHE has expanded from radiology into laboratory, pathology, pharmacy, patient identity, document sharing, and IT infrastructure, with national deployment initiatives active across Europe, North America, Asia, and Australia. Where standards bodies define the vocabulary and syntax, IHE defines the choreography: which transactions occur in which order, which actors send and receive them, and which options are required versus voluntary.

## Integration Profiles

IHE profiles are grouped into domain-specific technical frameworks. Key frameworks relevant to this graph include:

- **IHE ITI (IT Infrastructure)** — foundational profiles for patient identity management (PIX/PDQ), cross-enterprise document sharing (XDS, XDR, XDM), audit logging (ATNA), and the FHIR-based Mobile access to Health Documents (MHD) profile used in [[EHDS]] implementation contexts
- **IHE RAD (Radiology)** — profiles governing [[DICOM]] workflow, scheduled imaging, results distribution and structured reporting; foundational to PACS and RIS integration at [[CENIR]] and [[AP-HP]]
- **IHE LAB (Laboratory)** — profiles for laboratory order and result exchange; relevant to [[LOINC]]-coded result reporting
- **IHE PCC (Patient Care Coordination)** — clinical document profiles including the International Patient Summary (IPS), which is mandated under [[EHDS]]
- **IHE QRPH (Quality, Research and Public Health)** — profiles supporting clinical research, registries and public health reporting; relevant to [[CDISC]] and [[OMOP CDM]] integration contexts

## Relationship to HL7 FHIR and DICOM

IHE does not compete with [[HL7 FHIR]] or [[DICOM]] but sits on top of them, specifying how implementations must use these standards to achieve confirmed interoperability. The Connectathon testing events — held annually in Europe and North America — allow vendors and institutions to validate implementations against IHE profiles in a structured environment. Software that passes Connectathon testing receives an IHE Integration Statement, which is increasingly required in public procurement.

## IHE Europe and IHE France

IHE Europe coordinates national deployment activities across the continent and contributes European requirements into the global profile development process. IHE France operates under [[ANS]] oversight and is the primary vehicle through which [[HL7 FHIR]] French profiles and [[SNOMED CT]] national release adaptations are aligned with IHE integration profiles in the French health IT ecosystem. [[AP-HP]] deployments of document sharing and patient identity infrastructure are IHE-profiled.

## Relevance to EHDS

The [[EHDS]] regulation (EU 2025/327) mandates [[HL7 FHIR]] for EHR exchange but does not specify which IHE profiles to use. The European Commission's eHealth Network and [[ANS]] are actively working with IHE Europe to identify the required profile set, making IHE the de facto implementation specification layer for EHDS technical compliance.

## Connections

- Builds on: [[HL7 FHIR]], [[DICOM]], [[SNOMED CT]], [[LOINC]]
- Relevant to: [[EHDS]], [[ANS]], [[AP-HP]], [[ECRIN]], [[Health Data Hub]]
- Complements: [[CDISC]] (research data), [[OMOP CDM]] (observational research)
- Testing mechanism: IHE Connectathon (Europe, North America)
- National node: IHE France (coordinated via [[ANS]])

## Resources

- https://www.ihe.net
- https://www.ihe-europe.net
- IHE Technical Frameworks: https://www.ihe.net/resources/technical_frameworks/