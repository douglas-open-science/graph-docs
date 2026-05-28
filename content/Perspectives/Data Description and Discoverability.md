---
hideInGraph: true
tags:
  - type/perspective
  - domain/multimodal

---

# Data Description and Discoverability

The [[FAIR Principles]] define findability, accessibility, interoperability, and reusability as the core requirements for research data. Meeting them in practice depends on three layers of infrastructure: metadata standards that make data interpretable, persistent identifiers that make outputs citable and reliably locatable, and registries that make the landscape of standards and repositories itself discoverable.

## Metadata standards

Consistent description begins with [[Dublin Core]], a 15-element metadata vocabulary covering title, creator, date, format, identifier, and related fields, which serves as a base layer across repositories and digital libraries. [[DCAT]] (Data Catalog Vocabulary) extends Dublin Core to describe datasets and catalogues in a machine-readable, cross-system format, enabling federated discovery: a dataset described with DCAT in [[Recherche Data Gouv]] is automatically findable via the [[EOSC]] portal without any additional registration. DCAT-AP, the European Application Profile of DCAT, is the mandated form for all EU public sector data portals.

For study-level description, [[OBI]] (Ontology for Biomedical Investigations) provides formal terms covering the full lifecycle of a biomedical experiment: study design, protocols, instruments, assays, and data collection methods. [[UBERON]] provides a cross-species anatomy ontology for brain region annotation, used across [[EBRAINS]], [[NWB]], and the [[Allen Institute for Brain Science]] to enable search by anatomical location independent of species-specific naming conventions.

The provenance layer, which records how data was produced and by which pipeline, is covered in the Reproducibility and Provenance perspective, centred on [[PROV-O]] and [[NIDM]].

## Persistent identifiers

Four identifier schemes cover the main actors and outputs of research. [[ORCID]] provides stable identifiers for individual researchers, linking outputs to their producers across repositories, funders, and publishers. [[ROR]] (Research Organization Registry) provides stable identifiers for research organisations, enabling reliable and machine-readable affiliation metadata. [[RRID]] (Research Resource Identifiers), maintained by the [[NIF]] (Neuroscience Information Framework), assign unique identifiers to tools, databases, antibodies, cell lines, and service platforms, enabling unambiguous citation of specific resources in methods sections. RRIDs are mandated by hundreds of journals as of 2024, including Nature, Science, Cell, and eLife. [[DataCite]] is the international DOI registration agency for research data and software, with the DataCite Metadata Schema defining how datasets and code deposits are described when a DOI is minted.

## Registries

Three registries index different layers of the FAIR infrastructure landscape. [[FAIRsharing]] provides curated, interlinked descriptions of data standards, repositories, and data policies from journals and funders, making the infrastructure landscape navigable and cross-referenced. It is an ELIXIR Recommended Interoperability Resource, integrated with data management planning tools. [[re3data]] indexes over 3,000 repositories across all research disciplines as of 2024, with filterable metadata covering subject area, access conditions, persistent identifier support, and certification status. [[OpenAIRE]] operates the OpenAIRE Research Graph, an open knowledge graph covering approximately 217 million publications and 98 million research data objects from over 160,000 sources as of 2025, all linked to funding information and ORCID identifiers. OpenAIRE also monitors Horizon Europe open access compliance and operates [[Zenodo]] as its flagship general-purpose repository.

## Generalist repositories

When no domain-specific or institutional repository is available, [[Zenodo]] and [[Figshare]] are the standard deposit destinations. Both accept any file type, assign DOIs through [[DataCite]], and are widely accepted by journal data availability policies. Zenodo is operated by [[OpenAIRE]] and CERN and is the recommended deposit destination for EU-funded projects lacking a domain repository.
