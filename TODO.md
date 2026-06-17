# TODO — Open Neuroscience Graph

## Overview of this file

This file tracks vault maintenance and growth. It has four working sections plus a log:

- **Active** — items that are actionable now (no unmet precondition). Work these first.
- **Deferred** — decisions consciously parked behind a trigger. Each says what condition would reopen it. Split into *node candidates*, *declined entities*, *perspective triggers*, and *open policy questions*.
- **Intake** — unprocessed external source material (audits, landscape documents) with candidates not yet triaged to a conclusion.
- **Completed** — dated log of finished work.

**Status labels** (used instead of bare checkboxes so state is unambiguous):
- **TODO** — actionable, not yet done.
- **DEFERRED** — parked behind a stated trigger.
- **DECLINED** — evaluated and will not be created unless a stated trigger is met.
- **DONE** — completed (with date); most DONE items live in the Completed log.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, empty Connections, and type mismatches.

### How to work on a node
1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory.
2. Read the node.
3. Identify claims needing verification (regulatory status, figures, governance relationships).
4. Search primary sources.
5. Draft edits and run through the pre-edit gate before submitting.
6. Add `verified: true` only if all information is verified from direct sources; ensure primary sources are in `## Resources`.

---

## South America Audit:

## Table of Contents

1. [Overview](#1-overview)
2. [Neuroscience-Specific Initiatives](#2-neuroscience-specific-initiatives)
   - 2.1 [Regional and Pan-Latin American](#21-regional-and-pan-latin-american)
   - 2.2 [Brazil](#22-brazil)
   - 2.3 [Chile](#23-chile)
   - 2.4 [Argentina](#24-argentina)
3. [Health Database & Data Sharing Infrastructures](#3-health-database--data-sharing-infrastructures)
   - 3.1 [Brazil](#31-brazil)
   - 3.2 [Chile](#32-chile)
   - 3.3 [Argentina](#33-argentina)
   - 3.4 [Colombia](#34-colombia)
   - 3.5 [Peru](#35-peru)
   - 3.6 [Uruguay](#36-uruguay)
4. [Regional Network Infrastructure](#4-regional-network-infrastructure)
5. [International Platforms Used by South American Researchers](#5-international-platforms-used-by-south-american-researchers)
6. [Key Challenges & Gaps](#6-key-challenges--gaps)
7. [Emerging Efforts (2020s)](#7-emerging-efforts-2020s)
8. [Recommended Access Points](#8-recommended-access-points)
9. [Audit Notes & Methodology](#9-audit-notes--methodology)

---

## 1. Overview

South America is home to a growing ecosystem of open neuroscience and health
data-sharing initiatives, concentrated primarily in **Brazil**, **Chile**, and
**Argentina**, with emerging activity in **Colombia**, **Peru**, and **Uruguay**.

Key characteristics of the regional landscape:

- **Brazil** hosts the most developed national health data infrastructure in the
  region, with multiple open federal databases and an interoperable EHR network
  (RNDS) under active deployment.
- **Chile** leads in open neuroimaging dataset publication through the
  **BrainLat** initiative, with datasets deposited on internationally recognized
  platforms such as OpenNeuro and Zenodo.
- **Argentina** has institutional open-access mandates through CONICET and
  growing participation in global neuroimaging consortia.
- Regional connectivity is facilitated by **RedCLARA** and national research
  networks, enabling cross-border data transfer for collaborative projects.

Despite this progress, significant **fragmentation**, **interoperability gaps**,
and **under-representation** in global neuroscience consortia remain critical
challenges for the region.

---

## 2. Neuroscience-Specific Initiatives

### 2.1 Regional and Pan-Latin American

#### BrainLat — Latin American Brain Health Institute

- **Location:** Universidad Adolfo Ibáñez, Santiago, Chile (pan-LATAM scope)
- **Focus:** Neurodegeneration, cognitive aging, multimodal neuroimaging,
  brain health equity
- **Data Access:** Open datasets published on OpenNeuro and Zenodo; includes
  EEG, fMRI, and cognitive data from Argentina, Brazil, Chile, Colombia,
  Mexico, and Peru
- **Website:** [brainlat.uai.cl](https://brainlat.uai.cl)
- **OpenNeuroscience Relevance:** ⭐ High — actively produces BIDS-compliant
  open datasets from underrepresented populations

#### ENIGMA — Latin America Working Group

- **Scope:** Regional working group within the ENIGMA consortium
- **Focus:** Neuroimaging genetics, psychiatric disorders, brain structure
  across the lifespan
- **Data Access:** Consortium-based; requires institutional membership
- **OpenNeuroscience Relevance:** ⭐ Medium — valuable for multi-site
  harmonization but access is gated

#### GBHI Atlantic Fellows — Latin America Node

- **Scope:** Global Brain Health Institute regional network
- **Focus:** Brain health equity, dementia prevention, community-engaged research
- **Data Access:** Network and collaborative access; outputs vary by project
- **OpenNeuroscience Relevance:** ⭐ Medium — advocacy and capacity-building
  value; limited direct open data outputs currently

---

### 2.2 Brazil

#### NeuroMat — Research, Innovation and Dissemination Center for Neuromathematics

- **Host:** Universidade de São Paulo (USP) / FAPESP
- **Focus:** Neuromathematics, stochastic models, neural data analysis,
  open software development
- **Data Access:** Open database with electrophysiology and behavioral datasets;
  open-source tooling
- **Repository:** [neuromat.numec.prp.usp.br](https://neuromat.numec.prp.usp.br)
- **Key Output:** NeuroMat Open Database (electrophysiology + behavioral data)
- **OpenNeuroscience Relevance:** ⭐⭐ High — explicit open science mandate,
  produces reusable datasets and tools

#### ABRAÇO — Brazilian Alzheimer's Consortium

- **Scope:** Multi-site national consortium
- **Focus:** Alzheimer's disease, neuroimaging, cognitive assessment, biomarkers
- **Data Access:** Consortium members; partial open access to aggregated data
- **OpenNeuroscience Relevance:** ⭐ Medium — large-scale data but access
  restrictions apply

#### InBraIN — National Institutes of Science and Technology in Neuroscience

- **Funder:** FAPESP / CNPq
- **Focus:** Multiple neuroscience nodes across Brazil covering systems
  neuroscience, neuropsychiatry, and computational neuroscience
- **Data Access:** Open-data mandates attached to FAPESP funding; institutional
  repositories
- **OpenNeuroscience Relevance:** ⭐ Medium — mandate exists but implementation
  varies by lab

#### ELSA-Brasil — Brazilian Longitudinal Study of Adult Health

- **Host:** Multi-institutional (Fiocruz, UFMG, USP, UFRGS, UFBA, UERJ)
- **Focus:** Cardiovascular, metabolic, and neurological health; cognitive aging
- **Cohort:** ~15,000 civil servants, ages 35–74 at baseline
- **Data Access:** Application-based; requires institutional collaboration
  agreement
- **OpenNeuroscience Relevance:** ⭐⭐ High — rich longitudinal neurological
  and cognitive data from a diverse Brazilian population

---

### 2.3 Chile

#### BrainLat Open Dataset

- **Host:** BrainLat / Universidad Adolfo Ibáñez
- **Format:** BIDS-compliant (EEG + fMRI)
- **Populations:** Neurodegenerative diseases (Alzheimer's, Parkinson's,
  behavioral variant FTD) and healthy controls from six Latin American countries
- **Repository:** OpenNeuro, Zenodo
- **OpenNeuroscience Relevance:** ⭐⭐⭐ Very High — flagship open neuroscience
  dataset from South America; FAIR-compliant

#### FONDECYT Neuroimaging Projects

- **Funder:** ANID (formerly CONICYT)
- **Focus:** Variable — includes cognitive neuroscience, clinical neuroimaging,
  psychiatric research
- **Data Access:** Open data mandates on FONDECYT grants; deposit increasingly
  required on national or international repositories
- **OpenNeuroscience Relevance:** ⭐ Medium — mandate growing but enforcement
  inconsistent

---

### 2.4 Argentina

#### CONICET Neuroscience Network

- **Host:** Consejo Nacional de Investigaciones Científicas y Técnicas
- **Focus:** Multiple neuroscience institutes (INCIHUSA, INECO, IHEM, others)
- **Data Access:** CONICET Digital institutional repository; open-access
  mandate for publications; data sharing policy under development
- **Repository:** [ri.conicet.gov.ar](https://ri.conicet.gov.ar)
- **OpenNeuroscience Relevance:** ⭐ Medium — open publication strong;
  open data culture still developing

#### INECO — Instituto de Neurología Cognitiva

- **Focus:** Cognitive neurology, neuropsychiatry, dementia, TBI
- **Data Access:** Research collaboration basis; some public datasets
- **OpenNeuroscience Relevance:** ⭐ Medium — clinical depth; limited open
  data output to date

---

## 3. Health Database & Data Sharing Infrastructures

### 3.1 Brazil

Brazil operates the most comprehensive open health data infrastructure in South
America, centered on the **SUS (Sistema Único de Saúde)** national health system.

| System | Operator | Type | Data Coverage | Access |
|--------|----------|------|---------------|--------|
| **DATASUS** | Ministry of Health | National health data portal and warehouse | Mortality, morbidity, hospital admissions, procedures, vaccines | Public; [datasus.saude.gov.br](https://datasus.saude.gov.br) |
| **OpenDataSUS** | Ministry of Health | Open data portal | All SUS databases in machine-readable formats | Public; [opendatasus.saude.gov.br](https://opendatasus.saude.gov.br) |
| **RNDS** | DATASUS / MoH | Interoperable EHR network (FHIR R4) | National — lab results, prescriptions, immunizations, encounters | Institutional credential required |
| **SIM** | DATASUS | Mortality records | All registered deaths from 1979 to present | Public download |
| **SINAN** | SVS / MoH | Disease notification system | All notifiable conditions | Public aggregates; microdata restricted |
| **SIH-SUS** | DATASUS | Hospital Information System | All SUS inpatient admissions | Public download |
| **SINASC** | DATASUS | Live birth records | National birth registry | Public download |
| **SIVEP-Gripe** | MoH | Respiratory virus surveillance | Influenza, COVID-19, SARS individual records | Public download |
| **ANS TabNet** | Agência Nacional de Saúde | Supplementary health | Private health insurance claims data | Public aggregates |
| **ELSA-Brasil** | Multi-institutional | Longitudinal cohort | ~15,000 adults; cardiovascular, metabolic, neurological | Application-based |
| **Plataforma Brasil** | CONEP / CNS | Research ethics and registry | Clinical trials, cohort approvals, research protocols | Public registry |
| **ARCA / Fiocruz** | Fiocruz | Institutional repository | Biomedical research data, publications | Public; [arca.fiocruz.br](https://arca.fiocruz.br) |
| **LAIS/UFRN** | UFRN | Health innovation platform | Regional and national health tech projects | Selective access |

> **Note for neuroscience researchers:** DATASUS SIH and SINAN contain
> neurological condition codes (ICD-10 Chapter VI: G00–G99) enabling
> population-level epidemiological studies of stroke, epilepsy, dementia,
> Parkinson's disease, and other conditions across Brazil.

---

### 3.2 Chile

| System | Operator | Type | Access |
|--------|----------|------|--------|
| **DEIS** | MINSAL | Mortality and morbidity statistics; hospital utilization | Public download; [deis.minsal.cl](http://deis.minsal.cl) |
| **FONASA Open Data** | FONASA | Public health insurance data; beneficiary and utilization statistics | Public |
| **GES/AUGE Registry** | MINSAL | Registry of guaranteed health condition (GES) care episodes including neurological conditions | Aggregates public |
| **MINSAL Plataforma de Datos** | MINSAL | Ministry open data portal | Public; datos.minsal.cl |
| **CASEN Health Module** | MDS / INE | National socioeconomic and health survey | Public microdata (anonymized) |

---

### 3.3 Argentina

| System | Operator | Type | Access |
|--------|----------|------|--------|
| **DEIS Argentina** | MoH | National mortality and morbidity statistics | Public; [deis.msal.gov.ar](http://www.deis.msal.gov.ar) |
| **SNVS 2.0** | INE / MoH | National health surveillance system | Public reports; restricted microdata |
| **SiNaBAN** | MoH | National registry of neurological and psychiatric diseases | Partial public access; registry under expansion |
| **CONICET Digital** | CONICET | Institutional open-access repository | Public; [ri.conicet.gov.ar](https://ri.conicet.gov.ar) |
| **datos.gob.ar** | Government | National open data portal (health sector) | Public; [datos.gob.ar](https://datos.gob.ar) |

> **Neuroscience note:** **SiNaBAN** is of particular interest as it specifically
> targets neurological and psychiatric disease registries. Access and completeness
> vary significantly by condition and province.

---

### 3.4 Colombia

| System | Operator | Type | Access |
|--------|----------|------|--------|
| **SIVIGILA** | INS (Instituto Nacional de Salud) | Public health surveillance | Public reports; [ins.gov.co](https://www.ins.gov.co) |
| **SISPRO** | MinSalud | Integrated health system information platform | Public aggregates; [sispro.gov.co](http://www.sispro.gov.co) |
| **BDUA** | ADRES | Health insurance beneficiary database | Restricted institutional access |
| **datos.gov.co** | Government | National open data portal (health sector) | Public; [datos.gov.co](https://www.datos.gov.co) |

---

### 3.5 Peru

| System | Operator | Type | Access |
|--------|----------|------|--------|
| **HIS-MINSA** | MINSA | Health Information System — outpatient and inpatient records | Aggregates public |
| **NOTI-SP** | CDC Peru / MINSA | Disease notification system | Public reports |
| **datos.gob.pe** | PCM | National open government data portal | Public; [datosabiertos.gob.pe](https://www.datosabiertos.gob.pe) |

---

### 3.6 Uruguay

| System | Operator | Type | Access |
|--------|----------|------|--------|
| **MSP / BPS Records** | MSP + BPS | National health and social security records; national EHR integration ongoing | Restricted research access |
| **CURE-UDELAR Neuroscience** | Universidad de la República | Neuroscience research lab data | Collaborative |
| **datos.gub.uy** | Government | National open data portal | Public; [datos.gub.uy](https://datos.gub.uy) |

---

## 4. Regional Network Infrastructure

The following infrastructure enables large-scale data transfer, repository
interoperability, and cross-border research collaboration across South America.

| Infrastructure | Scope | Role | Relevance to Open Neuroscience |
|---------------|-------|------|-------------------------------|
| **RedCLARA** | Pan-Latin American | High-speed research & education network connecting 19 national NRENs | Enables large neuroimaging file transfer between institutions |
| **LA Referencia** | 10+ countries | Federated open-access network for scientific outputs | Harvests institutional repositories; neuroscience publications indexed |
| **RNP** | Brazil | Rede Nacional de Ensino e Pesquisa — cloud, storage, HPC, connectivity | Hosts Brazilian research data infrastructure; supports NeuroMat |
| **REUNA** | Chile | National research and education network | Connects Chilean universities; supports BrainLat data operations |
| **PAHO BIREME** | Regional (PAHO/WHO) | Latin American & Caribbean Center on Health Sciences Information | Scientific health information portal; metadata aggregation |
| **SciELO** | Regional | Open-access journal platform | Hosts data articles and supplementary datasets from SA neuroscience |
| **INNOVA Fiocruz** | Brazil | Health technology and data platform | Research data management; biomedical innovation infrastructure |

---

## 5. International Platforms Used by South American Researchers

South American neuroscience teams actively deposit data on and access data from
the following international platforms:

| Platform | URL | South American Usage |
|----------|-----|---------------------|
| **OpenNeuro** | [openneuro.org](https://openneuro.org) | BrainLat datasets; BIDS neuroimaging from Chile, Brazil, Argentina |
| **Zenodo** | [zenodo.org](https://zenodo.org) | Widely used for dataset + code publication; CERN-hosted |
| **OSF** | [osf.io](https://osf.io) | Preregistrations, protocols, and datasets from Brazilian, Chilean, Argentine researchers |
| **PhysioNet** | [physionet.org](https://physionet.org) | Some South American physiological and clinical time-series datasets |
| **NIMH Data Archive** | [nda.nih.gov](https://nda.nih.gov) | Limited but growing SA participation |
| **INDI / FCP** | [fcon_1000.projects.nitrc.org](http://fcon_1000.projects.nitrc.org) | A few SA sites in International Neuroimaging Data-sharing Initiative |
| **OSB** | [opensourcebrain.org](https://opensourcebrain.org) | Computational model sharing; some SA contributor labs |

---

## 6. Key Challenges & Gaps

### 6.1 Infrastructure and Interoperability

- **Fragmentation** between national health systems limits cross-border data
  linkage and multi-country neuroscience studies
- **Uneven technical capacity**: Brazil and Chile have substantially more
  developed data infrastructure than Bolivia, Paraguay, Ecuador, and Venezuela
- **Limited FHIR/HL7 adoption** outside Brazil's RNDS rollout; most systems
  use proprietary or legacy data standards

### 6.2 Open Science Culture and Policy

- **Inconsistent open-data mandates** across funders (FAPESP leads; others lag)
- **Limited enforcement** of data management plans even where mandates exist
- **FAIR data practices** (Findable, Accessible, Interoperable, Reusable) not
  yet systematically evaluated or enforced in the region
- **Publication-centric incentives** still dominate; data sharing not rewarded
  in most national academic evaluation systems

### 6.3 Neuroscience-Specific Gaps

- **No South American equivalent** of ADNI, UK Biobank, or HCP in scale or
  scope
- **Under-representation** of South American populations in major global
  neuroimaging consortia (ENIGMA, ABCD, UKBB)
- **Neuroimaging repositories** remain underdeveloped relative to North America
  and Europe
- **Limited standardization** of phenotypic and clinical metadata across sites
- **Indigenous and Afro-descendant populations** systematically excluded from
  most neuroimaging studies — a significant scientific and equity gap

### 6.4 Data Governance and Ethics

- **LGPD (Brazil's General Data Protection Law, 2020)** — implementation still
  maturing; uncertainty around secondary use of health data for research
- **Varying national ethics approval processes** complicate multi-country studies
- **Lack of regional data governance frameworks** for cross-border neuroscience
  data sharing
- **Informed consent models** for open data sharing not standardized across
  institutions

### 6.5 Summary Gap Matrix

| Domain | Status |
|--------|--------|
| National health open data | 🟡 Partial — strong in Brazil/Chile, weak elsewhere |
| Open neuroimaging datasets | 🟠 Limited — BrainLat leads; others nascent |
| Cross-border interoperability | 🔴 Weak — no regional framework exists |
| FAIR compliance | 🟠 Emerging — Zenodo/OpenNeuro deposits growing |
| Funding mandates for open data | 🟡 Partial — FAPESP strong; others inconsistent |
| Representation of diverse populations | 🔴 Critical gap — most datasets urban, educated |
| Computational infrastructure | 🟡 Partial — Brazil/Chile adequate; others limited |

---

## 7. Emerging Efforts (2020s)

The following initiatives represent the most promising recent developments for
open neuroscience in South America:

### BrainLat Open Dataset (2021–present)
- Multimodal (EEG + fMRI + cognitive + clinical) data from six Latin American
  countries
- BIDS-compliant; deposited on OpenNeuro and Zenodo
- Focus on neurodegenerative diseases in underrepresented populations
- Directly relevant to global diversity efforts in neuroscience

### Brazil RNDS/FHIR National Rollout (2020–present)
- Most ambitious national health interoperability project in South America
- FHIR R4-based architecture; integrating laboratory, pharmacy, immunization,
  and encounter data nationally
- Potential future linkage with neurological condition registries

### ENIGMA-LAC Working Group Expansion (2022–present)
- Expanding Latin American and Caribbean participation in ENIGMA protocols
- Increasing number of SA sites contributing neuroimaging + genetics data
- Opportunity for OpenNeuroscience community engagement

### COVID-19 Open Data Acceleration (2020–2022)
- Fiocruz, SIVEP-Gripe, and DATASUS released unprecedented granularity of
  open health data during the pandemic
- Demonstrated feasibility and public value of open health data; has
  accelerated broader open-data culture in Brazil

### ANID/ANPCyT Open Data Requirements (2022–present)
- Chile (ANID) and Argentina (ANPCyT) introducing data management plan
  requirements for funded grants
- Still in early implementation; expected to increase dataset deposits over
  2024–2027

### PAHO Smart Hospitals Initiative
- Generating standardized structured clinical data across member states
- Potential source of neurological condition data with harmonized coding

---

## 8. Recommended Access Points

The following are verified, active access points for open neuroscience and
health data from South America:

### Neuroscience Data


BrainLat datasets (OpenNeuro):
https://openneuro.org  → search: "BrainLat" or "Latin America"

BrainLat project page:
https://brainlat.uai.cl

NeuroMat Open Database:
https://neuromat.numec.prp.usp.br

Zenodo South America neuroscience:
https://zenodo.org → search: "neuroscience Brazil/Chile/Argentina"

shell

Copy code

### Health Databases


Brazil:
DATASUS:       https://datasus.saude.gov.br
OpenDataSUS:   https://opendatasus.saude.gov.br
ARCA/Fiocruz:  https://arca.fiocruz.br

Chile:
DEIS MINSAL:   http://deis.minsal.cl
datos.minsal:  http://datos.minsal.cl

Argentina:
DEIS MoH:      http://www.deis.msal.gov.ar
datos.gob.ar:  https://datos.gob.ar

Colombia:
SIVIGILA/INS:  https://www.ins.gov.co
datos.gov.co:  https://www.datos.gov.co

Peru:
datos.gob.pe:  https://www.datosabiertos.gob.pe

shell

Copy code

### Regional Research Infrastructure


LA Referencia (open research outputs):
https://www.lareferencia.info

RedCLARA (network):
https://www.redclara.net

PAHO BIREME:
https://bvsalud.org

SciELO:
https://scielo.org

markdown

Copy code

---

## 9. Audit Notes & Methodology

### Scope

This audit covers publicly known and verifiable open neuroscience initiatives
and health data-sharing infrastructures operating in or primarily serving
**South American countries** as of **January 2025**. Central American and
Caribbean initiatives are excluded unless explicitly pan-Latin American in scope.

### Data Collection

- Systematic web search of national ministry of health portals
- Review of published literature on open neuroscience in Latin America
- Cross-reference with OpenNeuro, Zenodo, OSF, and LA Referencia repositories
- Review of funder open-data policies (FAPESP, ANID, ANPCyT, CNPq)

### Limitations

- **Completeness:** This audit is not exhaustive; smaller institutional
  repositories and lab-level datasets are not captured
- **Currency:** Rapidly evolving landscape; some systems may have changed
  status since data collection
- **Access verification:** Not all data access described here has been
  independently tested
- **Language barrier:** Some initiatives documented only in Portuguese or
  Spanish may be under-represented



### Recommended Next Steps for OpenNeuroscience.org

1. **Direct outreach** to BrainLat, NeuroMat, and ELSA-Brasil for partnership
   or dataset listing
2. **Establish a South America regional page** indexing datasets discoverable
   on OpenNeuro and Zenodo from the region
3. **Engage ENIGMA-LAC** to promote open data deposit practices among new sites
4. **Advocate with ANID and ANPCyT** for OpenNeuro/Zenodo as preferred
   deposition platforms in data management plan guidance
5. **Create a community working group** on LATAM neuroscience data gaps,
   especially diversity and inclusion in neuroimaging datasets
6. **Track RNDS/FHIR** development in Brazil as a potential future source of
   neurological EHR data for research




## Active

Nothing is currently blocked only by effort. The substantive growth threads (geographic expansion, Global South, preclinical) are all gated on triggers recorded under Deferred, and this session's node-creation and verification debt is cleared.

The one piece of standing housekeeping, not gated on anything:

- **DONE (2026-06-12) — Node count.** Direct mechanical recount (filename glob excluding `_*` MOC files): Actors 75 + Standards 57 + Resources 93 + Governance 87 = **312**. `index.md` uses the soft phrase "over 300 nodes" (the maintainer deliberately moved off a hardcoded exact figure, tracked live via DataView), so no edit is needed; 312 keeps "over 300" accurate. Recount the same way if a precise figure is ever reintroduced.
- **DONE (2026-06-12) — `publish:` frontmatter cleanup.** The `publish:` field was removed from the vault convention (Quartz publishes all of `content/`); CONTRIBUTING.md and the node template were cleaned in the session-4–7 pass. Maintainer confirmed the vault is clean via DataView (`LIST WHERE publish != null` returns nothing). Closed.
- European rules on definition of sensitive data outside of health?

### FAIR registration follow-ups (migrated from writings/FAIR registration.md, 2026-06-13)

The FAIR registration tracker was retired; its durable facts moved to CONTRIBUTING.md "Registration and citation" and these open tasks moved here.

- **TODO — FAIRsharing.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- **TODO — Wikidata.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20181900; `described at URL` = https://w3id.org/openneuroscience/graph.
- **TODO — Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.
- **TODO — Zenodo record.** Update the description text and Related works field to use the confirmed path https://w3id.org/openneuroscience/graph (the record currently shows the older w3id.org/openneuroscience). Consider changing the resource type from Other to Software.
---

## Deferred

### Node candidates (waiting on a trigger)

Alphabetical by entity. All are deferred (the section title); each entry states its reopen trigger.

- **African disease-specific consortia (African Dementia Consortium, African Stroke Organization, African neuroscience ALLIANCE, SANS).** Flagged in the Africa audit as generating cohort data of high value if opened ([P], named in Nature Communications 2023; individual data outputs not yet checked). Untriaged future candidates. Reopen any one if it opens a governed dataset or operates open-data infrastructure with an edge to a vault-domain node; otherwise they remain capacity/society bodies in the same prose-only class as SONA/TReND.
- **Amsterdam UMC.** The Amsterdam academic medical centre co-governed by [[Vrije Universiteit Amsterdam]] and the University of Amsterdam. Surfaced 2026-06 when VU was found to have no genuine outbound connections (it sits correctly on inbound backlinks from [[Netherlands Institute for Neuroscience]] and the [[Spinoza Centre for Neuroimaging]], both of which it co-operates). Amsterdam UMC is the one missing node that would give VU and NIN a shared clinical-research edge, and it co-operates the Spinoza Centre. Evaluate against Test 2: does Amsterdam UMC operate open-data infrastructure of its own (a health-data warehouse, a governed repository), or is it represented adequately by the facilities it co-operates? Create only if it has independent open-data infrastructure; otherwise leave the relationships as backlinks on the more-specific facility nodes. Would also help anchor a future expanded [[Netherlands]] perspective.
- **ARRIVE guidelines** (`type/protocol`, `domain/reproducibility`). The one welfare-adjacent preclinical candidate that plausibly clears Test 2 on open-science grounds (transparent reporting for reproducibility; precedent [[Open Brain Consent]]). Caveat: a reporting checklist with inconsistent adherence, general-biomedical not neuroscience-specific (Test 5 watch toward the EQUATOR family). Decide whether the reproducibility edge to [[SPARC SDS]] justifies it; otherwise record as plain text in the Reproducibility perspective. NC3Rs would re-enter only as ARRIVE's producing body if ARRIVE is created.
- **B1MGplus.** Coordination project (2025–2028) for the GDI pilot-to-operational transition. Fails Test 2 (output is governance documents). Create when the Genome EDIC is formally established as an operational federated consortium (analogous to [[BBMRI-ERIC]] or [[ELIXIR]]).
- **Brain-Score.** Fails Test 3 (no edges to vault nodes). Reopen if it integrates with [[DANDI Archive]] or [[OpenNeuro]], or adopts [[NWB]].
- **CellMarker 2.0.** Manually curated database of experimentally supported cell-type markers in human and mouse (474 tissues, 1901 cell types, 4566 markers) plus six scRNA-seq web tools, from Harbin Medical University (Hu et al. 2023, NAR, DOI 10.1093/nar/gkac947). Surfaced 2026-06-17 from the Open Science Guidebook read. Right *type* (a database/resource, the class the vault maps, unlike the deferred analysis tools), but fails the gate: Test 1 (pan-tissue cell biology, not brain-specific; brain is one tissue among hundreds, so no clean `domain/genomics`-in-brain-research tag), Test 3 (no confirmed strong edge; its web tools depend *on* [[Seurat]]/InferCNV, a weak downward link, and unlike [[Seurat]] and [[CELLxGENE]] it is not confirmed to implement [[Cell Ontology]]/[[UBERON]] as its cell-type vocabulary), and Test 5 (opens the curated single-cell-marker-database class: Cell Taxonomy, PanglaoDB, and CellMarker's own sibling databases). The consistency check against the two single-cell resources already in the vault confirms the boundary: [[Seurat]] and [[CELLxGENE]] are both pan-tissue too, but each carries real edges to vault standards (`implements: [[Cell Ontology]]`/`[[UBERON]]`/`[[AnnData]]`) or a brain-specific consortium ([[CELLxGENE]] `relatedTo: [[BICAN]]`); CellMarker has neither. Reopen if CellMarker is shown to implement [[Cell Ontology]] as its cell-type vocabulary (the edge that admits Seurat/CELLxGENE) or a vault brain-atlas node comes to depend on it specifically.
- **Connectomics infrastructure.** The Neuroimaging-perspective connectomics section was removed because named datasets (MICrONS, FlyWire, H01) and tools (CAVE) had no vault connections. Re-add when one connectomics infrastructure/archive node passes the tests. MICrONS is the strongest near-term candidate (`producedBy: [[Allen Institute for Brain Science]]`).
- **German Biobank Node (GBN).** Germany's [[BBMRI-ERIC]] national node. Reopen if GBN develops neuroscience-specific infrastructure, or if the vault adopts a policy for BBMRI national nodes.
- **H3Africa governance framework.** The *Framework for Best Practice for Genomics Research and Biobanking in Africa* (published on Open Research Africa; has influenced national ethics guidelines in Ethiopia, Uganda, South Africa, and the WEF genomic-data-policy framework). The one borderline include from the Africa audit: a cross-domain *governance* artifact (like [[UNESCO Open Science Recommendation]] and [[FAIR Principles]], which the vault exempts from strict domain-tagging). Decided prose-only for now (the rest of H3Africa is genomics infrastructure, out of scope — see Declined). Reopen and promote to a `type/principles` node only if it is cited by a neuroscience-domain vault node.
- **Helmholtz Metadata Collaboration (HMC).** Borderline `type/working-group`. Reopen if HMC produces a publicly adopted metadata schema referenced by vault-domain nodes.
- **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil). Fails Test 2. Re-evaluated 2026-06 (Central America/Caribbean audit triage): clears Test 3 narrowly on its `relatedTo: [[BRIDGE]]` partner edge, but no open dataset or repository is yet attributable to IDOR itself, so Test 2 still fails. Strongest remaining Latin American candidate and a BRIDGE partner; would also anchor a Latin America perspective section. **Action: targeted primary-source verification before the next Latin America pass** (does IDOR operate/govern a specific open dataset or repository, not just employ researchers who publish openly?). Reopen if that verification finds a governed open resource, if [[BRIDGE]] produces an open regional data framework, or if IDOR neuroimaging infrastructure opens to external researchers.
- **OSTrails.** Fails Test 5 (opens the Horizon Europe RDM project category). Reopen if a neuroscience-specific pilot matures or ANR formally adopts its maDMP tooling.
- **PRBB / PRHADC** (Puerto Rico). Borderline. PRHADC shares Alzheimer's data via NACC/NIA infrastructure (NACC is not a vault node). Prefer plain text in a future Latin America section unless a NACC node is created. NIH-connected (US territory), so a weaker representation-gap fill than CNEURO.
- **PsychoPy.** Evaluate following the OpenSesame/JATOS precedent. Reopen if JATOS integration becomes the primary deployment path, or a second open-source experiment builder with a vault-node connection clears the category-precedent concern.
- **Research Data Netherlands (RDNL).** Coordinating consortium of [[DANS]], 4TU.ResearchData, SURF, and [[Health-RI]] for data-steward training. Borderline `type/network`; its function is training coordination rather than operating data infrastructure. Reopen if RDNL produces a durable shared infrastructure or standard with edges to vault-domain nodes; otherwise its substance is already carried by its member nodes ([[DANS]], [[Health-RI]]). 4TU.ResearchData (engineering-focused repository, thin neuroscience relevance) and ODISSEI (social-science data infrastructure, out of scope) were evaluated in the same pass and declined.
- **SURF (Netherlands).** The Dutch national education/research IT cooperative; operates the Snellius supercomputer. National compute/IT infrastructure, so gated behind the HPC-as-a-node-category decision (see Open policy questions). Resolve together with FENIX, GENCI, CSC, and the other national HPC providers, not piecemeal.

### Declined entities (evaluated; will not create unless trigger met)

These were assessed and consciously rejected as nodes. They live as plain text where named. Recorded so the reasoning is not relitigated. Alphabetical by entity; each entry states any reopen trigger.

- **ALMA (African Leadership in Measuring brain health for children and Adolescents).** Evaluated 2026-06. A fellowship/training consortium (Postdoc/PhD/Masters/PGD tracks) co-led by Aga Khan University (Institute for Human Development) and the University of Cape Town (Neuroscience Institute), funded by Science for Africa, Wellcome, and UK Aid; outputs are trained fellows, policy briefs, and publications. Capacity-building programme, not open-data infrastructure: fails Test 1 (trains scientists, not infrastructure vault-domain nodes depend on), Test 2 (no vault type fits), Test 3 (no edges to existing nodes — no dataset, archive, or standard produced), and Test 5 (opens the African/global neuroscience training-programme class, same logic as Neuromatch, SONA, TReND, AMARI). Plain text in the [[Global South]] Africa capacity-building sentence. Reopen only if the vault deliberately expands scope to capacity-building/training as a category (which would bring the whole class in together).
- **ATR (Advanced Telecommunications Research Institute, Japan).** Evaluated 2026-06. Produces BIDS-compatible fMRI datasets and open neuroscience tools (VBMEG), but its open data output flows directly through [[OpenNeuro]] and [[BIDS]] without ATR operating distinct infrastructure. Fails Test 3: edges would be generic `relatedTo: [[OpenNeuro]]` and `relatedTo: [[BIDS]]`, shared by hundreds of institutions and carrying no specific signal.
- **Brain&Mind (brainandmind.fr).** *Reevaluate-ready.* Evaluated 2026-06. A French neuroscience innovation hub ("fabrique de solutions" for neurological, psychiatric, and sensory disorders), France 2030-supported, Paris/Pitié-Salpêtrière ecosystem. Activities: startup acceleration, early-stage R&D support, digital-tool development, and clinical-research-network structuring. **In-domain but wrong type** — the mirror of the SSH cluster (right-type-wrong-domain): it is an innovation/commercialisation accelerator, with no clean `type/` fit (not an institute, not a coordination network in the EOSC/ELIXIR sense, not a single programme), and it fails Test 3/6 — it produces no standard, repository, or open dataset, so it generates no edge to any vault node. Test 5: admitting it opens the neurotech-accelerator / France-2030-innovation-vehicle class. Its **Tech & Plateformes** page lists shared facilities it brokers access to (a high-resolution imaging platform, CRB-ADN Necker biobank for rare-disease genetics, an HTS core facility, a viral-vector/gene-transfer platform, CIC-P 1426 paediatric/perinatal clinical investigation centre) — but each is either out-of-domain (CIC-P 1426 is paediatric, structurally like [[CIC Neurosciences]] but not neuro; CRB-ADN is general genetics) or a facility better attributed to its host institution (Necker, AP-HP) than to the hub, and none demonstrably operates open *neuroscience-data* infrastructure. Reevaluate if (a) one of its platforms is shown to operate a governed open neuroscience dataset/repository — in which case that platform becomes the node, attributed to its host, not Brain&Mind; or (b) the hub itself comes to produce or govern an open-data standard or resource with a real edge to a vault node.
- **CBS Microdata (Statistics Netherlands).** Evaluated 2026-06. The secure remote-access service of Statistics Netherlands (Centraal Bureau voor de Statistiek), the Dutch national statistical office, giving authorised researchers access to linkable individual-level government register data (population, labour, income, wealth, social security, some health-administrative) within a secure environment under the Dutch Statistics Act. Fails Test 1 (it is national-statistics register data, no neuroscience domain tag — same class as the already-declined EU Open Data Portal and the Global South national-statistics portals) and Test 5 (opens the national-statistical-office class: Destatis, INSEE, ONS, Eurostat). It sits inside the *social-science* data stack the vault has bounded out — brokered via ODISSEI, linked by SHARE-NL — and nothing in the vault depends on it; its appearance on healthdata.nl is health-administrative linkage, not neuroscience infrastructure. No node, no plain-text mention. Reopen only if a vault neuroscience-domain cohort comes to depend on CBS register linkage as documented infrastructure (not merely as an external data source a study links to).
- **CESSDA (Consortium of European Social Science Data Archives).** Evaluated 2026-06. A European Research Infrastructure Consortium (ERIC) federating national social-science data archives, operating a Data Catalogue, the ELSST thesaurus, a Vocabulary Service, a Metadata Validator, and RDM training (the Data Management Expert Guide). Structurally exactly the kind of infrastructure the vault maps — it is the *social-science* peer of [[ELIXIR]], [[BBMRI-ERIC]], [[EATRIS]], [[ECRIN]] — but fails Test 1 on domain: its entire remit is social science (survey, longitudinal social, economic/behavioural-survey data), none of which maps to a vault domain tag (the `behavior` tag means behavioural/cognitive *neuroscience*, not social-survey data). Would lean on `domain/multimodal`, triggering the stricter bar (no vault-domain node depends on it), and its only vault-adjacent edge would be a near-universal `relatedTo: [[EOSC]]`. Test 5: admitting it on "major European RI ERIC" grounds opens the non-neuroscience-ERIC class (CLARIN, DARIAH for humanities) — the same boundary that keeps ODISSEI and CLARIAH out. The line the vault draws is the life-science/biomedical ERICs in, the social-science and humanities ERICs out; not a quality judgment, a domain boundary. No node, no plain-text mention. Reopen only if a vault neuroscience-domain node comes to depend on a CESSDA service (e.g. ELSST adopted by a neuroscience metadata standard). **Sensitive-data guidance (reconfirmed 2026-06-12):** CESSDA's sensitive-data expert group / guidance (the data-protection and anonymisation strand of the DMEG and the ELSST/Vocabulary work) is the same domain-boundary call — it is general SSH archiving guidance whose only neuroscience bridge is shared GDPR/data-protection concern, which is a near-universal property (consistency-test fail, same as a bare `relatedTo: [[GDPR]]`). The node, if ever created, would be the specific *guidance artifact* attached by a real non-universal edge to the data-protection cluster ([[Public-nEUro]], [[Open Brain Consent]], [[SPHN]]), not CESSDA-the-ERIC. Same reopen trigger as above.
- **EU Open Data Portal / data.europa.eu.** Evaluated 2026-06 (came up while cleaning [[DCAT]], which formerly cited it). General EU government/public-sector open-data portal that harvests open data from EU institutions and member-state portals; the European counterpart of [[data.gouv.fr]]. Fails Test 1 (all-domain government data, no neuroscience tag), the domain-agnostic rule (no vault-domain node depends on it; the research-data discovery layer is [[EOSC]], not the government portal), and Test 5 (opens the national-government-open-data-portal class). Note: data.gouv.fr is kept only because it is the umbrella for the in-scope [[Recherche Data Gouv]] and [[Health Data Hub]]; data.europa.eu has no such in-scope child. Not even a prose mention is warranted; [[DCAT]]'s research-discovery relevance is carried by its [[EOSC]] edge.
- **FIMM (Institute for Molecular Medicine Finland).** FinnGen's coordinating institute. Fails Test 5 (commits to NBIS, IFB, de.NBI, and every ELIXIR-node-hosting institute). Represent as `parent_org` of FinnGen, not an independent node.
- **H3Africa consortium, H3ABioNet, H3Africa Data Archive, and biorepositories (I-HAB, IBRH3AU, Wits).** Evaluated in the Africa audit (2026-06). Genomics infrastructure, not open *neuroscience* data infrastructure: fails Test 2, and admitting it opens the whole genomics-infrastructure category (the same Test 5 precedent that defers the BBMRI national nodes). Foundational context for why African data sharing looks the way it does, captured as prose in [[Global South]] (the H3Africa initiative, archive built on the [[EGA]] architecture, bioinformatics network, biorepositories). Reopen only if the vault deliberately broadens scope to genomics infrastructure. The one carve-out, the H3Africa *governance framework*, is tracked separately under Node candidates.
- **Helmholtz Association.** Fails Test 5 (commits to Max Planck Society, Leibniz, Fraunhofer). Reopen if a third Helmholtz neuroscience node is added.
- **JGA (Japanese Genotype-phenotype Archive) as a standalone node.** Evaluated 2026-06. JGA is a service of the [[DDBJ]] Center, not an independent governed entity. Represented as plain text within the [[DDBJ]] node, consistent with the vault's treatment of services that have no independent governance. The analogy is ENA within EMBL-EBI: ENA is a vault node (it has its own team, governance, and is the INSDC primary member); JGA is more like a DDBJ service product. Reopen only if JGA acquires independent governance separate from DDBJ/NBDC.
- **Karolinska Institutet.** Referenced in [[INCF]] prose (host institution). Would not pass inclusion independently; its open-data relevance is mediated through SciLifeLab and INCF. (Tracked alongside the Sweden perspective, now created.)
- **Microscopy technologist networks (RTmfm, GT-GeDeM, RIME, GDR ImaBio, SFµ) and LUMIC.** *RTmfm and GT-GeDeM removed 2026-06 (created in error by a prior session).* The French microscopy working-group structure and its FAIR-data-management role are preserved as prose in [[QUAREP-LiMi]] (the in-scope international anchor). RIME, GDR ImaBio, SFµ, and LUMIC were never nodes and remain prose-only. RTmfm and RIME are CNRS/MITI *réseaux technologiques* (training + working groups); GDR ImaBio is a CNRS research-community grouping; SFµ is the Société Française des Microscopies learned society (sfmicroscopies.org, not sfmu.fr); LUMIC is the IBiSA-labelled Sorbonne imaging network ICM.Quant belongs to. All fail Test 2 (coordinate people/skills, not data infrastructure), Test 5 (opens the CNRS-réseau/GDR/learned-society class — same logic as Neuromatch and the African societies), and sit at the edge of domain scope. Reopen any one only if it begins operating open-data infrastructure with an edge to a vault-domain node.
- **NCNP (National Center of Neurology and Psychiatry, Japan).** Evaluated 2026-06 during Japan cluster audit. One of Japan's six national centres, operating the Integrative Brain Imaging Center (IBISS) for multi-institutional neuroimaging. Fails Test 5: adding NCNP commits to every other Japanese national centre (ATR, NIPS, QST). Open data output (SRPBS Multi-Disorder Dataset) is already attributed to [[Brain-MINDS]] via [[RIKEN CBS]]. Plain text in the Japan perspective if needed.
- **Neuromatch.** Training/education platform, not data infrastructure. Fails Tests 1/2/4/5 (re-checked 2026-06 against current facts: still a 501c3 running courses with open CC-BY materials; the open-courseware angle doesn't change the precedent problem). Plain text in [[Global South]]. Reopen only if the vault deliberately expands scope to capacity-building/training as a category.
- **NeuroSpin (CEA Paris-Saclay).** Major CEA neuroimaging centre (17.2T/11.7T MRI, ~200 staff, CATI's HQ) but open-science relevance is mediated: [[CATI]] does the data work and is already a node, the MIND/Inria team produces the tools, NeuroSpin operates instruments. Fails Test 2/3/5 (would duplicate [[CATI]]/[[CEA]] edges; opens the door to every national imaging centre). Plain text in [[CATI]] and [[Paris Brain Institute]]. Reopen if NeuroSpin becomes the producing entity of a governed open resource not attributable to CATI or a team (e.g. an Iseult 11.7T open archive, or nilearn attributed to the MIND team).
- **Norwegian Neuroinformatics Node (INCF-NO) / UiO.** The Norwegian INCF node, operationally merged into NORBRAIN and the EBRAINS Norway node. Covered by the existing NORBRAIN node; capture as plain text there (historical predecessor, operative since 2006). Do not create separately.
- **SANE (Secure ANalysis Environment, SURF).** Evaluated 2026-06. A SURF-developed trusted-research-environment for analysing sensitive data while the provider retains control (Tinker and Blind variants, on SURF Research Cloud). Conceptually adjacent to [[PEP]], but fails Test 1 (domain scope) and Test 3/6 (no neuroscience edge): its origin, funding (PDI-SSH, the *Social Sciences & Humanities* platform), pilots (FIRMBACKBONE, YOUth), and partners (ODISSEI, CLARIAH, KB, NISV) are entirely SSH. It would lean on `domain/multimodal`, which triggers the stricter bar (no vault-domain node depends on it), and its only path into the graph is thematic adjacency to PEP — exactly the weak second-order link the link discipline rejects. SURF itself is not a node either (deferred, HPC-category question). Decided no node and no plain-text mention. Reopen only if a vault neuroscience/health cohort (e.g. a [[Health-RI]]- or [[PPP]]-adjacent project) actually adopts SANE for analysis, creating a real edge.
- **Scandinavia borderline set.** Francis Crick Institute (broad biomedicine; plain text in SWC), Amsterdam Neuroscience (umbrella alliance, no independent infrastructure), LUMI/CSC (follows the HPC decision below), Danish National Genome Center (clinical precision-medicine agency, fails Test 2), NBIS-alone (represented via SciLifeLab), EPFL-alone (subsumed by OBI), imec (industrial R&D; indirect), ELIXIR-Belgium-alone (represented via VIB).

### Open policy questions (decide before related nodes)

Alphabetical by topic. All are open unless marked resolved.

- **Analysis and processing software as a node category** — *deferred 2026-06-17.* The Open Science Guidebook for Neuroscientists (read for candidates 2026-06; guidebook itself deferred as a node) surfaced a large class of open-source analysis and processing tools: neuroimaging pipelines and viewers (FSL, FreeSurfer, ANTs, SPM, MRtrix3, DSI-Studio, fMRIPrep, MRIQC, QSIPREP, MNE-Python, EEGLAB, NeuroKit2, DIPY, PyNets, CAT12, Spinal Cord Toolbox, FSQC, pydeface), genetics tools (PLINK and the GWAS-tool family), and BIDS converters (BIDScoin, dcm2bids, HeuDiConv, dcm2niix). **Decision: do not add these as nodes, and do not add them as prose either.** The principle: a tool earns a node when it is open-science *infrastructure with its own identity and real non-universal edges* (the [[DataLad]] / [[OpenSourceBrain]] class), not when it is analysis software a researcher runs. Analysis tools fail this on two recurring grounds: their natural edges are near-universal and carry no signal (every genetics tool `accepts: [[VCF]]`; every converter `outputs: [[BIDS]]`), and admitting any one commits the vault to the whole populated class (Test 5). PLINK is **not** an exception despite looking edge-rich: its VCF/dbSNP edges are exactly the near-universal kind, so it sits with the rest. The relief valve already exists: these tools live in [[bio.tools]] and the BIDS software list, which are themselves nodes, so the graph routes a reader to the tool inventory without becoming one. Prose is also declined because it imports the same maintenance liability (unversioned, unverified, unsurfaced URLs) the guidebook itself was deferred for. Reopen only if the vault deliberately decides to map analysis software as a category, which would bring the class in together with an explicit sub-policy.
- **Datasets vs nodes** — *resolved, codified.* Individual datasets do not get nodes; they live in prose / "Notable open datasets" sections (CONTRIBUTING.md "Datasets vs nodes"). Named programmes/cohorts/infrastructure with their own identity can be nodes. Listed here only as a pointer; not an open question.
- **National reproducibility networks** — *resolved 2026-06-17.* National/regional members of the [[GFRN]] are an includable class: they are a bounded set federated under an existing vault node, connect via a clean `memberOf: [[GFRN]]` edge, and sit in `domain/reproducibility` (the COS precedent). Decided when creating the [[Rede Brasileira de Reprodutibilidade]] (BrRN); the [[Réseau Français de la Recherche Reproductible]] (FrRR) followed the same day. The remaining live candidate is the Netherlands Reproducibility Network (NlRN, reproducibilitynetwork.nl), given the vault's deep Netherlands coverage. **Guardrail:** GFRN membership is necessary but not sufficient; the node must add at least one further specific, verified edge beyond the bare federation membership. That further edge differs per network and must be checked, not assumed by symmetry: the BrRN carries `memberOf: [[CoARA]]` (verified, one of two Brazilian members), whereas the FrRR is not a CoARA member and instead carries `relatedTo: [[Ouvrir la Science]]` (it situates itself within the French national open-science policy frame). Verify each candidate's second edge against its own materials before creating.
- **HPC infrastructure as a node category.** FENIX is the strongest candidate; national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. A category decision is needed before any HPC node is added.
- **Pasteur / Curie facility-level nodes.** Whether to give [[Institut Pasteur]] and [[Institut Curie]] facility child-nodes mirroring ICM's former ones. Fails Test 5 as a blanket move (commits to facility granularity for [[DZNE]], [[MPI CBS]], [[Donders Institute]], [[Allen Institute for Brain Science]], [[RIKEN CBS]]). **Decide the precedent first:** is institute-level the norm (ICM's former facility nodes the documented exception, now folded), or is facility-level the target everywhere? Add a Pasteur/Curie platform only if it independently clears Test 2 with a real edge beyond "is a facility here."
- **Publishing DCAT metadata.** The vault already carries DCAT relationships in prose (in node `## Connections` sections, e.g. [[Recherche Data Gouv]] `implements: [[DCAT]]`), so the catalogue structure exists in human-readable form. Think about whether and how to *emit* machine-harvestable DCAT (or schema.org / RO-Crate) for the graph itself, so it can be harvested by registries and discovery layers (EOSC, FAIRsharing, re3data) rather than only registered manually. Open question: generate a DCAT/RDF serialisation as a Quartz build step, or maintain a separate catalogue export. Decide before any claim that the graph is machine-harvestable; for now the registrations ([[FAIRsharing]] 8243, [[bio.tools]], w3id, Zenodo DOI) are the discoverability surface.

### Perspective triggers

Alphabetical by region; status (done / deferred) and trigger noted per entry.

- **Belgium** — *deferred.* Create when a second non-programme Belgian node exists beyond [[Mission Lucidity]]. VIB would anchor it. Content: FWO open science policy, ELIXIR Belgium/VIB, NERF/Neuropixels, Mission Lucidity.
- **Canada** ([[OPC]]) — *deferred.* [[CONP]] and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- **Computational perspective expansion** — *deferred.* Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- **Global South / Africa expansion** — *deferred (carried from the harvested Africa audit, 2026-06).* The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. Remaining expansion work, none blocking, each actionable when sources surface:
  - Country breadth beyond Nigeria/South Africa is thin; search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands.
  - Reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense).
  - Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass.
  - Refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use; the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.
- **Latin America & Caribbean** — *trigger fired 2026-06; ready to create.* A section within [[Global South]], not standalone. Two anchors now exist: [[CNEURO]] (created 2026-06) and [[Rede Brasileira de Reprodutibilidade]] (BrRN, created 2026-06-17). The "second substantive Latin American node" condition is met. Would house CNEURO/CHBMP, the BrRN, plain-text CARPHA/PAHO and representation context, and IDOR if its verification clears. Create the section when convenient; ideally reconcile the companion South America audit first so the region is one coherent pass.
- **Netherlands** ([[AP]]) — *done (expanded 2026-06).* The "thin, expand when Dutch biobank/genomics nodes are added" trigger has fired — [[Health-RI]], [[TDCC]], [[Personalized Parkinson Project]], and [[PEP]] added this session, plus the existing [[Rotterdam Study]], [[Lifelines]], [[Netherlands Brain Bank]] cohort coverage. Perspective now covers policy, FAIR origin, RDI, institutes, and cohorts. Further expansion only if [[Amsterdam UMC]] is created (deferred) or a new substantive Dutch node appears.
- **Scandinavia / Nordic** — *deferred.* Possible joint perspective instead of four thin national ones; Nordic open science is coordinated via NordForsk with a shared EBRAINS footprint. Decide when at least four Nordic nodes exist. Finland (FinnGen + FIMM/CSC) and an Iceland foothold (deCODE, if added) would be country subsections rather than standalone pages.
- **Sweden** ([[IMY]]) — *done (created 2026-06-06; SciLifeLab + HPA + SND + IMY exist).*
- **Switzerland** ([[FDPIC]]) — *done (created 2026-06-06; OBI + SIB + SPHN + SNSF exist).*

### Structural holes (surfaced while scoping; no new nodes)

- **DONE (2026-06-12) — Surface NHP/animal coverage in perspectives.** Confirmed already addressed in [[Electrophysiology]]: it states "Both [[NWB]] and [[DANDI Archive]] are species-agnostic," carries a "Much of the open electrophysiology data... comes from animal models" passage, and cites the [[IBL]] and [[Allen Institute for Brain Science]] mouse Neuropixels datasets. No further edit needed.
- **DONE (2026-06-12) — Preclinical/animal BIDS usage.** Added cross-species coverage to the [[BIDS]] node and a clause to the [[Neuroimaging]] perspective. Correction logged the same day: an earlier draft wrongly stated no animal-specific BEP had been ratified. In fact **BEP032 (animal/microelectrode electrophysiology)** is a mature extension — it defines `ecephys` (extracellular: Neuropixels, tetrodes, MEAs) and `icephys` (intracellular: patch-clamp, sharp-electrode) datatypes, was initiated by the INCF Working Group on Standardized Data Structures in 2020, and is documented in the BIDS spec (on dev/branch builds; full integration into the stable release was still in progress at the time of checking, per the BEP032tools note that its validator is temporary "until BEP032 is officially included in BIDS"). The BIDS node now lists BEP032 alongside the other extensions and frames non-human use via that modality plus rodent/NHP MRI/PET. Verified against the BIDS specification and INCF sources 2026-06-12.

### Out of scope (do not add — recorded to prevent recurrence)

- **3Rs principles, NC3Rs, EU Directive 2010/63/EU** — animal-welfare/ethics governance, not open-data infrastructure. Fail Test 2. (The vault maps the *open* neuroscience ecosystem; the preclinical gap in `index.md` is an open-data-infrastructure gap, not a welfare-governance one. [[SPARC SDS]] is in the vault as a *data structure*, which is the test for any preclinical candidate.)
- **Non-human neuroimaging archive** — no current candidate clears Test 3; dataset series like PREMISE have no independent governance. Reopen if a governed non-human imaging repository (own deposit, persistent identifiers, access process) appears.

---

## Intake

### Global South audit — Central America & Caribbean (v1.0 draft, Jan 2025) — HARVESTED

A community landscape audit prepared for OpenNeuroscience.org; companion to an unseen South America audit. Well-built and directionally sound (its flagship Cuba/CNEURO case proved stronger than stated). Fully triaged 2026-06: most of its 30+ entities are national health-statistics portals and clinical registries that fail Test 2 and are not nodes. **Outcome: one node created (CNEURO); no further nodes clear the gate.** Triage status:

- **DONE — CNEURO** created 2026-06 (`type/institute`); CHBMP folded in as its flagship open dataset per the datasets-vs-nodes policy. See Completed.
- **DEFERRED — IDOR** — strongest remaining candidate; re-evaluated 2026-06 and still deferred. Passes Test 1 and clears Test 3 narrowly on its `relatedTo: [[BRIDGE]]` partner edge, but fails Test 2: no open dataset or repository is yet attributable to IDOR itself (as opposed to journals/repositories its researchers publish through). Reopen trigger unchanged (an open dataset/repository governed by IDOR, or [[BRIDGE]] producing an open regional framework). Flagged for a targeted primary-source verification before the next Latin America pass; tracked under Deferred → Node candidates.
- **DEFERRED — PRBB/PRHADC** — tracked under Deferred → Node candidates. Fails Test 3 (only edge is to NACC, not a vault node); weaker representation-gap fill than CNEURO (US territory, NIH infrastructure).
- **Not nodes** — national health-statistics/EHR/surveillance portals (EDUS/CCSS, SIGSA, SINAVE, MINSAP Anuario, CARPHA HSDI, PAHO PLISA), R&E networks (RedCLARA, C@ribNET), and standalone clinical registries with no open deposit (Barbados Stroke Registry, Jamaica Sickle Cell cohort). Confirmed 2026-06: fail Test 1/Test 2, same boundary as the declined national-statistics offices. CARPHA and PAHO may earn a single plain-text mention as regional health-data authorities if a Latin America expansion needs the framing.
- **Frameworks already covered** — [[UNESCO Open Science Recommendation]], [[RDA]], [[GA4GH]], [[FAIR Principles]]; surface their Global South relevance in perspective prose, no new nodes.
- **Verification debt (the real blocker for Latin America)** — obtain and reconcile the companion South America audit before any piecemeal Latin America expansion, so the region is handled as one coherent pass. The South America audit is not in the vault or uploads as of 2026-06; sourcing it is the gating next step (IDOR and a Latin America perspective both wait on it).

### Global South audit — Africa (v0.1, 2026-06) — HARVESTED & CLOSED

Fully harvested 2026-06; the draft has been deleted. What it produced: the [[CAMERA]]/[[AfNiA]] cluster (created, verified), BraTS-Africa and the Nigerian MRI dataset as prose datasets, the Africa section of [[Global South]] (anchored on ABDN/IBRO/BRIDGE), and prose mentions of the capacity/society layer (IBRO-ARC, SONA, TReND, AMARI, ALMA). Decisions recorded in Deferred: H3Africa consortium/archive/biorepositories declined as genomics infrastructure; the H3Africa governance framework and the disease-specific consortia (AfDC, ASO, African neuroscience ALLIANCE, SANS) deferred as candidates. Remaining expansion tasks carried to Deferred → Perspective triggers (Global South / Africa).

---

## Completed

### 2026-06 (current period)

#### Brazilian Reproducibility Network (BrRN) created
- **[[Rede Brasileira de Reprodutibilidade]]** created (`type/network`, `domain/reproducibility`) and verified — the Brazilian Reproducibility Network (BrRN / RBR), founded 2023, multidisciplinary, modelled on UKRN, grew out of the 2018 Brazilian Reproducibility Initiative, funded by Instituto Serrapilheira. Edges: `memberOf: [[GFRN]]`, `memberOf: [[CoARA]]`. Source for the candidate: Carneiro et al. 2026 (An Acad Bras Cienc, DOI 10.1590/0001-3765202620251108).
- **Verification (multi-source, no contradictions):** GFRN membership confirmed from both sides (BrRN site links reproducibility.global; the GFRN Global Network page lists BrRN under Americas). Serrapilheira funding confirmed on the funder's own site. CoARA membership stated consistently by the BrRN (one of two Brazilian members). Two official abbreviations: BrRN (English) and RBR (Portuguese); Portuguese name taken as canonical with both as aliases.
- **Precedent set (decision a):** GFRN national networks are now an includable class — recorded under Deferred → Open policy questions ("National reproducibility networks"). Makes FrRR (France) and NlRN (Netherlands) live candidates.
- **Latin America perspective trigger fired:** BrRN is the second substantive Latin American node after [[CNEURO]]; the perspective section is now ready to create (ideally after reconciling the South America audit).
- **Noted and since actioned:** the [[GFRN]] node had pre-existing drift vs. its live site, which was corrected the same day (2026-06-17): `founded` fixed from 2019 (the UKRN's founding) to 2025 (the GFRN's formal establishment); `website` updated to reproducibility.global; coordinating office described as rotating, hosted by SwissRN at the University of Zurich since 2026; member roster refreshed to the current ~25 networks with corrected names (FrRR not RFRR, DeRN, AusRN); added `relatedTo: [[CoARA]]` and `relatedTo: [[DORA]]`. The dedicated French-member prose section was later removed for consistency once the FrRR node existed.

#### French Reproducibility Network (FrRR) created
- **[[Réseau Français de la Recherche Reproductible]]** created (`type/network`, `domain/reproducibility`) and verified — the French Reproducible Research Network (FrRR / FR-RN), an informal national multidisciplinary network (~400 mailing-list members, 30+ disciplines), MESR-supported, organised into colleges and working groups including a computational-reproducibility group. Edges: `memberOf: [[GFRN]]`, `relatedTo: [[Ouvrir la Science]]`. Second GFRN national member to get a node, under the decision-(a) precedent.
- **Verification (primary sources):** recherche-reproductible.fr and its Initiatives nationales page. GFRN membership confirmed both sides (FrRR Initiatives internationales page; GFRN Global Network listing). The Ouvrir la Science edge is grounded in the FrRR's own listing of the Comité pour la Science Ouverte as an adjacent national initiative; Recherche Data Gouv / Software Heritage / HAL were deliberately not linked (FrRR lists them for readers, not as relationships). **Not a CoARA member** (checked against its own Initiatives internationales page, which names GFRN, COS, FORRT, EOSC but not CoARA) — so unlike the BrRN it carries no CoARA edge. This asymmetry is correct, not an oversight.
- **Bookkeeping:** Governance MOC, Glossary (5 entries), and the GFRN member-list wikilink all updated. Added to the [[Reproducibility]] perspective alongside the BrRN as GFRN members. The stale RTmfm/GT-GeDeM reference in the [[France]] perspective was cleaned in the same pass.
- **BrRN bookkeeping gap fixed:** the earlier BrRN creation had missed its Glossary (4 entries) and Governance MOC entries and its [[Reproducibility]] perspective placement; all three were completed 2026-06-17.

#### Pitch deck (writings/Presentation.md) — not published, working document
A slide-deck / talk / site-about-page pitch for openneuroscience.org, built this session. One section per slide, each carrying one diagram. Structure: problem → response → four design decisions (nodes-with-edges, upward directionality, curated, plain) → inclusion criteria → what-a-node-is (YAML frontmatter) → three vocabulary slides (types/shapes, domain tags, predicates) → build-and-run stack → four stakeholder traversals → staying-current → synthesis → where-it-lives → appendix (predicate table).

> Update (2026-06): the deck was renamed `writings/PITCH.md` → `writings/Presentation.md`, with companion `writings/README-presentation.md` (was `SLIDES-README.md`). A published Quartz page `content/About.md` was derived from it (same content, presenter notes as `> [!note]` callouts, every node mention wikilinked). Subsequent restructuring of the deck/page is recorded in the current-period log above (slide merges, `advocates` removal, Example 3 Health rebuild). The `build-slides.sh` / `prerender-mermaid.py` scripts remain gitignored and unsynced.
- **Diagram conventions** (recorded in the deck header): relationship diagrams use uniform Mermaid `([ ])` nodes, no colours, for easy editing during drafting; the one "entity types" slide uses inline SVG to show the site's true shapes and colours (Actors circle `#a04880`, Standards square `#0072b2`, Resources diamond `#009e73`, Governance triangle `#d55e00`, verified from `graph.inline.ts` + `custom.scss`). Mermaid has no triangle, hence the SVG legend.
- **Stakeholder traversals** use real verified vault edges: researcher (BIDS → Public-nEUro → Open Brain Consent / GDPR), data steward (Ouvrir la Science → Recherche Data Gouv → IFB → OPIDoR / DCAT), policymaker (EHDS → Health Data Hub → SNDS / OMOP CDM → OHDSI), infrastructure planner (BIDS → Steering Group / INCF / OpenNeuro / DANDI → DataLad).
- **OpenNeuro de-listing handled**: the researcher path was switched from OpenNeuro to [[Public-nEUro]] (GDPR-compliant) because OpenNeuro was removed from the French trusted-repository list (April 2025). Added a dedicated "staying current" slide using the de-listing as the example: it shows the graph intercepting a stale instinct (researcher → OpenNeuro node → its status flag → [[France]] perspective → Public-nEUro). Verified the OpenNeuro node carries the de-listing note and a live `[[France]]` wikilink, so the interception path is real.
- **Mermaid gotchas hit and recorded** (for the eventual Beamer/TikZ rebuild and any future Mermaid editing): leading `N.` in a node label triggers "Unsupported markdown: list"; `>` is parsed as flag-shape syntax; `<br/>` breaks `{ }` rhombus labels (but is fine in `([ ])`); `#` should be quoted (`(["#tag"])`); diamonds size to their text, so flowchart gates were switched to uniform `([ ])` rounded nodes with a single shared "not included" outcome.
- Status: actively iterated, not final. Will become Beamer/TikZ slides later (the italic spec line above each diagram is the rebuild instruction). If it becomes site documentation, add Mermaid `click nodeId "url"` directives to make diagram nodes link back to the vault (pattern: openneuroscience.org/<Directory>/<Node>).

#### DOAJ and open-access publishing
- **[[DOAJ]]** created (`type/tool`, multimodal) and verified — the Directory of Open Access Journals, the vetting/trust layer for OA publishing (the publishing counterpart to re3data/FAIRsharing for data). Edges to [[cOAlition S]], [[OpenAIRE]], [[DORA]].
- **[[Open access publishing]]** perspective created — weaves the existing policy nodes (Plan S, DORA, CoARA, the mandates) and infrastructure nodes (HAL, preprints, OpenAIRE, COAR, DOAJ) into a routes → licensing → policy → infrastructure → neuroscience narrative; defines green/gold/diamond OA, APC, embargo, VoR/AAM, Rights Retention in prose. Added to the Perspectives MOC and Glossary. Scope boundary held: OA publishing mapped as infrastructure + policy, not as a directory of journals/publishers (individual journals out, DOAJ in, green/gold/diamond as concepts not nodes).

#### VU Amsterdam edge cleanup
- Removed two weak edges from [[Vrije Universiteit Amsterdam]]: `recommendedBy: [[cOAlition S]]` (wrong predicate and near-universal property) and `relatedTo: [[FAIR Principles]]` (universal-compliance, non-distinguishing). VU left with empty outbound Connections, which is the correct state — it is well-connected via inbound backlinks from [[Netherlands Institute for Neuroscience]] and the [[Spinoza Centre for Neuroimaging]] (the more-specific nodes that co-operate it), the same NIF/INCF pattern where a broad parent accumulates backlinks rather than asserting downward edges. [[Amsterdam UMC]] logged as a deferred node candidate (would give VU and NIN a shared clinical-research edge).

#### ALMA declined
- **ALMA** (African Leadership in Measuring brain health for children and Adolescents) evaluated and declined — fellowship/training consortium, same class as Neuromatch (see Deferred → Declined). Added as plain text to the [[Global South]] Africa capacity-building sentence.

#### Africa / Global South expansion
- **[[CAMERA]]** created (`type/network`, neuroimaging) and verified — Consortium for Advancement of MRI Education and Research in Africa; coordinated from [[MNI]], parent of the African neuroimaging cluster.
- **[[AfNiA]]** created (`type/repository`, `status: proposed`, neuroimaging) and verified — African Neuroimaging Archive, a CAMERA initiative; BraTS-Africa and the labeled Clinical-MRI dataset of Nigerian brains folded in as prose datasets (per datasets-vs-nodes policy).
- **[[CNEURO]]** created (`type/institute`, electrophysiology + neuroimaging) and verified — Centro de Neurociencias de Cuba (BioCubaFarma; `parent_org` corrected from MINSAP during verification); CHBMP folded in as flagship open dataset.
- **Africa section** added to [[Global South]] with a "Notable open datasets" subsection; meta-descriptions and superlatives removed from the perspective.

#### Datasets-vs-nodes policy
- Codified in `CONTRIBUTING.md` ("Datasets vs nodes"): individual datasets are prose, not nodes; named programmes/cohorts/infrastructure with own identity can be nodes. Removed BraTS-Africa and the Nigerian dataset as standalone nodes; "Notable open datasets" established as a perspective convention (with repository-node precedent, e.g. dbGaP).

#### Paris Brain Institute consolidation and cleanup
- Folded five externalised ICM core-facility nodes (CENIR, iGenSeq, DAC, Banque ADN et Cellules, iCRIN) into the [[Paris Brain Institute]] node to fix outsized graph weight and the ICM-bias precedent; valuable external edges migrated to the ICM node; kept [[CIC Neurosciences]] (independent Inserm/AP-HP) and [[CATI]] (not ICM-only). CONTRIBUTING.md ICM-bias note rewritten.
- Core-facility list completed (added PhénoParc, Proteomics Core Facility), alphabetised, hyperlinked to official pages, CATI removed from the platform list (it is not an ICM platform).
- Factual corrections: IBiSA labelling restricted to iGenSeq (verified Nov 2021) with ICM.Quant's LUMIC/IBiSA relationship demoted to prose; CENIR corrected (member of the CATI network, not managed by it; unverified OpenNeuro-deposit claim removed); CATI annotation aligned to CATI's own node (HQ at CEA NeuroSpin, node at ICM); governance lines reduced to the two co-governors that are nodes (Sorbonne, AP-HP), with all four named in prose.
- [[Sorbonne Universite]]: removed downward/reverse governance assertions about ICM; restored valid [[CNRS Open Science]]/[[Inserm Open Science]] links (they exist as policy nodes); removed selective faculty list.

#### Audits closed (decisions in Deferred)
- CNRS / Inserm: confirmed the org-vs-policy distinction — the organizations are not institute nodes (Helmholtz precedent), but their open-science *policies* exist and are correctly modelled as `type/policy` nodes within the French open-science stack (Ouvrir la Science → CoSO → ANR/CNRS/Inserm).
- NeuroSpin, Karolinska, microscopy networks, Neuromatch, SciLifeLab/Sweden: evaluated; outcomes recorded under Deferred.

#### Weak-node audit and removals
- **CONTRIBUTING.md**: added two Overview rules — open-neuroscience relevance must be stated explicitly and early (first two sentences), and without meta-language about the vault. Bound in the node template comment and the pre-edit gate.
- **Removed RTmfm and GT-GeDeM** (CNRS microscopy network and its working group; created in error by a prior session, failed Test 5). Substance preserved as prose in [[QUAREP-LiMi]]; all references cleaned (QUAREP-LiMi Connections, Governance MOC, Glossary). Files deleted by user. Decision in Deferred → Declined.
- **Targeted relevance sweep** of borderline-prone nodes (network/working-group/tool/standard types). Improved Overviews where relevance was buried or purely abstract: [[QUAREP-LiMi]] (reproducibility framing), [[Seurat]] (brain cell-atlas relevance), [[DCAT]] (cross-catalogue discovery of brain data; also fixed redundant phrasing, removed European parochialism, deleted a redundant DCAT-AP section). Confirmed fine and left untouched per the "don't boost the obvious" rule: ROR, ORCID, DataCite, Zenodo, Software Heritage, PROV-O, IHE, Neo, CELLxGENE.
- **Directionality fix**: moved the DCAT–Recherche Data Gouv relationship from a downward prose example in [[DCAT]] to an upward `implements: [[DCAT]]` edge in [[Recherche Data Gouv]].
- **EU Open Data Portal** evaluated and declined (see Deferred → Declined).

#### Netherlands verification and gap pass (pre-trip)
- **[[Health-RI]]** created (`type/network`, health/clinical) and verified — the Dutch national integrated health-data infrastructure (founded 2021), operating the National Health Data Catalogue and building the Dutch Health Data Access Body under the [[EHDS]]; umbrella over BBMRI-NL, ELIXIR-NL, EATRIS-NL. Edges to [[EHDS]], [[BBMRI-ERIC]], [[EOSC]], [[FAIR Principles]]. Added to the [[Netherlands]] perspective and Governance MOC.
- **Stale fact corrected** in the [[Netherlands]] perspective: ELIXIR-NL was described as "operated by DTL"; DTL has merged into [[Health-RI]], so the line was rewritten.
- **Existing Dutch nodes verified** (read and checked, all `verified: true` and accurate): [[Donders Institute]], [[Netherlands Institute for Neuroscience]], [[Spinoza Centre for Neuroimaging]], [[Vrije Universiteit Amsterdam]], [[Radboud Data Repository]], [[DANS]], [[Rotterdam Study]], [[Lifelines]], [[Netherlands Brain Bank]].
- **Gaps evaluated**: SURF and RDNL deferred (see Deferred → Node candidates); 4TU.ResearchData and ODISSEI declined (out of scope).

#### Universal-identifier wikilink sweep (completed)
- Swept all 32 nodes returned by the hub-link DataView query. Converted `[[RRID]]`/`[[ROR]]` Resources self-citations to plain text across ~20 repository/tool nodes (Paris Brain Institute, FAIRsharing, OpenNeuro, BIDS, BrainLife.io, DANDI, DataLad, Zenodo, OSF, G-Node, NEMAR, LORIS, NeMO Archive, NeuroVault, NITRC, OMERO, REDCap, XNAT, NIF). Removed near-universal `implements: [[DataCite]]`/`[[ORCID]]` edges from repository/preprint/tool nodes (arXiv, bioRxiv, medRxiv, OpenNeuro, Figshare, DMPTool), keeping the fact in prose. Cleaned the hub-dump prose and a dangling `[[Preprint Servers]]` link in [[ORCID]]. Kept legitimate edges: [[DataCite]] schema `implements` ROR/ORCID, peer interlinks, NIF↔RRID, and the identifier-subject perspectives/Glossary/MOCs. Confirmed complete by DataView (`implements`/Connections hub-links now empty). Rule + consistency test codified in CONTRIBUTING.md.

#### Node count
- Direct recount: **303** (Actors 71 + Standards 56 + Resources 90 + Governance 86); `index.md` corrected from a stale 300. The RTmfm/GT-GeDeM removal then brought it to **301**, and Health-RI back to **302**. Maintainer now tracks the live count via DataView rather than the hardcoded `index.md` number, so the hardcoded figure is no longer maintained as authoritative.

### 2026-06-06 — European country gap scoping (nodes created)

Two large scoping passes, both completed. Nodes created and verified:
- **UK / Netherlands / Italy:** [[Sainsbury Wellcome Centre]] (+ BrainGlobe), [[Wellcome Sanger Institute]], [[Dementias Platform UK]], [[Netherlands Institute for Neuroscience]], [[Spinoza Centre for Neuroimaging]], [[Human Technopole]].
- **Scandinavia:** [[SciLifeLab]], [[Human Protein Atlas]], [[SND]] (Sweden); [[Kavli Institute for Systems Neuroscience]], [[NORBRAIN]] (Norway); [[NRU Copenhagen]] (Denmark); [[FinnGen]] (Finland); [[deCODE genetics]] (Iceland).
- **Belgium / Switzerland:** [[VIB]], [[NERF]] (Belgium); [[Open Brain Institute]] (Blue Brain successor), [[SIB Swiss Institute of Bioinformatics]], [[SPHN]], [[SNSF Open Science Policy]] (Switzerland); [[Bonsai]] tool (from Champalimaud scoping).
- Triggered the Sweden and Switzerland perspectives (created). Borderline/declined entities from these passes are recorded under Deferred → Declined.

### 2026-06-01 to 2026-06-03 (sessions 4–7)

#### New nodes (brought total to 288 at the time)
- **[[OpenSourceBrain]]** — `type/tool` + `type/repository`, computational. `implements: [[NeuroML]]`, `accepts: [[NWB]]`, `relatedTo: [[DANDI Archive]]`/[[ModelDB]].
- **[[COS]]** — `type/network`, reproducibility. Operates [[OSF]], [[TOP Guidelines]], [[Registered Reports]].
- **[[ARDC]]** — `type/network`, multimodal. Australia's national FAIR data infrastructure.
- **[[IBRO]]** — `type/network`, multimodal. Global neuroscience coordinating body (1961).
- **[[GDI]]** — `type/programme`, genomics/clinical. €40M Horizon Europe federated genomic infrastructure (2022–2026).
- **[[1+MG Framework]]** — `type/principles`, genomics. 1+ Million Genomes normative reference.
- **[[Genome of Europe]]** — `type/programme` + `type/biobank`, genomics. Pan-European reference cohort (2024–2028).
- **[[Registered Reports]]** — `type/principles`, reproducibility (created session 3).

#### New perspective
- **[[Computational]]** — standards (NeuroML, SWC), archives (ModelDB, NeuroMorpho.Org), simulation environments (OpenSourceBrain).

#### Large-scale corrections (full detail preserved in git history)
- **Type corrections** (~18 nodes): OHDSI/COAR/OME/GA4GH/OBO Foundry → `type/working-group`; Science Europe/CONP/GFRN/INCF → `type/network`; RDA → `type/working-group`; NeuroML → `type/datamodel`; COS → `type/network`; IBL domain retag; ELIXIR/Euro-BioImaging `type/facility` removed; EMBL moved Governance→Actors; BSO moved Governance→Resources.
- **Domain-tag violations**: `domain/multimodal` removed where combined with specific domains (GFRN, CURE-ND, Virtual Brain Twin, IBL, DataLad, HED, PROV-O, EATRIS, and ~32 Governance nodes); cross-domain governance exemption documented in CONTRIBUTING.md.
- **Predicate errors** (~16 nodes): fundedBy/extends/implements/recommendedBy/registeredIn corrections across DZNE, EPINOV, UK Biobank, ReproNim, HPO, Phenopackets, NIMH Data Archive, Open Science NL, EDF, openMINDS, ABDN, MUDIS4LS, ALBA Network, bioRxiv/medRxiv, ANS, IRDiRC, MNI, C-BIG.
- **Reverse-link violations**: Paris Brain Institute (removed downward `relatedTo`/`governedBy` links).
- **Individual names removed** from body text (ReproducibiliTea, HBP timeline, NEMAR, Figshare, YODA).
- **Fragment bullets → complete sentences** (ReproNim, JPND, UK DRI, MUDIS4LS, Cell Ontology).
- **Factual/style/content fixes**: SWC seven-values; SNOMED CT name; PPMI 2026 rename; Ouvrir la Science separator; Inserm DSO bare URLs; empty `icon:`/`parent_org:` fields; NWB WG and BIDS SG Overview expansions; ANR policy restructure.
- **`verified: true`** added to ~35 nodes (Allen, BICAN, HCP, UK Biobank, ADNI, ENIGMA, IBL, DZNE, UK DRI, HBP, PPMI, Cam-CAN, ABCD, NIH BRAIN, Rotterdam, Lifelines, Mount Sinai, MPI CBS, CONP, OBI-Ontario, CEA, Donders, Radboud, OBO Foundry, foundingGIDE, ATC, BrainVision, CCAM, ICD-10, ICD-O-3, ModelDB, OASIS, LONI IDA, ClinVar, NFDI family, EMPIAR, de.NBI, NKI-RS, NBB, F-CRIN, EHDS, EMBL, Euro-BioImaging, the new nodes above, all 11 authority nodes).
- **CONTRIBUTING.md**: `publish:` removed; domain-tag exemption; bullet rule; ICM-origin bias section; `registeredIn` extended to DOI-assigning deposits; Test 1 updated.
- **Infrastructure**: GitLab MR/issue templates; node-template.md synced; DATAVIEW.md type-mismatch query.

### 2026-05 (sessions 1–3 and earlier)

- **2026-05-31:** ModelDB created; Research-software section added to Reproducibility; `domain/multimodal` removed from 32 Governance nodes; four perspective renames; full perspective harmonisation; [[TOP Guidelines]] created; "Sharing your data" perspective and mandate tables; `type/authority` added with 9 authority nodes; DMP-tool nodes ([[DMPTool]], [[DMP Online]], [[Data Stewardship Wizard]]); [[Madbot]], [[FAIR-Checker]].
- **2026-05-29:** index.md restructured; Vocabulary.md created; Germany gap audit (NFDI, DFG Open Science, de.NBI, NFDI4Health, NFDI4Bioimage, MPI CBS); [[ECoC]].
- **2026-05-23:** SPARC SDS, CoreTrustSeal, INM Jülich; verification pass (G-Node, Public-nEUro, arXiv, ORAD, IRDiRC, BNDMR, NeuroMorpho.Org).
- **2026-05-21:** EPINOV, Virtual Brain Twin, ANC, BIII, NFDI Neuroscience, Science Europe, re3data, Open Neuroscience, COAR, OpenDOAR; 18 RRID verifications.
- **2026-05-20:** bio.tools, Center for Open Neuroscience, EMBER Archive; OBO Foundry predicate annotation across 9 nodes.
- **2026-05-17:** taxonomy overhaul (16-type system; `type/initiative`→`type/programme`; `type/terminology`→`type/ontology`); CONTRIBUTING.md rewritten; predicate vocabulary phases 6/7 (~70 files).
- **2026-05-16 and earlier:** `_Perspectives.md` rewrite; hero graph overlay; Quartz CSS; FAIR registration (Zenodo DOI, Software Heritage, bio.tools); foundational node set (ALBA Network, EEG101, The Turing Way, G-Node, Global South perspective, GDPR, F-CRIN, Open Brain Consent, LONI IDA, NIMH Data Archive, MNI, Neurostars, DORA, CoARA, Orphanet, BNDMR, FAIRsharing, Germany/UK/Netherlands perspectives).
