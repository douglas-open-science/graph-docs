---
name: FAIR Principles
aliases:
  - FAIR
  - Findable Accessible Interoperable Reusable
website: https://www.go-fair.org/fair-principles/
type: framework
scope: international
domain:
  - multimodal
status: active
founded: 2016
icon: https://www.go-fair.org/wp-content/uploads/2019/01/GO_FAIR_favicon.png
dg-publish: true
---

# FAIR Principles

## Overview
The FAIR Principles are 15 guiding principles for scientific data management and stewardship, published in 2016 by Wilkinson et al. in *Scientific Data* (DOI:10.1038/sdata.2016.18). FAIR stands for **Findable, Accessible, Interoperable, Reusable**. They are not a standard or a certification — they are a set of aspirational properties that data and metadata should have to maximise their value for both humans and machines. The principles emerged from a Lorentz Center workshop in January 2014 and were refined through the FORCE11 community before formal publication. They are now required by most major funders worldwide including the EU (Horizon Europe, [[EOSC]]) and France ([[ANR Open Science Policy]], [[Ouvrir la Science]]), and the [[EHDS]] secondary use infrastructure is aligned with them.

## The 15 Principles

### Findable
- **F1** — Data and metadata are assigned a globally unique and persistent identifier
- **F2** — Data are described with rich metadata
- **F3** — Metadata clearly and explicitly include the identifier of the data they describe
- **F4** — Data and metadata are registered or indexed in a searchable resource

### Accessible
- **A1** — Data and metadata are retrievable by their identifier using a standardised
  communications protocol; the protocol is open, free, and universally implementable
- **A1.1** — The protocol allows for an authentication and authorisation procedure
  where necessary
- **A1.2** — The protocol allows for access to metadata even when data are no longer available
- **A2** — Metadata are accessible even when the data are no longer available

### Interoperable
- **I1** — Data and metadata use a formal, accessible, shared, and broadly applicable
  language for knowledge representation
- **I2** — Data and metadata use vocabularies that follow FAIR principles
- **I3** — Data and metadata include qualified references to other data and metadata

### Reusable
- **R1** — Data and metadata are richly described with a plurality of accurate and
  relevant attributes
- **R1.1** — Data and metadata are released with a clear and accessible data usage licence
- **R1.2** — Data and metadata are associated with detailed provenance
- **R1.3** — Data and metadata meet domain-relevant community standards

## Key Distinction: Principles vs Implementation
FAIR principles are **aspirational** — they describe what data *should* be, not
how to achieve it. The actual implementation happens through specific standards
and infrastructures. This distinction matters for the vault:

| Domain | What implements FAIR in practice |
|---|---|
| Neuroimaging | [[BIDS]], [[NIfTI]], [[OpenNeuro]], [[EBRAINS]] |
| Neurophysiology | [[NWB]], [[DANDI Archive]] |
| Microscopy | [[OME File Formats]], [[OMERO]] via [[OME]], [[REMBI]] metadata |
| Genomics | [[VCF]], [[GA4GH]], [[Phenopackets]] |
| Clinical / EHR | [[OMOP CDM]], [[HL7 FHIR]], [[Health Data Hub]] |
| Clinical coding | [[SNOMED CT]], [[LOINC]], [[ICD-10]], [[CCAM]], [[MedDRA]] |
| Disease ontology | [[MONDO]], [[ORDO]], [[HPO]] |
| Brain annotation | [[UBERON]], [[openMINDS]], [[Cognitive Atlas]], [[HED]] |
| Provenance | [[PROV-O]], [[NIDM]] |
| Data catalogues | [[DCAT]], [[Dublin Core]] |
| French research data | [[Recherche Data Gouv]], [[OPIDoR]] |
| European infrastructure | [[EOSC]], [[ELIXIR]], [[OpenAIRE]] |

## Created By
The FAIR Principles were co-authored by a diverse group of stakeholders from academia, industry, funding agencies, and publishers, convened at a Lorentz Center workshop in Leiden in January 2014. The first draft was published on the FORCE11 community website and refined over almost two years before formal publication in 2016. [[RDA]] produced the FAIR Data Maturity Model (RDA WG output, 2020), providing a standardised framework for assessing FAIR compliance.

## Actively Promoted / Measured By
These bodies have FAIR as a core operational mandate — not just alignment:
- [[RDA]] — FAIR Data Maturity Model, working group outputs
- [[EOSC]] — mandates FAIR for all EU-funded research data
- [[INCF]] — FAIR neuroscience as explicit mission; FAIR-Checker tool
- [[ELIXIR]] — FAIR data services across European life science nodes
- [[IFB]] — FAIR-Checker tool; FAIR compliance support for French researchers
- [[Health Data Hub]] — FAIR data access infrastructure for French health data
- [[ANR Open Science Policy]] — mandates FAIR deposit for all funded projects
- [[OPIDoR]] — DMP tooling implementing FAIR requirements

## Resources
- https://www.go-fair.org/fair-principles/
- Wilkinson et al. (2016) *Nature Scientific Data* DOI:10.1038/sdata.2016.18
- https://www.rd-alliance.org/group/fair-data-maturity-model-wg (RDA Maturity Model)
- https://www.nature.com/articles/s41597-022-01710-x (FAIR assessment review, 2022)
