---
name: Variation Representation Specification
aliases:
  - VRS
  - GA4GH VRS
website: https://vrs.ga4gh.org
type: standard
scope: international
domain:
  - genomics
status: active
founded: 2019
parent_org: GA4GH (Genomic Knowledge Standards Work Stream)
verified: true
dg-publish: true
---

# VRS — GA4GH Variation Representation Specification

## Overview
The GA4GH Variation Representation Specification (VRS, pronounced "verse") is a computational standard for the precise, unambiguous representation of genomic variation. Developed by the GA4GH Genomic Knowledge Standards (GKS) Work Stream and first released in 2019 (v1.0), it provides a computable "language" for variation that enables federated, interoperable exchange of variant information across diverse genomic resources. VRS v2.0 was approved as a GA4GH product in 2024, adding structural variation support, compact ambiguous variant representation, metadata integration, and extensibility mechanisms.

VRS addresses a fundamental limitation of human-readable variant nomenclatures such as HGVS: the same variant can be described in multiple equally valid ways depending on the genome build, transcript, and notation convention used. VRS resolves this by creating globally unique, content-addressed identifiers computed from the variant's intrinsic content rather than from system-specific record IDs.

## Key Concepts

VRS defines a set of variation types including alleles (precise sequence substitutions), haplotypes (co-occurring alleles), copy number variants, and more complex structural rearrangements. Each VRS object is a "value object": its identity is entirely determined by its content. A globally unique VRS identifier (a GA4GH Compact URI, e.g. `ga4gh:VA.Abc123...`) is computed by serialising the object to canonical JSON, taking a SHA-512 digest, and encoding the first 24 bytes in base64url. This means the same variant described from two different systems produces the same identifier, enabling reliable deduplication across repositories.

## Relationship to VCF and HGVS

[[VCF]] encodes variants in a positional, reference-relative format designed for human readability and bioinformatics pipelines. HGVS provides human-readable nomenclature aligned to transcript or protein sequences. VRS complements both: it is more verbose than either but computationally precise, extensible to complex variation types, and uniquely identifiable across genome builds. [[Phenopackets]] v2.0 supports both VCF and VRS as variant representation formats, with VRS preferred for interoperable variant-phenotype exchange.

## Connections
- Governed by: [[GA4GH]] (GKS Work Stream)
- Complements: [[VCF]] (positional format), [[Phenopackets]] (variant-phenotype linking)
- Adopted by: [[ClinVar]] (VRS identifiers assigned to submitted variants)

## Resources
- https://vrs.ga4gh.org (specification)
- https://github.com/ga4gh/vrs
- https://www.ga4gh.org/product/variation-representation/ (GA4GH product page)
- https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8929418/ (Wagner et al. 2021, Cell Genomics)
- https://www.ga4gh.org/news_item/variation-representation-specification-vrs-v2-0-is-an-approved-ga4gh-product/ (VRS v2.0 approval announcement)
