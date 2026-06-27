---
name: W3C PROV Ontology
aliases:
  - PROV-O
  - PROV
  - W3C Provenance Ontology
website: https://www.w3.org/TR/prov-o/
status: active
founded: 2013
parent_org: W3C (World Wide Web Consortium)
verified: true
last_reviewed: 2026-06-27
tags:
  - type/datamodel
  - type/ontology
  - domain/reproducibility

---

# PROV-O — W3C Provenance Ontology

## Overview
PROV-O is a standard ontology (a shared, formally defined vocabulary) from the World Wide Web Consortium (W3C) for representing provenance, meaning the documented history of how a piece of data was created, by whom, using what process, and from which inputs. Published as a W3C Recommendation in 2013, it provides a minimal vocabulary for recording data lineage in a machine-readable, interoperable way. PROV-O is the formal foundation on which [[NIDM]] (Neuroimaging Data Model) is built: NIDM extends PROV-O with neuroscience-specific terms to track the full computational history of a neuroimaging analysis.

## Core Model
Three fundamental classes:

| Class | Description | Example |
|---|---|---|
| `prov:Entity` | A piece of data or a thing | An fMRI dataset, a statistical map |
| `prov:Activity` | A process that used or generated entities | An fMRI preprocessing pipeline |
| `prov:Agent` | A person, software, or organisation responsible | A researcher, FSL software |

Key relationships: `wasGeneratedBy`, `used`, `wasAttributedTo`, `wasDerivedFrom`, `wasAssociatedWith`

## Connections
- relatedTo: [[DCAT]] (DCAT v2 and v3 explicitly import and use PROV-O terms such as `prov:wasUsedBy` and `prov:hadPrimarySource` for describing dataset provenance and processing history)
- relatedTo: [[FAIR Principles]] (PROV-O is a primary enabling technology for FAIR principle R1.2, which requires data to be associated with detailed provenance)
- relatedTo: [[Dublin Core]] (PROV-O and Dublin Core are complementary RDF vocabularies frequently used together in research metadata stacks; DC describes what a resource is, PROV-O describes how it came to exist)

## Resources
- https://www.w3.org/TR/prov-o/
- https://www.w3.org/TR/prov-primer/ (accessible introduction)
- http://nidm.nidash.org (NIDM, built on PROV-O)
