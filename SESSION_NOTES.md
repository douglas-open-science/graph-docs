ls ~/Library/Application\ Support/Claude/claude_desktop_config.json
# Session Notes — Vault Work Session 5
**Date:** 2026-05-20  
**Status at close:** clean, all open work recorded in TODO.md

---

## What was done this session

### Predicate vocabulary — Phase 6 completion

**Full REVIEW_PREDICATES.md audit** (~70 files fixed across two passes):
- Multi-target Connections lines split throughout the vault
- All parenthetical comments stripped from non-`relatedTo:` predicates
- Non-standard labels replaced with controlled vocabulary predicates
- Reverse-direction active predicates (`produces:`, `recommends:`, `recommends:`, `nationalNodeOf:` in authority nodes) removed and inverted
- `produces:` occurrences fully resolved: genuine cases inverted to `producedBy:` in target nodes; incorrect claims (CNIL, CNRS Open Science, Code de la Santé Publique, data.gouv.fr) replaced with `relatedTo:` with parenthetical annotations
- `phase7_predicates.sh` written and run (single-target label batch replacements)
- `phase6_review.sh` FORMAL variable updated: `produces` → `producedBy`, `recommends` → `recommendedBy`

**`relatedTo:` annotation pass** (all ~240 content nodes):
- Every `relatedTo:` line now carries a brief parenthetical specifying the nature of the relationship
- Rule formalised in CONTRIBUTING.md: parentheticals encouraged on `relatedTo:`, not needed on any other predicate
- Additional structural fixes caught during pass (multi-target lines, stray body-prose Connections format in Mount Sinai, residual non-standard labels)

**New predicates added to vocabulary:**
- `correspondsWith:` — symmetric, peer-level, jointly maintained formal concept-level correspondence document. Applied to ICD-10 ↔ SNOMED CT and ICD-11 ↔ SNOMED CT only. Rationale: avoids ambiguity of "mapping" (directional, hierarchical in SKOS); does not apply to integrative ontology relationships (MONDO incorporates ICD-10) or ETL/pipeline interoperability (HL7 FHIR ↔ OMOP CDM).
- `memberOf:` — formal consortium/alliance membership without structural containment. Based on schema.org `memberOf`. Applied to CURE-ND founding members: DZNE, Mission Lucidity, Paris Brain Institute, UK DRI.

**Existing predicate fixes (inconsistencies):**
- `endorsedBy: [[CNIL]]` in Health Data Hub and SNDS (consistent with EDS AP-HP)
- `endorsedBy: [[EHDS]]` in SNDS (SNDS is designated reference dataset)
- `implements: [[GDPR]]` in Open Brain Consent

**ESFRI cluster pattern** fixed across BBMRI-ERIC, ECRIN, EATRIS, Euro-BioImaging: `[[ESFRI]] cluster: [[...]]` removed; `isPartOf: [[ESFRI]]` added.

**IBiSA/INBS relationship clarified:** `Labels platforms within:` removed from IBiSA; `isPartOf: [[INBS]]` → `relatedTo: [[INBS]]`.

**`nationalNodeOf:` direction fixes:** NeurATRIS had `European parent: [[EATRIS]]` → `nationalNodeOf: [[EATRIS]]`; Euro-BioImaging had `nationalNodeOf: [[France BioImaging]]` (wrong direction) → removed.

### New content nodes

**Center for Open Neuroscience (CON)** — added `Actors/Center for Open Neuroscience.md`. `type/institute`, `domain/reproducibility`, `domain/multimodal`. Dartmouth College; led by Yaroslav Halchenko. Produces DataLad, co-leads DANDI Archive, maintains NeuroDebian. `producedBy: [[Center for Open Neuroscience]]` added to DataLad.md. Added to `_Actors.md`, Reproducibility and Provenance perspective, North America perspective. Glossary entries: `Center for Open Neuroscience`, `CON`.

**EMBER Archive** — already present in vault from earlier session. Confirmed present.

**Evaluated and closed:** NeuroFedora (Test 2 + Test 5 fail), Open Neuroscience Initiative textbook (publication, not entity), Alan Turing Institute (no neuroscience-specific data infrastructure; Turing Way connection ended June 2025).

### Structural fixes

**`#MOC` vs `#type/MOC`** — standardised across all six MOC files. Removed flat `type: MOC` frontmatter key and bare `tags: MOC`. Standard is now `tags: [type/MOC]` only, consistent with all other type tags. `_Perspectives.md` was already correct. `type/MOC` added to `index.md` tag table and CONTRIBUTING.md.

**`type/MOC` documented** in CONTRIBUTING.md (Structural section, type system table, and tag reference table in Frontmatter Field Reference).

### Build fix

**Selected node colour** (`graph.inline.ts`) — current-page node no longer uses `--secondary` as fill (which overrode its category colour). Now uses type-based fill like all other nodes. A 2px `--secondary` stroke ring provides "you are here" affordance. Block comments added to both changed sections. QUARTZ.md modification 3 updated with full rationale including the design principle (fill = category, stroke = current page).

---

## Open items at close (see TODO.md for full detail)

### Content
- IDOR — deferred pending re-evaluation conditions
- BIII — conditional hold pending ELIXIR membership confirmation
- Sorbonne University open science commitments — to verify
- ORAD — regulatory role under EHDS to verify and expand
- Science Europe DMP guide — inline text vs separate node decision pending
- bio.tools — `verified: false`; primary-source check needed
- Several nodes with unverified claims (see TODO Content — verification)

### Predicate vocabulary
- `phase6_review.sh` FORMAL variable — needs `correspondsWith|memberOf` added manually (scripts are local, not in vault)
- Forward-direction completeness — `Required by:` removals need `accepts:`/`requires:` in depending nodes

### Structural
- `multimodal` domain audit — ~40 nodes; deferred pending design decision
- Global South.md — expand as nodes added
- SubMOC tag links — custom Quartz component needed

---

## Key files modified this session

### Vault content
- `content/Standards/ICD-10.md` — `correspondsWith: [[SNOMED CT]]`
- `content/Standards/ICD-11.md` — `correspondsWith: [[SNOMED CT]]`
- `content/Standards/SNOMED CT.md` — `correspondsWith: [[ICD-10]]`, `correspondsWith: [[ICD-11]]`
- `content/Standards/Open Brain Consent.md` — `implements: [[GDPR]]`
- `content/Resources/Health Data Hub.md` — `endorsedBy: [[CNIL]]`
- `content/Resources/SNDS.md` — `endorsedBy: [[CNIL]]`, `endorsedBy: [[EHDS]]`
- `content/Actors/DZNE.md`, `Mission Lucidity.md`, `Paris Brain Institute.md`, `UK DRI.md` — `memberOf: [[CURE-ND]]`
- `content/Actors/Center for Open Neuroscience.md` — new node
- `content/Resources/DataLad.md` — `producedBy: [[Center for Open Neuroscience]]`
- `content/Actors/_Actors.md` — CON entry added
- `content/Perspectives/Reproducibility and Provenance.md` — CON paragraph added
- `content/Perspectives/North America.md` — CON section added
- `content/Glossary.md` — CON and EMBER entries; `type/MOC` tag standardisation; `correspondsWith` and `memberOf` predicates visible in vocabulary list
- `content/index.md` — `type/MOC` tag table entry added; MOC tag standardised
- `content/_templates/node-template.md` — Connections example updated
- `content/Actors/_Actors.md`, `Governance/_Governance.md`, `Resources/_Resources.md`, `Standards/_Standards.md`, `Perspectives/_Perspectives.md` — MOC tag standardised
- ~100 other content nodes — `relatedTo:` annotations, multi-target splits, label fixes

### Configuration / documentation
- `CONTRIBUTING.md` — `relatedTo:` parenthetical rule; `type/MOC` definition; `correspondsWith:` and `memberOf:` predicate entries; full vocabulary list updated
- `QUARTZ.md` — graph modification 3 updated; upgrade notes updated; `type/MOC` tag in layout notes
- `quartz/components/scripts/graph.inline.ts` — selected node colour fix
- `TODO.md` — all items updated

---

## Notes for next session

The vault is in a clean, consistent state. The most valuable next work:

1. **`multimodal` domain audit** — the highest-impact content quality item. ~40 nodes use `domain/multimodal` as a catch-all where specific domain tags would be more informative.
2. **Forward-direction completeness** — checking that predicates removed from authority nodes (e.g. old `Required by:`, `Endorses:`) are now expressed as passive predicates in the target nodes.
3. **Verification passes** — bio.tools, G-Node, Public-nEUro, ORAD all have outstanding primary-source checks.
4. **BIII evaluation** — confirm ELIXIR membership from primary source, then add node.
5. **phase6_review.sh** — add `correspondsWith|memberOf` to the FORMAL variable to avoid false positives on next audit run.
