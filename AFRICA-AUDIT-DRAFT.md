---
title: "Open Neuroscience & Health Data Sharing Initiatives in Africa"
subtitle: "A Landscape Audit for the Open Neuroscience Community"
date: 2026-06
version: "0.1"
status: "draft-for-review"
authors: ["OpenNeuroscience.org Community Audit"]
tags: [africa, open-data, neuroscience, data-sharing, FAIR, infrastructure, H3Africa, ABDN, genomics, neuroimaging]
license: "CC BY 4.0"
region: "Africa"
companion-document: "open-neuroscience-central-america-caribbean-audit-v1.0"
---

# Open Neuroscience & Health Data Sharing Initiatives in Africa

> **Audit purpose:** This document maps existing open neuroscience initiatives, health
> data infrastructures, and data-sharing ecosystems across the African continent to
> identify resources, gaps, and opportunities for the global open neuroscience community.
> It is a companion to the *Central America & Caribbean Landscape Audit (v1.0)*.

> **Status and confidence note (read first):** This is a v0.1 draft assembled from
> published literature and primary institutional sources. Continental and pan-African
> infrastructure (ABDN, H3Africa, H3ABioNet, IBRO-ARC, SONA, TReND) is well documented
> and verified against sources. Country-level granularity is uneven and, in several
> cases, deliberately marked as low-confidence or "needs verification" rather than
> asserted. Africa has 54 countries and this audit does not claim even coverage. Entries
> are confidence-tagged: **[V]** verified against a cited source this pass, **[P]**
> plausible/partially sourced, **[?]** needs verification before any use.

---

## 1. Overview

Africa is home to roughly 1.4 billion people and the world's most genetically diverse
human populations, yet it is the most severely under-represented continent in global
open neuroscience data. **[V]** A 2025 peer-reviewed landscape study concluded that brain
datasets from low- and middle-income African countries are largely missing from the
global open-science ecosystem, with the consequence that decades of brain research may
not generalise to African populations (Eyitayo et al., *Frontiers in Neuroinformatics*,
2025; PMC11911527).

Key characteristics of the landscape:

- The strongest open-data infrastructure on the continent is in **genomics**, not
  neuroimaging, built largely through the **H3Africa** consortium and its associated
  archive, biorepositories, and bioinformatics network (**H3ABioNet**). **[V]**
- **Neuroscience-specific** open-data capacity is **emerging and capacity-building-led**,
  anchored by the **African Brain Data Network (ABDN)** and a dense layer of training and
  society organisations (IBRO Africa Regional Committee, SONA, TReND in Africa, AMARI).
  **[V]**
- A small number of countries concentrate most research output. A widely cited figure:
  South Africa, Egypt, Tunisia, Morocco, and Nigeria are the continental leaders in
  neuroscience and behaviour research, yet their **combined** output has been measured at
  only ~0.36% of global output in the field. **[V]** (Thomson Reuters Global Research
  Report, via PMC4718937 — note this figure is older and should be refreshed.)
- **Data governance** is an active and globally influential strength: African scholars
  have produced internationally cited frameworks (the H3Africa governance framework, the
  data-sovereignty critique of GA4GH/FAIR) that materially shape how genomic and health
  data sharing is debated worldwide. This is a place where Africa leads rather than
  follows. **[V]**
- Persistent constraints: neuroimaging equipment scarcity, R&E network connectivity,
  cross-border data-transfer law, ethics-review capacity, funding dependence on external
  (largely NIH/Wellcome) sources, and brain drain. **[V/P]**

---

## 2. Regional landscape summary

> **Caveat:** the table below is indicative, not comprehensive, and weights toward the
> most research-active countries. Absence from the table is not evidence of absence of
> activity. Maturity ratings are coarse judgements, not measurements.

| Country | Health data infra | Neuroscience activity | Open-data maturity | Key institutions | Conf. |
|---|---|---|---|---|---|
| 🇿🇦 South Africa | Strong | High | 🟡 Partial | Wits, UCT, SAMRC, H3Africa biorepository | [V] |
| 🇳🇬 Nigeria | Medium | High | 🟡 Partial | I-HAB biorepository, ABDN hub, universities | [V] |
| 🇪🇬 Egypt | Medium | High | 🟠 Limited | Cairo, Mansoura universities | [P] |
| 🇰🇪 Kenya | Medium | Medium-High | 🟡 Partial | KEMRI, AMARI partner | [P] |
| 🇺🇬 Uganda | Medium | Medium | 🟡 Partial | IBRH3AU biorepository, Makerere, AMARI | [V] |
| 🇬🇭 Ghana | Medium | Medium | 🟠 Limited | Univ. of Ghana, KNUST | [P] |
| 🇲🇦 Morocco | Medium | Medium | 🟠 Limited | Mohammed V, regional hubs | [P] |
| 🇹🇳 Tunisia | Medium | Medium | 🟠 Limited | research universities | [P] |
| 🇪🇹 Ethiopia | Limited | Low-Medium | 🟠 Limited | Addis Ababa University, AMARI | [P] |
| 🇿🇼 Zimbabwe | Limited | Low-Medium | 🟠 Limited | AMARI coordinating hub (Zimbabwe) | [P] |
| 🇲🇼 Malawi | Limited | Low-Medium | 🟠 Limited | AMARI partner, KUHeS | [P] |
| 🇷🇼 Rwanda | Limited | Low | 🔴 Weak | Univ. of Rwanda | [?] |
| 🇸🇳 Senegal | Limited | Low | 🔴 Weak | UCAD | [?] |
| Most other countries | Limited/very limited | Low/very low | 🔴 Weak/critical gap | — | [?] |

> **Maturity legend:** 🟢 Good · 🟡 Partial · 🟠 Limited · 🔴 Weak/critical gap

---

## 3. Neuroscience-specific initiatives

### 3.1 African Brain Data Network (ABDN) — the neuroscience anchor **[V]**

- **What:** A network of 300+ researchers and stakeholders across 20+ African countries
  dedicated to making African brain data FAIR and building the technical capacity to
  generate, share, and reuse it.
- **Flagship activity:** The **African Brain Data Science Academy** — an intensive
  training programme in neuroimaging data collection and FAIR practices, co-funded by the
  **Kavli Foundation** and **IBRO**.
- **Connections:** Works with **BRIDGE** (international data governance) and the
  Neuroscience Society of Nigeria.
- **Vault status:** Already a node ([[ABDN]]). This audit reinforces rather than adds it.
- **Relevance:** ⭐⭐⭐ Very high — the single most important neuroscience-specific
  open-data actor on the continent.

### 3.2 Networks, societies, and capacity-building bodies **[V]**

These are largely coordination and training bodies. Most are governance/network nodes
under the vault's typing, and several may not individually clear the inclusion bar unless
they produce open-data infrastructure or hold datasets.

- **IBRO Africa Regional Committee (IBRO-ARC)** — elected African neuroscientists
  promoting neuroscience across the continent; runs schools and fellowships. Connects to
  the existing [[IBRO]] node.
- **Society of Neuroscientists of Africa (SONA)** — the principal continental
  neuroscience society.
- **TReND in Africa** — non-profit running open-hardware, open-source, and Python
  training schools (often jointly with IBRO); strong "open tools" ethos relevant to the
  open-neuroscience mission.
- **AMARI (African Mental Health Research Initiative)** — Wellcome-funded consortium
  building mental-health research capacity (hubs include Zimbabwe, Ethiopia, Malawi,
  South Africa, Uganda, Kenya).
- **African neuroscience ALLIANCE**, **African Dementia Consortium (AfDC)**, **African
  Stroke Organization (ASO)**, **Southern African Neuroscience Society (SANS)** — more
  recent disease- and region-specific networks. **[P]** (named in Nature Communications
  2023; individual data outputs not yet checked.)

### 3.3 Neuroimaging-specific cluster (corrected — this is stronger than the v0.1 draft assumed) **[V]**

An earlier pass wrongly concluded that no open African neuroimaging datasets exist. They do, and they form a connected, person- and consortium-anchored cluster that is the strongest neuroscience-specific candidate set on the continent. It centres on the work of Udunna Anazodo (Montreal Neurological Institute / McGill, and Lagos), which gives it a direct edge to the existing [[MNI]] and [[CONP]] nodes.

- **CAMERA (Consortium for Advancement of MRI Education and Research in Africa)** — founded 2019, a global network of MRI experts building sustainable MRI access in Africa through local capacity building. The organising body for the cluster. **[V]** ([[MNI]] edge via Anazodo.)
- **AfNiA (African Neuroimaging Archive)** — CAMERA's data-archive arm; a two-phase initiative aggregating ~1,000 then >5,000 brain MRIs across Nigeria, Ghana, and Ethiopia, explicitly engineered for low-resource/low-connectivity settings (MICCAI 2022 FAIR workshop white paper; 12-node design). **Live-status note (checked 2026-06):** AfNiA is an active *initiative* with one concrete public data release (BraTS-Africa on TCIA, described in the 2024 paper as "the initial release ... a crucial step toward establishing a workflow"). It is NOT yet a live, browsable general repository like OpenNeuro/DANDI — sources still describe the aggregated repository in the future tense. Treat as an emerging archive initiative, not an operating repository, when deciding node shape. **[V]**
- **BraTS-Africa** — the first annotated, publicly available African brain-imaging dataset; 146 brain-tumour patients from six Nigerian centres, curated via AfNiA, distributed through **The Cancer Imaging Archive**, converted to **NIfTI** (direct edge to the existing [[NIfTI]] node). **[V]**
- **Nigerian clinical brain MRI dataset** (Scientific Data 2025) — structural MRI (healthy, dementia, Parkinson's), the first openly-shared MRI dataset from an African nation, published on **brainlife.io**. **[V]**
- **MAI Lab (Medical Artificial Intelligence Laboratory, Lagos)** — Africa's first dedicated medical-imaging AI lab (Crestview Radiology); operational hub for AfNiA/SPARK. **[V]**
- **SPARK** — CAMERA/MAI Lab training programme; trained 70 students/residents from 15 African countries on medical-imaging AI; ran the first pan-African brain hackathon (BraTS challenge participation). **[V]**
- **SWIM (Scan With Me)** and **CONNExIN** — two further CAMERA capacity programmes (surfaced 2026-06). Confirm CAMERA is the durable parent entity: CAMERA (parent network) → {AfNiA archive, SPARK + SWIM + CONNExIN training}. **[V]**

> Corrected representation figure (cleaner source than the dated 0.36%): "Despite comprising 12.5% of the world's population, Africa still accounts for less than 1 percent of global research output" (Nigerian MRI dataset paper, *Scientific Data* 2025).

---

## 4. Genomics & biobanking infrastructure (the strongest layer) **[V]**

### 4.1 H3Africa (Human Heredity and Health in Africa)

- **What:** Pan-African consortium initiated in 2010 (NIH + Wellcome funded) to build
  genomic-medicine research programs and infrastructure led by African scientists.
- **Relevance to open neuroscience:** Indirect but foundational — it established the
  continent's data-sharing norms, infrastructure, and governance, and includes
  neurology-relevant cohorts (e.g. cardiovascular/stroke, neuropsychiatric genetics).
- **SCOPE DECISION (2026-06):** H3Africa-the-consortium, H3ABioNet, the H3Africa Data
  Archive, and the three biorepositories are **NOT proposed as vault nodes — prose only**
  in the Global South perspective. Reasoning: these are *genomics* infrastructure, and the
  vault's Test 2 is about open *neuroscience* data infrastructure. Admitting them opens the
  whole genomics-infrastructure category (the same Test 5 precedent problem that deferred
  the BBMRI national nodes), a boundary the vault has deliberately held. They are context
  that explains why African data sharing looks the way it does, not neuroscience nodes.
- **One borderline exception — the H3Africa governance framework (optional include):** the
  *Framework for Best Practice for Genomics Research and Biobanking in Africa* is a
  cross-domain *governance* artifact (like the existing [[UNESCO Open Science Recommendation]]
  and [[FAIR Principles]] nodes, which the vault exempts from strict domain-tagging). If a
  single H3Africa-related node is wanted, this is the defensible one; otherwise it too is
  fine as prose. Recommendation: prose unless/until it is cited by a neuroscience-domain
  vault node, at which point promote it.

### 4.2 H3Africa Data Archive + biorepositories

- **H3Africa Data Archive** — to the authors' knowledge the first human genomic data
  archive in Africa; built on the **EGA** architecture and converts to EGA formats
  (direct conceptual edge to the existing [[EGA]] node). **[V]**
- **H3ABioNet** — sustainable pan-African bioinformatics network; maintains the archive's
  security, supports submission, facilitates transfer. **[V]**
- **Three biorepositories:** I-HAB (Nigeria), IBRH3AU (Uganda), and the H3Africa
  Biorepository at the University of the Witwatersrand (South Africa). **[V]**

### 4.3 Governance frameworks (a continental strength) **[V]**

- **H3Africa Framework for Best Practice for Genomics Research and Biobanking in Africa**
  — published openly on **Open Research Africa**; has influenced national ethics
  guidelines (Ethiopia, Uganda, South Africa) and the WEF genomic-data-policy framework,
  and is cited in 30+ publications.
- **Data-sovereignty / Ubuntu-ethics critique of GA4GH and FAIR** — a body of African
  scholarship arguing that global open-sharing principles must align with African
  community values and law; directly relevant to how [[FAIR Principles]] and [[GA4GH]]
  are reinterpreted in African contexts (already gestured at in the vault's Global South
  perspective).
- **Open Research Africa** — Science for Africa Foundation + F1000 open publishing
  platform for African research outputs.

---

## 5. Network & connectivity infrastructure **[P]**

| Infrastructure | Scope | Relevance | Conf. |
|---|---|---|---|
| **UbuntuNet Alliance** | Eastern & Southern Africa | Regional R&E network backbone | [P] |
| **WACREN** | West & Central Africa | Regional R&E network | [P] |
| **ASREN** | Arab/North Africa | Regional R&E network | [P] |
| **AfricaConnect** (EU-funded) | Continental | Funds/links the above R&E networks | [P] |
| **TENET / SANReN** | South Africa | National R&E network (best-developed) | [P] |

> R&E connectivity has improved markedly via AfricaConnect, but large neuroimaging
> transfers and federated multi-site studies remain constrained outside the best-connected
> nodes (notably South Africa). These are connectivity infrastructure, **not**
> open-neuroscience data infrastructure — out of scope as vault nodes, context only.

---

## 6. International platforms used by African researchers **[P]**

| Platform | Regional usage | Conf. |
|---|---|---|
| **EGA** | H3Africa Archive built on EGA architecture; controlled-access deposits | [V] |
| **Open Research Africa** | Primary African open-publishing route | [V] |
| **OpenNeuro / DANDI** | Very few African-origin deposits identified | [P] |
| **Zenodo / OSF** | Used for code, training materials, some data | [P] |
| **GA4GH frameworks** | Referenced and critiqued in African genomics governance | [V] |

---

## 7. Key challenges & gaps **[V]** (from Eyitayo et al. 2025 + corroborating sources)

The African neuroscience community itself ranked the barriers to FAIR brain data, in
priority order: **technical, economic, socio-cultural, then ethical/legal.**

- **Technical:** neuroimaging-equipment scarcity (concentrated in capitals/private
  hospitals), storage/compute, data-transfer capacity, bioinformatics skills.
- **Economic:** funding scarcity and dependence on external (NIH/Wellcome) support;
  sustainability after grant cycles.
- **Socio-cultural:** community trust, consent models, the need to integrate computer
  science into neuroscience/psychiatry/psychology curricula.
- **Ethical/legal:** cross-border data-transfer law, data sovereignty, ethics-review
  infrastructure of variable maturity, the tension between global open-sharing norms and
  African community/legal values.
- **Structural:** brain drain; the concentration of output in ~5 countries; near-total
  absence of African populations in global neuroimaging repositories.

### Summary gap matrix

| Domain | Status |
|---|---|
| Genomics open-data infrastructure | 🟡 Partial — H3Africa is real and influential |
| Genomics governance frameworks | 🟢 Good — continentally led, globally cited |
| Open neuroimaging datasets | 🔴 Critical gap — essentially none well established |
| Neuroscience-specific FAIR capacity | 🟠 Emerging — ABDN-led, early |
| Cross-border interoperability | 🔴 Weak — governed by divergent national law |
| R&E network connectivity | 🟡 Partial — improving via AfricaConnect, uneven |
| Representation in global brain data | 🔴 Critical gap |

---

## 8. Emerging efforts (2020s) **[V/P]**

- **ABDN + African Brain Data Science Academy** (Kavli/IBRO) — ongoing capacity building. **[V]**
- **BRIDGE African regional workshops** (Marrakesh 2025, Johannesburg 2025) — already
  reflected in the vault's [[BRIDGE]] and Global South coverage. **[V]**
- **AfricaBP (African BioGenome Project)** — USD ~1bn/10yr genomics ambition; biodiversity
  + human; relevant to data-sovereignty/benefit-sharing policy (Nagoya Protocol). **[P]**
- **Disease-specific consortia** (African Dementia Consortium, African Stroke
  Organization) generating cohort data of high value if opened. **[P]**

---

## 9. Triage for the vault (inclusion-test view)

Applying the vault's bar (open *neuroscience* data infrastructure; real edges to existing
nodes; not merely regional presence):

**Strongest candidates (verify, likely in scope):**
- [ ] **ABDN** — already a node. No action beyond keeping it current.
- [ ] **CAMERA / AfNiA cluster** — the strongest *neuroscience-specific* candidate set from this audit, and the one that clears Test 3 most cleanly. Recommended node shape after the 2026-06 status check: **CAMERA** as the anchor **network** node (durable parent: CAMERA → AfNiA, SPARK, SWIM, CONNExIN), with **AfNiA** as an emerging-archive node OR prose (it is an active initiative with one public release, not yet a live general repository). **BraTS-Africa** (on TCIA, NIfTI-converted — edge to [[NIfTI]]) and the **Nigerian MRI dataset** (brainlife.io) are the concrete dataset candidates. Edges to [[MNI]]/[[CONP]] via Anazodo/McGill. MAI Lab and the training programmes are prose. Starting with CAMERA + BraTS-Africa is the cleanest first step.
- [ ] **H3Africa** — **DECIDED (2026-06): prose only, not a node** (genomics, not neuroscience; see §4.1). Optional single exception: the H3Africa *governance framework* as a cross-domain governance node, but recommended as prose unless cited by a neuroscience-domain node.
- [ ] **IBRO-ARC** — connects to existing [[IBRO]]; likely a sub-section/prose mention
  rather than a standalone node.

**Borderline / prose-only:**
- [ ] SONA, TReND in Africa, AMARI, African neuroscience ALLIANCE, AfDC, ASO, SANS —
  capacity/training/society bodies. Name in a proposed **Africa section of [[Global South]]**;
  promote to nodes only if one produces open-data infrastructure or holds a dataset.
- [ ] H3ABioNet, the three biorepositories — strong but genomics-general; prose unless a
  genomics-infrastructure policy is adopted.

**Out of scope as nodes (context only):**
- [ ] R&E networks (UbuntuNet, WACREN, ASREN, AfricaConnect, TENET/SANReN) — connectivity,
  not open-neuroscience data infrastructure.
- [ ] National health-statistics/EHR systems — health-data infrastructure, fail Test 2.

**Proposed perspective addition:**
- [ ] An **Africa section within [[Global South]]** (not a standalone perspective yet),
  mirroring the proposed Latin America & Caribbean section. Anchor it on [[ABDN]] (already
  a node) plus [[IBRO]] and [[BRIDGE]] (already nodes), which means — unlike Latin
  America — this section can be written **now** from existing nodes, with the neuroimaging
  (CAMERA/AfNiA), genomics (H3Africa), and capacity layers as prose. This is the
  lowest-cost, highest-value action from this audit.

---

## 10. Audit notes & methodology

### Scope
The African continent (54 countries) as of June 2026. Companion to the *Central America &
Caribbean Landscape Audit (v1.0)*.

### Data collection (this draft)
- Peer-reviewed landscape literature (Eyitayo et al. 2025; Nature Communications 2023
  West/Southern Africa perspective; PMC neuroscience-in-Africa reviews).
- Primary institutional sources (H3Africa, H3ABioNet, IBRO-ARC, Kavli Foundation, TReND).
- Existing vault coverage (ABDN, IBRO, BRIDGE, Global South perspective).

### Limitations (significant — read before using)
- **Not exhaustive and not evenly covered.** 54 countries; this draft is weighted to the
  most research-active and best-documented.
- **Country-level detail is largely [P]/[?]** and must be verified before any node creation.
- **Neuroimaging specifics are now anchored** (CAMERA/AfNiA/BraTS-Africa verified this pass), but **country-level breadth beyond Nigeria/South Africa remains thin** and the AfNiA archive's current open-access state (vs planned) should be confirmed before treating it as a live repository node.
- **Output figures are dated** (the ~0.36% figure is old) and should be refreshed.
- **Francophone, Lusophone, and Arabic-language sources are under-represented** in this pass.
- **No access points were independently tested.**

### Priority next steps
1. Verify and, if confirmed, create the **Africa section of [[Global South]]** from existing
   nodes (ABDN, IBRO, BRIDGE) — actionable now.
2. The **H3Africa scope question is DECIDED (2026-06): prose only, not nodes** (genomics infrastructure, outside the vault's neuroscience-data-infrastructure boundary; admitting it triggers the genomics-category precedent problem). Optional single exception: the H3Africa governance framework as a cross-domain governance node. Revisit only if the vault deliberately broadens scope to genomics infrastructure.
3. The **open African neuroimaging** question is now substantially answered (CAMERA/AfNiA cluster); remaining work is confirming AfNiA's live access status and searching for non-Nigerian datasets (Ghana, Ethiopia, South Africa).
4. Refresh dated bibliometric figures before publication or article use.

---

*Prepared for evaluation by the OpenNeuroscience.org community. Corrections and additions
especially welcome — this draft is explicitly incomplete and confidence-tagged.*
*Companion to: "Open Neuroscience & Health Data Sharing Initiatives in Central America and
the Caribbean (v1.0)". Licensed CC BY 4.0.*
