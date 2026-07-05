---
hideInGraph: true
tags:
  - type/perspective
  - domain/health
  - domain/clinical

---

# Health

Health data carries regulatory constraints that do not apply to most research data, because it consists of personal medical information whose misuse could harm individuals. It comes from different contexts, each with different consent frameworks, regulatory requirements, and applicable standards. Electronic health records, prescriptions, laboratory results, medical imaging, and administrative claims are generated during patient care to support care delivery. Using this data for research requires a separate legal basis and specific access mechanisms. Data collected under a formal research protocol, such as clinical trials and prospective cohort studies, instead involves explicit research consent and different regulatory frameworks (see [[Clinical Trials]]). This use of care-setting data for research is often called secondary use of health data, which [[EHDS]] specifically targets at the EU level.

## Data access

Health data generated in care settings cannot generally be published as open data, because re-identification risk persists even after standard anonymisation. Three access models are in common use.

- Fully anonymised data, such as brain atlas outputs and aggregate cohort statistics, can be deposited in open repositories. The [[Open Brain Consent]] framework provides pre-approved consent language enabling open neuroimaging data deposit within an established ethical framework.
- Data that cannot be fully anonymised is deposited in controlled-access repositories requiring ethics review and a data use agreement. [[EGA]] serves this role in Europe for genomic and clinical data. [[dbGaP]] and [[LONI IDA]] serve equivalent functions in the USA. In France the [[Health Data Hub]] and [[SNDS]] operate via CESREES ethical review and [[CNIL]] authorisation.
- For sensitive datasets that cannot leave their source institution, federated secure processing environments let analysis run in place. The [[Health Data Hub]] Datalab and [[EBRAINS]] secure access environments follow this model.

## Standards

Interoperability standards enable heterogeneous routine clinical data from different institutions to be integrated for observational research. [[OMOP CDM]] is a common data model specifically designed for secondary use of observational clinical data. It designates one or more Standard vocabularies per domain, including [[SNOMED CT]] for conditions, [[RxNorm]] for drugs, and [[LOINC]] for measurements. Existing vocabularies such as [[ICD-10]] or [[CCAM]] are mapped into these rather than used directly. [[OHDSI]] maintains OMOP CDM and its tooling ecosystem. [[BBMRI-ERIC]] promotes it for cross-biobank data standardisation. See [[OMOP CDM]] for the full set of domain-to-vocabulary mappings.

OMOP CDM is designed for routine care data rather than research-collected clinical trial data. [[CDISC]] governs that data instead. The FDA (Food and Drug Administration) has required CDISC since 2016, but only for trials feeding a formal marketing application: a new drug, biologics, or abbreviated new drug application (NDA, BLA, or ANDA). Most academic and investigator-initiated trials never result in such a submission. The [[EMA|European Medicines Agency]] has not mandated CDISC and instead runs a voluntary pilot programme. The [[OHDSI Clinical Trials Working Group]] is developing conventions for converting CDISC SDTM data into OMOP CDM, so trial data can be analysed alongside observational data using the same tooling.

[[HL7 FHIR]] is the API standard for EHR data exchange and the designated interface for primary care data under [[EHDS]]. [[SNOMED CT]] provides the clinical concept terminology underpinning both OMOP and FHIR implementations. It also serves a different purpose from [[ICD-10]]: SNOMED is a relational terminology whose concepts are defined by typed relationships, supporting detailed recording at the point of care. ICD-10 is a flat statistical classification with mutually exclusive codes, suited to counting and billing. The two are reconciled through a maintained map, so care recorded in SNOMED can be reduced to ICD codes for reporting.

For the European regulatory framework governing health data access and secondary use, see the [[Europe]] perspective. For French health data governance and [[CNIL]] oversight, see the [[France]] perspective. For research-collected clinical trial data standards, see [[Clinical Trials]]. For rare disease phenotyping standards, see [[Rare Disease and Phenotyping]].
