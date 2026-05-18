---
hideInGraph: true
tags:
  - type/perspective
  - domain/multimodal

---

# Data Description and Discoverability

## Experiment-level description

Making data FAIR requires description at two levels: the experiment and the repository. [[OBI]] provides a formal vocabulary for study design and protocols. [[NIDM]] represents the full neuroimaging research workflow as a machine-readable provenance graph built on [[PROV-O]]. [[UBERON]] provides cross-species anatomical annotation used across repositories and standards for brain region labelling.

## Repository and infrastructure

[[DCAT]] is the W3C catalogue vocabulary underpinning dataset discoverability across [[EOSC]] and [[Recherche Data Gouv]]. [[Dublin Core]] provides a widely adopted base metadata layer across repositories. Persistent identifiers complete the picture. [[ROR]] identifies research organisations, [[ORCID]] identifies researchers, and [[RRID]] identifies tools and research resources. [[DataCite]] assigns DOIs to datasets and software, with the DataCite Metadata Schema defining how those objects are described. [[Zenodo]] and [[Figshare]] are widely used generalist repositories built on this infrastructure, each accepting any file type and assigning DOIs to any research output. When no disciplinary or institutional repository is specified, [[re3data]] is a widely used registry for identifying an appropriate one: it indexes over 3,000 repositories across all disciplines with filterable metadata covering subject, access conditions, persistent identifiers, and licences.
