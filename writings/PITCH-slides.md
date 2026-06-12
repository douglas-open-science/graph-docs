---
title: The Open Neuroscience Graph
subtitle: openneuroscience.org
author: Data Analysis Core, Paris Brain Institute
---

<!--
DERIVED SLIDE FILE. Source of truth for prose is PITCH.md.
Each slide is bullets + diagram; the full prose lives in ::: notes ::: blocks
(speaker notes, shown in presenter view / notes export, hidden on the slide).
Built to PDF via build-slides.sh. Not published online.
-->

# Part 1 — Why the graph, and how to use it

*For researchers, data stewards, policymakers, and infrastructure planners.*

---

## Open science

- **Transparency** — open methods, data, code; as open as possible
- **Reproducibility** — others can verify, repeat, reuse
- **Collaboration** — participation across labs, disciplines, society
- **Collective benefit** — knowledge serves the public good
- **Equity** — ability to contribute and benefit is shared

For research data, these values become concrete in **FAIR**.

```mermaid
graph LR
  os([open science]) --> trans([transparency])
  os --> repro([reproducibility])
  os --> collab([collaboration])
  os --> benefit([collective benefit])
  os --> equity([equity])
```

::: notes
Open science rests on five principles. Transparency: outputs and the processes behind them should be as open as possible, as closed as necessary, and FAIR. Reproducibility: open methods, data, and code let others verify, repeat, and reuse the work. Collaboration: accessible outputs open the work to participation across labs, disciplines, and society. Collective benefit: knowledge should serve the public good. Equity: the ability to contribute and benefit should be shared, not confined to the best-resourced. For research data, these values become concrete in the FAIR principles.
:::

---

## FAIR data

- **Findable** · **Accessible** · **Interoperable** · **Reusable**
- The operational core of open science for data
- What lets a dataset be discovered, retrieved, combined, reused
- Funders, repositories, and infrastructure all point to it

```mermaid
graph LR
  fair([FAIR data]) --> f([Findable])
  fair --> a([Accessible])
  fair --> i([Interoperable])
  fair --> r([Reusable])
```

::: notes
FAIR sets out that data should be Findable, Accessible, Interoperable, and Reusable. It is the operational core of open science for data: what lets a dataset be discovered, retrieved, combined, and reused rather than left unusable on one lab's drive. Funders, repositories, and infrastructure all point to it.
:::

---

## FAIR is fifteen guidelines

- Each letter breaks into numbered, measurable sub-principles
- Fifteen in all — where FAIR becomes concrete infrastructure
- Identifier systems, metadata standards, protocols, vocabularies, repositories

```mermaid
graph LR
  fair([FAIR data]) --> f([Findable])
  fair --> a([Accessible])
  fair --> i([Interoperable])
  fair --> r([Reusable])

  f --> fl["F1: persistent ID<br/>F2: rich metadata<br/>F3: metadata names ID<br/>F4: indexed and searchable"]
  a --> al["A1: standard protocol<br/>A1.1: open protocol<br/>A1.2: authentication<br/>A2: metadata persists"]
  i --> il["I1: formal language<br/>I2: FAIR vocabularies<br/>I3: qualified links"]
  r --> rl["R1: rich attributes<br/>R1.1: clear licence<br/>R1.2: provenance<br/>R1.3: community standards"]
```

::: notes
Each letter breaks into numbered, measurable sub-principles, fifteen in all, where FAIR becomes concrete infrastructure. Findable: persistent identifiers (F1), rich metadata (F2), metadata naming the data's identifier (F3), indexing in a searchable resource (F4). Accessible: a standard retrieval protocol (A1) that is open (A1.1) and supports authentication where needed (A1.2), with metadata that persists when the data does not (A2). Interoperable: a formal knowledge-representation language (I1), FAIR vocabularies (I2), qualified links to other data (I3). Reusable: rich attributes (R1), a clear licence (R1.1), detailed provenance (R1.2), community standards (R1.3). Compliance means meeting all fifteen.

Source: Wilkinson et al. (2016), "The FAIR Guiding Principles for scientific data management and stewardship," Scientific Data 3:160018, doi:10.1038/sdata.2016.18, as articulated by GO FAIR.
:::

---

## Protecting people

- Research data describes people — privacy, protection from misuse
- Brain data: biometric, identifying, reveals health, cannot be recalled
- **Transparency** · **Purpose limitation** · **Data minimisation** · **Security** · **Accountability**

```mermaid
graph LR
  protect([protect people]) --> trans([transparency])
  protect --> purp([purpose limitation])
  protect --> minim([data minimisation])
  protect --> sec([security])
  protect --> acct([accountability])
```

::: notes
Research data describes people, who have a right to privacy and to protection from misuse of their data. Brain data raises the stakes: a scan is biometric and uniquely identifying, can reveal health conditions, and cannot be recalled once leaked. The interests of the individual come before the convenience of openness.

This has its own compass. Several principles recur across data-protection frameworks. Transparency: people know how their data is used and by whom. Purpose limitation: data is used only for what it was collected for. Data minimisation: collect and keep only what is needed. Security: data is protected against breach and misuse. Accountability: someone is responsible for upholding this. These echo Article 5 of the EU GDPR, the most widely adopted articulation of data-protection principles.
:::

---

## Two forces, one landscape

- Open science and protecting people pull in different directions
- Both run through the same three channels: **law, policy, standards**
- The result is one dense landscape a researcher must navigate
- Rules differ by country

```mermaid
graph LR
  os([open science]) --> law([law])
  os --> policy([policy and practice])
  os --> std([standards])

  protect([protect people]) --> law
  protect --> policy
  protect --> std

  law --> l1(["open-access mandates,<br/>GDPR, HIPAA"])
  policy --> p1(["sharing policies,<br/>consent, ethics review"])
  std --> s1(["FAIR, repositories,<br/>controlled access"])
```

::: notes
Open science and protecting people pull in different directions but run through the same three channels: law, policy, and standards. Open science moves through funder mandates and open-access law, sharing policies, and standards like FAIR. Protecting people moves through data-protection law, consent and ethics review, and controlled-access standards. They share the same machinery, often at once.

The result is one dense landscape. In law, GDPR treats health, genetic, and biometric data as a special category, prohibited unless a specific basis applies, while open-access mandates require deposit; in the US, HIPAA governs protected health information. In policy, consent and ethics review limit what may be done while sharing policies push the other way. In standards, the answer is rarely fully open or closed but controlled access: data available under conditions. De-identifying a brain scan does not reliably make it legally anonymous, so data often stays personal after names are stripped. A researcher must satisfy both forces at once, and the rules differ by country.
:::

---

## The Open Neuroscience Graph

- A **knowledge graph**: nodes (entities) joined by named edges (relationships)
- Curated, openly accessible; standards, repositories, governance, policies
- Exposed through several site features:
  - **Perspectives** — by country/region, theme/domain, practice
  - **Linked nodes and backlinks** — walk the map both ways
  - **Interactive graph view** — local and global, shapes and colours
  - **Tags** — `type/` and `domain/`, driving live filtering
  - **Search, Glossary, Vocabulary** pages

::: notes
The answer is a knowledge graph: a model of a field as nodes (the entities, standards, repositories, governance bodies, policies) joined by named edges (the relationships between them). Instead of a list of resources, it captures how they actually connect, so the structure of the field becomes something you can read and follow.

The Open Neuroscience Graph applies this to open neuroscience: a curated, openly accessible graph of the standards, repositories, governance bodies, and policies that shape the field, with every relationship between them named.

Perspectives are curated views, three kinds: country and region (France, Germany, the Netherlands, the UK, Japan, Australia, Scandinavia, the Global South); theme or domain (genomics, neuroimaging, reproducibility, clinical trials, rare disease); practice (sharing your data, study registration and data management, data description and discoverability, open access publishing). Linked nodes and backlinks walk the map both ways. The interactive graph view renders connections visually. Tags drive filtering. Search, a Glossary, and a Vocabulary page round it out.
:::

---

## Depositing genomic data

- Two axes settle deposit: **pipeline stage** (format) and **access tier**
- Same logic, mirrored regional archives: EU vs US
- One asymmetry: US has an open expression archive (GEO), Europe does not

```mermaid
graph LR
  start([Genomic data])
  start --> eu([EU])
  start --> us([USA])

  eu -->|raw reads| eu_fastq([FASTQ])
  eu -->|aligned reads| eu_bam([SAM-BAM-CRAM])
  eu -->|variants| eu_vcf([VCF])
  eu -->|expression| eu_tsv([TSV])

  us -->|raw reads| us_fastq([FASTQ])
  us -->|aligned reads| us_bam([SAM-BAM-CRAM])
  us -->|variants| us_vcf([VCF])
  us -->|expression| us_tsv([TSV])

  ena([ENA])
  ega([EGA])
  eva([EVA])
  sra([SRA])
  dbgap([dbGaP])
  dbsnp([dbSNP])
  geo([NCBI GEO])

  eu_fastq -->|public| ena
  eu_fastq -->|controlled| ega
  eu_bam -->|public| ena
  eu_bam -->|controlled| ega
  eu_vcf -->|public| eva
  eu_vcf -->|controlled| ega
  eu_tsv -->|controlled| ega

  us_fastq -->|public| sra
  us_fastq -->|controlled| dbgap
  us_bam -->|public| sra
  us_bam -->|controlled| dbgap
  us_vcf -->|public| dbsnp
  us_vcf -->|controlled| dbgap
  us_tsv -->|public| geo
  us_tsv -->|controlled| dbgap
  geo -.->|brokers raw reads| sra
```

::: notes
In genomics, two axes settle deposit: the data's pipeline stage, carried by its format (raw reads in FASTQ, aligned reads in SAM-BAM-CRAM, variants in VCF, expression in TSV), and its access tier (open, or controlled when re-identification is a risk). The same logic runs into mirrored regional archives: EU to ENA / EVA / EGA, US to SRA / dbSNP / dbGaP. One asymmetry: the US has an open expression archive (GEO), Europe does not.

GEO spans functional genomics, not just expression, and brokers raw reads to SRA (the dotted edge); EGA and dbGaP take any human data type under controlled access, so every controlled route converges on them. The diagram shows the typical primary route per format, not exclusive acceptance. Japan's DDBJ is the third INSDC partner for raw reads, kept to speech to preserve the mirror.
:::

---

## Staying current

- The hard part: finding the *right* repository as rules change
- OpenNeuro was removed from the French trusted list, April 2025
- The node records the change and links to the France perspective
- A maintained graph corrects a stale instinct a static list would not

```mermaid
graph TD
  you([your French fMRI study]) -->|the obvious repository| on([OpenNeuro])
  on -.->|node flags: removed from FR trusted list, Apr 2025| fr([France perspective])
  fr -->|points to the compliant route| pn([Public-nEUro])
```

::: notes
The hard part is finding the right repository as the rules change. OpenNeuro is the obvious choice, and a French researcher acting on habit would deposit there. But in April 2025 it was removed from the French list of trusted repositories. The OpenNeuro node records the change and links to the France perspective, which points to the compliant route. A maintained, connected graph corrects a stale instinct that a static list would not: the status lives on the node you would visit, and the redirect is one click away.
:::

---

## Does the infrastructure connect countries?

- Two countries reach interoperability by different national routes
- France: centralised (Health Data Hub → SNDS)
- Netherlands: federated (HDAB-NL → Lifelines cohort)
- Both adopt the same standards: **FHIR** (exchange), **OMOP CDM** (research)
- Shared model lets the two datasets be combined directly

```mermaid
graph TD
  ehds([EHDS regulation])

  ehds -->|access body, France| hdh([Health Data Hub])
  hdh -->|centralised data asset| snds([SNDS])
  snds -->|exchange format| frfhir([FHIR])
  frfhir -->|common data model| fromop([OMOP CDM])

  ehds -->|access body, Netherlands| hri([HDAB-NL])
  hri -->|federated data holder| lifelines([Lifelines cohort])
  lifelines -->|exchange format| nlfhir([FHIR])
  nlfhir -->|common data model| nlomop([OMOP CDM])

  fromop -->| | comb([enriched dataset])
  nlomop -->| | comb
```

::: notes
A policymaker needs to know whether a regulation has real infrastructure behind it, and whether it connects countries. The graph shows two countries reaching interoperability by different national routes. In France, EHDS access runs through the Health Data Hub to the SNDS, a centralised national claims database. In the Netherlands it runs through HDAB-NL, the access body built by Health-RI, to a federated holder such as the Lifelines cohort. The two stacks rest on different models, one centralised, one federated, yet both adopt the same EHDS-designated standards: FHIR to exchange records (primary use) and OMOP CDM to structure them for research (secondary use). Because both datasets are expressed in the same OMOP structure, they can be combined directly.
:::

---

## The data mandate

- EU open science mandate: FAIR data + data-management plan
- EU arm: EC → EOSC → FAIR, federating national repositories (RDG)
- France mirrors from below: Ouvrir la Science → CoSO → same RDG
- Mandate is continuous from Brussels to the national level

```mermaid
graph TD
  ec([EC Open Science Policy]) -->|implements| eosc([EOSC])
  eosc -->|implements| fair([FAIR Principles])
  eosc -->|harvests| rdg([Recherche Data Gouv])

  coso([CoSO]) -->|implements| ols([Ouvrir la Science])
  ols -->|"relatedTo<br/>(aligns with)"| eosc
  ols -->|recommends| rdg
```

::: notes
The EU's open science mandate requires FAIR data and a data-management plan of every Horizon Europe project, resting on infrastructure that already reaches the national level. The EC Open Science Policy implements EOSC, the EU's federated data infrastructure, which implements the FAIR Principles and federates national repositories such as Recherche Data Gouv. France mirrors this from below: Ouvrir la Science, implemented by the CoSO committee, aligns with EOSC and routes researchers to that same Recherche Data Gouv. The EU arm and the French plan land on the same repository, so the mandate is continuous from Brussels to the national level.
:::

---

## The publication mandate

- Same mandate requires immediate open-access publication
- EU arm: EC → Plan S (cOAlition S), monitored by OpenAIRE
- France mirrors: Ouvrir la Science → HAL, harvested by OpenAIRE
- OpenAIRE is where the French and EU routes meet

```mermaid
graph TD
  ec([EC Open Science Policy]) -->|implements| plans([Plan S])
  plans -->|governedBy| coas([cOAlition S])
  plans -->|monitored by| oa([OpenAIRE])

  ols([Ouvrir la Science]) -->|mandates OA via| hal([HAL])
  hal -->|harvested by| oa
```

::: notes
The same mandate requires immediate open-access publication, on the same EU-to-national pattern. The EC Open Science Policy implements Plan S, the open-access framework run by the cOAlition S funder coalition, with OpenAIRE monitoring compliance. France mirrors it: Ouvrir la Science mandates open access through HAL, the national publication archive, whose metadata OpenAIRE harvests. OpenAIRE is where the French and EU publishing routes meet.
:::

---

## The assessment mandate

- A third arm changes how research is *judged*
- The Commission **endorses** community-led declarations, not builds them
- EC endorses DORA and CoARA; CoARA implements DORA
- `endorses`-not-`implements`: community-led, Commission aligns

```mermaid
graph TD
  ec([EC Open Science Policy]) -->|endorses| dora([DORA])
  ec -->|endorses| coara([CoARA])
  coara -->|implements| dora
  barcelona([Barcelona Declaration]) -->|relatedTo| dora
  barcelona -->|relatedTo| coara
```

::: notes
A third arm changes how research is judged, moving evaluation away from journal metrics toward open practices. Here the Commission endorses community-led declarations rather than building infrastructure. The EC Open Science Policy endorses DORA, the founding declaration on research assessment, and CoARA, its European operationalisation, which implements DORA's principles. The Barcelona Declaration on open research information relates to both. The endorses-not-implements distinction marks assessment reform as community-led, with the Commission aligning rather than controlling.
:::

---

## Is this standard safe to adopt?

- See who governs a standard and how widely it is used, in one view
- Edges lead up to governing body and endorsing network
- BIDS and NWB converge on the same endorser, INCF
- DANDI requiring both marks it a dual-standard archive

```mermaid
graph TD
  datalad([DataLad])
  on([OpenNeuro]) -->|implements| datalad
  on -->|requires| bids([BIDS])
  dandi([DANDI]) -->|requires| bids
  dandi -->|requires| nwb([NWB])
  bids -->|governedBy| sg([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  nwb -->|governedBy| nwbwg([NWB Working Group])
  nwb -->|endorsedBy| incf
```

::: notes
A planner weighing a standard needs to see who governs it and how widely it is used before committing. Edges lead up from each standard to its governing body and endorsing network, and up from the repositories that require it. BIDS and NWB converge on the same endorser, INCF, and DANDI requiring both marks it a dual-standard archive. Adoption and governance are visible in one view.
:::

---

## One graph, many questions

- The walks cross the same graph from different angles
- Shared nodes: researcher and planner both pass through BIDS
- One structure answers "where do I deposit?", "does the infrastructure exist?", "is this standard safe to adopt?"
- A data steward uses the same walks to advise researchers

::: notes
The walks cross the same graph from different angles, touching shared nodes: the researcher and planner both pass through BIDS; the researcher and policymaker both descend from a requirement to the repository and standard that satisfy it. One structure answers "where do I deposit?", "does the infrastructure exist?", and "is this standard safe to adopt?". A data steward uses the same walks to advise researchers.

The next part is for those who want to know how it is built, and how to contribute or build their own.
:::

---

# Part 2 — How the graph is built and maintained

*For those who might contribute to the graph, fork it, or build something like it.*

---

## Nodes have edges, not lists

- Every entity is a node carrying labelled relationships
- A repository implements a standard, requires a format, endorses a principle
- Inclusion bar: a node earns its place only with at least one real connection

```mermaid
graph BT
  repo([OpenNeuro]) -->|requires| bids([BIDS])
  repo -->|implements| datalad([DataLad])
  bids -->|governedBy| sg([BIDS Steering Group])
  orphan([unconnected entity])
```

::: notes
Every entity, a format, repository, consortium, or policy, is a node carrying labelled relationships to its neighbours. A repository does not sit in a list; it implements a standard, requires a format, endorses a principle. This is also the inclusion bar: a node earns its place only if it generates at least one real connection. An unconnected node says nothing about how the field is organised.
:::

---

## Edges point to authority

- Each connection written once, in the dependent node, pointing upward
- Keeps each fact in one place; stops unreadable hubs
- Models dependence honestly, specific to general
- Reverse links surface automatically as **backlinks**

```mermaid
graph BT
  o([OpenNeuro]) -->|requires| bids([BIDS])
  n([NEMAR]) -->|implements| bids
  d([DANDI]) -->|requires| bids
  bids -.->|backlink, automatic| o
```

::: notes
Each connection is written once, in the dependent node, pointing toward the standard, authority, or parent it depends on. A repository states that it implements a standard; the standard never lists its implementers.

This keeps each fact in one place, with one thing to write and one to correct. It stops central entities (BIDS, an identifier system, a national authority) from accumulating hundreds of outward edges and becoming unreadable hubs. And it models dependence honestly, from the specific to the general. Relationships stay visible from both ends: the graph surfaces reverse links as backlinks, so BIDS shows everything that implements it without having claimed any of it.
:::

---

## Edges compose into principles

- Edges chain: infrastructure resolves into the principle it serves
- OpenNeuro → BIDS; DANDI → NWB; both → INCF → FAIR
- The route runs through INCF deliberately (advocacy is its mission)
- The shared principle emerges from local, single-step dependencies

```mermaid
graph BT
  on([OpenNeuro]) -->|requires| bids([BIDS])
  dandi([DANDI]) -->|requires| nwb([NWB])
  bids -->|governedBy| sgb([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  nwb -->|governedBy| sgn([NWB Working Group])
  nwb -->|endorsedBy| incf
  incf -->|advocates| fair([FAIR principles])
```

::: notes
Because edges point upward, they chain: follow them far enough and concrete infrastructure resolves into the principle it serves. OpenNeuro requires BIDS; DANDI requires NWB. Each standard is governedBy its own body and endorsedBy INCF, and INCF advocates the FAIR principles. The route runs through INCF deliberately: advocating open and FAIR neuroscience is its defining mission, so its advocates edge carries weight a steering group's would not. No node knows the apex; the shared principle emerges from local, single-step dependencies.
:::

---

## A node is a plain text file

- One Markdown file: YAML frontmatter + short body
- Frontmatter: name, website, status, parent, `type/` and `domain/` tags, `verified`
- Body: Overview, Connections (labelled edges), Resources
- Anyone who can edit text can contribute a node

```yaml
---
name: Brain Imaging Data Structure
aliases:
  - BIDS
website: https://bids.neuroimaging.io
status: active
founded: 2016
parent_org: BIDS Steering Group
tags:
  - type/datamodel       # directory + shape + colour
  - domain/multimodal    # research area, used for filtering
verified: true
last_reviewed: 2026-06-01
---
```

::: notes
Every node is a single Markdown file: a YAML frontmatter header and a short body. The frontmatter holds name and aliases, website, status and founding year, parent organisation, the type/ and domain/ tags, and a verified flag with the date last checked against primary sources. Anyone who can edit a text file can read, check, or contribute a node. The body has three sections: Overview (a 3-6 sentence plain-language summary), Connections (the labelled edges, e.g. governedBy: BIDS Steering Group), and Resources (primary-source URLs).
:::

---

## How it is built and run

- Plain text and open tooling, transferable by design
- Maintainer writes notes in Obsidian; Claude structures them
- Maintainer curates in VS Code — the human gate before commit
- GitLab → Quartz → Pages → Matomo
- The git diff at each commit is the final review surface

```mermaid
graph TD
  maint([Maintainer]) -->|writes raw notes| notes([Obsidian<br/>Raw notes])
  notes -->|scope & evaluate| claude([Claude])
  claude -->|write nodes| nodes([Obsidian<br/>Structured node])
  claude -.->|curate| nodes
  nodes -->|review| vsc([VS Code<br/>any maintainer curates])
  vsc -->|commit| gl([GitLab])
  gl -.->|change log| vsc
  gl -->|build| quartz([Quartz])
  quartz -->|deploy| pages([GitLab Pages])
  pages -->|measure| matomo([Matomo analytics])
```

::: notes
The stack is plain text and open tooling. The maintainer writes rough notes as Markdown in Obsidian. Claude scopes and evaluates them and writes them back as structured nodes in the real vault format. The maintainer reviews and curates each node in VS Code, the human gate every change passes before commit. From there the flow is mechanical: commit to GitLab, build with Quartz, serve through GitLab Pages, measure with Matomo. Claude assists only before publication; the maintainer authors the notes and validates at the gate.

Because everything lives in Git, the GitLab-VS Code link runs both ways: any maintainer, on any machine, can clone or pull the vault, so the gate is not tied to one person or place. The git diff at each commit is itself the final review surface. The project is transferable by design.
:::

---

## Curated and plain

- **Curated, not comprehensive** — demonstrated adoption + a real connection
- **Plain language** — every entry reads in two minutes
- The goal is orientation, not documentation

```mermaid
graph TD
  subgraph kept [in the graph]
    a([BIDS]) --- b([OpenNeuro])
    b --- c([INCF])
  end
  x([individual dataset])
  y([university, no infra])
  b -. left as prose .-> x
  c -. left as prose .-> y
```

::: notes
Curated, not comprehensive: inclusion requires demonstrated adoption and a real connection to the rest of the vault, keeping the graph readable rather than exhaustive. Plain language: every entry reads in two minutes for a neuroscientist who is not a data specialist. The goal is orientation, not documentation.
:::

---

## Inclusion criteria

- **1. Domain scope** — operates in a neuroscience data domain
- **2. Type-appropriate function** — clears the bar for its kind
- **3. Edge generation** — at least one labelable connection
- **4. Participation is not enough** — endorsing/belonging does not substitute
- **5. Precedent** — would adding it commit the vault to all of its kind?
- **6. Removal** — would deleting it leave a dangling link?

```mermaid
graph TD
  start([candidate]) --> t1([in scope?])
  t1 -->|no| out([not included])
  t1 -->|yes| t2([existing type?])
  t2 -->|no| out
  t2 -->|yes| t3([1+ edge?])
  t3 -->|no| out
  t3 -->|yes| t4([precedent ok?])
  t4 -->|no| out
  t4 -->|yes| node([node])
```

::: notes
A node earns its place only by passing six tests, in order. 1. Domain scope: operates in a neuroscience data domain. 2. Type-appropriate function: clears the bar for its kind (a repository holds data; an institute operates open infrastructure, not just research). 3. Edge generation: produces at least one labelable connection. 4. Participation is not enough: endorsing or belonging does not substitute for tests 1-3. 5. Precedent: would adding it commit the vault to every other entity of the same kind? 6. Removal: if deleted, would any node be left with a dangling link?
:::

---

## Types: shapes and colours

- **Actors** — circle, pink-purple (do research)
- **Standards** — square, blue (encode data)
- **Resources** — diamond, teal (store and process)
- **Governance** — triangle, vermillion (coordinate and regulate)
- Shape and colour are redundant channels (colour-vision safe)

<svg viewBox="0 0 760 130" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif" font-size="15">
  <circle cx="60" cy="45" r="26" fill="#a04880"/>
  <text x="60" y="100" text-anchor="middle" font-weight="bold">Actors</text>
  <text x="60" y="120" text-anchor="middle" fill="#555">circle</text>
  <rect x="222" y="19" width="52" height="52" fill="#0072b2"/>
  <text x="248" y="100" text-anchor="middle" font-weight="bold">Standards</text>
  <text x="248" y="120" text-anchor="middle" fill="#555">square</text>
  <rect x="410" y="19" width="52" height="52" fill="#009e73" transform="rotate(45 436 45)"/>
  <text x="436" y="100" text-anchor="middle" font-weight="bold">Resources</text>
  <text x="436" y="120" text-anchor="middle" fill="#555">diamond</text>
  <polygon points="624,16 654,72 594,72" fill="#d55e00"/>
  <text x="624" y="100" text-anchor="middle" font-weight="bold">Governance</text>
  <text x="624" y="120" text-anchor="middle" fill="#555">triangle</text>
</svg>

::: notes
Every node carries a type/ tag fixing its directory, graph-view shape, and colour: Actors that do research (circle, pink-purple), Standards that encode data (square, blue), Resources that store and process it (diamond, teal), Governance that coordinates and regulates it (triangle, vermillion). Shape and colour are redundant channels, so the graph stays readable under colour-vision deficiency. A node may carry a second type when it plays two roles.

The types, by directory: Actors — institute, consortium, programme, biobank, facility. Standards — fileformat, ontology, datamodel, protocol. Resources — repository, tool. Governance — policy, principles, network, working-group, authority.
:::

---

## Domain tags

- Each data-facing node carries a `domain/` tag for its research area
- Cross-domain governance and regulatory entities carry none
- Tags drive filtering: every perspective and domain view is a query

```mermaid
graph TD
  repo([OpenNeuro])
  t1(["#type/repository"]) -.- repo
  t2(["#domain/neuroimaging"]) -.- repo
```

::: notes
Each data-facing node carries a domain/ tag for the research area it serves. Cross-domain governance and regulatory entities carry none. Tags drive filtering: every perspective and domain view is a query over them. Domains: neuroimaging, electrophysiology, genomics, bioimaging, behavior, clinical, health, reproducibility, multimodal.
:::

---

## Predicates label every edge

- Every edge labelled from a controlled predicate vocabulary
- **FAIRsharing** — data-flow terms (accepts, implements, outputs, extends)
- **schema.org / Dublin Core** — structural terms (isPartOf, fundedBy, requires)
- **Custom** — governance terms (governedBy, endorsedBy, advocates, ...)

```mermaid
graph BT
  on([OpenNeuro]) -->|accepts| bids([BIDS])
  nidm([NIDM]) -->|extends| bids
  bids -->|governedBy| sg([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  dandi([DANDI]) -->|fundedBy| brain([NIH BRAIN])
```

::: notes
The dependent node writes the edge, pointing toward the authority or standard, labelled from a controlled predicate vocabulary composited from three sources: FAIRsharing for data-flow terms (accepts, implements, outputs, extends), schema.org and Dublin Core for structural terms (isPartOf, memberOf, fundedBy, requires), and custom governance terms where none exists (governedBy, endorsedBy, operatedBy, producedBy, nationalNodeOf, registeredIn, advocates).

Two of the three sources are themselves nodes in the graph: data-flow and structural predicates come from FAIRsharing, schema.org, and Dublin Core; governance predicates are custom. The full predicate list and examples are on the vault's Vocabulary page.
:::

---

## Built to be found

- Registered for discovery: FAIRsharing, bio.tools, w3id, Zenodo DOI
- Two targets are themselves nodes (registries the vault catalogues)
- The graph's own discoverability uses the same `registeredIn` predicate

```mermaid
graph TD
  ong([Open Neuroscience Graph]) -->|registeredIn| fs([FAIRsharing])
  ong -->|registeredIn| bt([bio.tools])
  ong -->|registeredIn| w3([w3id])
  ong -->|registeredIn| zen([Zenodo DOI])
```

::: notes
The graph is registered for discovery: a FAIRsharing record, a bio.tools entry, a permanent w3id identifier, and a Zenodo DOI for citation. Two targets are themselves nodes (FAIRsharing and bio.tools are registries the vault catalogues), so the graph's own discoverability uses the same registeredIn predicate it applies to any dataset or identifier.
:::

---

## Where it lives

- Site: **openneuroscience.org**
- Repository: **gitlab.com/icm-institute/dac/opensciencegraph**
- DOI: **10.5281/zenodo.20181900**
- More than 300 nodes; greatest depth in European and French context
- Contributions via GitLab are welcome

::: notes
The graph is open. If an entity is missing, a connection is wrong, or a perspective needs updating, contributions via GitLab are welcome. Adding a node or correcting a link takes a text editor and a merge request.

More than 300 nodes across Actors, Standards, Resources, and Governance, with geographic and thematic Perspectives. Greatest depth in European and French context; contributions expanding coverage elsewhere are welcome.
:::

---

# Maintained by the Data Analysis Core, Paris Brain Institute
