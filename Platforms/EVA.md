---
name: European Variation Archive
aliases:
  - EVA
website: https://www.ebi.ac.uk/eva/
type: repository
scope: european
domain:
  - genomics
status: active
founded: 2013
parent_org: EMBL-EBI
sources:
  - https://www.ebi.ac.uk/eva/
verified: true
dg-publish: true
---

# EVA — European Variation Archive

## Overview
The European Variation Archive (EVA) is an open-access repository for all types of genetic variant data from all species, operated by [[EMBL]]-EBI. Unlike [[EGA]], which stores controlled-access individual-level genomic data, EVA stores variant-level data, meaning the aggregated, anonymised catalogue of genetic variants identified in studies, which can be shared without privacy restrictions. EVA is the primary European archive for variant submissions and is part of an international network alongside NCBI's dbSNP (short variants) and dbVar (structural variants), exchanging data to provide global coverage.

## What EVA Stores
EVA accepts variant data across multiple categories. **Short variants** (SNPs and indels) are stored in [[VCF]] format and cover single nucleotide polymorphisms and small insertions/deletions. **Structural variants** include copy number variants (CNVs), inversions, and translocations. **Somatic variants** come from cancer and disease studies. **Clinical variants** carry clinical significance annotations cross-referenced to [[ClinVar]]. Species coverage is broad, with human data as the primary focus alongside model organisms, livestock, and plants.

## Relationship to dbSNP and ClinVar
EVA, dbSNP (NCBI), and [[ClinVar]] together form the international variant data ecosystem. EVA is the European submission point for open-access variant data of all types. dbSNP (NCBI) is the US counterpart, assigning rs# identifiers to short variants. [[ClinVar]] (NCBI) provides clinical interpretation of variants and pathogenicity classifications. EVA and dbSNP exchange data via the INSDC framework, and EVA cross-references [[ClinVar]] for variants with clinical significance.

## Neuroscience Relevance
EVA is a deposition target for variant data from neurogenomics studies (required for journal publication compliance), an access point for variant data from European neurological disease studies, and part of the [[GA4GH]] Beacon network — EVA datasets are discoverable via Beacon API queries.

## Connections
- Operated by: [[EMBL]]-EBI
- Part of: [[ELIXIR]] data services
- International partners: dbSNP (NCBI), [[DDBJ]] (INSDC network)
- Format: [[VCF]] (primary submission format)
- Standards: [[GA4GH]] (Beacon API for variant discovery)
- Controlled-access complement: [[EGA]] (individual-level data)

## Resources
- https://www.ebi.ac.uk/eva/
- https://www.ebi.ac.uk/eva/webservices/eva/swagger-ui.html (REST API)
