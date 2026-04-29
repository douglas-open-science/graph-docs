---
dg-publish: false
publish: false
---

# TODO

## How to work on a node

See `_templates/README.md` for the full editing workflow, pre-edit gate, link discipline rules, and accuracy standards. In brief:

1. Read `_templates/README.md` — load the pre-edit gate into working memory
2. Read the node
3. Identify claims needing verification (regulatory status, figures, governance relationships)
4. Search primary sources
5. Draft edits and run through the pre-edit gate before submitting
6. Add `verified: true` to frontmatter; ensure primary sources are in `## Resources`

## New nodes to create
- [x] VRS (GA4GH Variant Representation Specification) — Standards
- [x] ICD-O-3 (International Classification of Diseases for Oncology, 3rd edition) — Standards
- [x] ClinGen (Clinical Genome Resource) — Governance
- [x] Neurosynth — Platforms
- [x] CELLxGENE — Platforms
- [x] ClinVar — node already existed; expanded with VRS reference and ClinGen wikilink
- [ ] gnomAD — deferred: better handled as plain-text reference in existing nodes
- [ ] INSDC — deferred: thin governance agreement; covered in ENA, DDBJ, NCBI GEO prose
- [ ] Cohort360 — deferred: satellite of EDS AP-HP; add as alias there instead

## Style pass pending
All 19 nodes completed ✅
- [x] Brain-CODE.md
- [x] CleanWEB.md
- [x] EBRAINS.md
- [x] EDS AP-HP.md
- [x] EGA.md
- [x] EVA.md
- [x] DDBJ.md
- [x] dbGaP.md
- [x] NIF.md
- [x] Neurobagel.md
- [x] OpenAIRE.md
- [x] OPIDoR.md
- [x] ORCID.md
- [x] OSF.md
- [x] Preprint Servers.md
- [x] RDMkit.md
- [x] REDCap.md
- [x] Software Heritage.md
- [x] Synapse AMP-AD.md

- conside rermoving ## Integration in the Data Ecosystem in LOINC, per link  requirements
- In SAM-BAM-CRAM node: "Controlled-access human genomic data is typically submitted to repositories such as EGA and dbGaP as BAM or CRAM files." But what about open access submissions?  Is it different? 
- Consider adding a SRA platform node
## Completed work

- **Tier 4 link discipline audit** — all 192 nodes across Standards, Platforms, Governance, and Actors audited and cleaned. Completed April 2026.
- **MOC restructure** — FAIR Principles framed as technical backbone; implementation table removed in favour of structural axes; style pass (em-dashes, bullets, bold).
- **README link discipline additions** — directionality principle, contextual user antipattern, taxonomy table note, ICM-centrism cross-reference.
- **`sources:` field removed** — all 192 nodes stripped. Resources section is now the single record of primary sources. README and Checklist updated.
- **`verified: true` pass** — all 192 nodes now carry `verified: true`. Incidental fixes: HL7 FHIR founding year corrected (2014), openEHR/openMINDS/RxNorm bold prose removed, NIDM malformed DOI corrected, Phenopackets and REMBI orphan sections removed.

