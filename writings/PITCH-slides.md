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

*For researchers, data stewards, policymakers, and anyone finding their way through open neuroscience.*

---

## A field shaped by principles

- **Researchers & engineers** create open knowledge with data standards & data repositories
- **Lawyers & ethicists** protect the individual, creating regulations such as the GDPR, HIPAA, and French health codes
- **Nations & regions** defend security & sovereignty with national & regional laws

```mermaid
graph TD
  wg([working groups]) .-> r
  wg .-> l
  wg .-> s

  r([researchers, engineers]) -->|open knowledge| fair([data standards<br/>& repositories])
  l([lawyers, ethicists]) -->|protect the individual| dp([GDPR, HIPAA,<br/>health codes])
  s([nations, regions]) -->|security & sovereignty| nat([national &<br/>regional laws])

  fair .-> net([network of rules,<br/>standards & infrastructures])
  dp .-> net
  nat .-> net
```

::: notes
Three communities are writing the rules for neuroscience data, each from its own motivation.

Researchers and engineers want to share knowledge and make data and methods accessible. That gave us the FAIR principles, and bottom-up, the data standards, repositories, and tools for sharing data, code, and articles.

Lawyers, ethicists, and data-protection authorities want to shield people from misuse. A person's data, especially health and biometric data, is theirs and cannot be recalled once leaked. That gives us GDPR, HIPAA, consent frameworks, and controlled access.

Nations and regions want to keep (sensitive) data within trusted borders, as a matter of security, sovereignty, and economic interest. This force is increasingly visible, and it is why parts of the landscape are diverging, for example between the EU and the US, even as they converge on shared standards.

You probably agree with all three, but they pull against each other, caught in the open-science line "as open as possible, as closed as necessary." Together these push and pull into a complicated network of standards and repositories inside policies and regulations. Working groups, committees, and joint actions try to align the people and translate between domains, for example CoSO, the EHDS joint actions, and standards bodies such as GA4GH and INCF.
:::

---

##  Questions when dealing with neuroscience data

- **Produce data?** Where, and what, may you (or must you) publish, and on what terms?
- **Reuse data?** What is out there, where is it, how, and under which conditions?
- **Shape policy?** Where do we agree, where not, and who decides?
- **Importantly:** What is true, current, and what does it mean?

::: notes
As a result, the same questions face anyone working with neuroscience data.

If you produce data: where, and what, may you (or must you) publish, and on what terms?

If you reuse data: what is even out there, where is it, in what format, and under which conditions can you use it?

If you shape policy: where do we already agree, where do we still disagree, and who is actually making these decisions? And if you want to change something, where do you engage?

And underneath all of them, the hardest one: how do you know that what you are reading is true, current, and means what you think it means? Especially when the network keeps shifting, with new tools and new rules. Navigating it with confidence is the real challenge, and it is what the graph is built to answer.
:::

---

## Open Neuroscience Graph

1. **Curated** selection of nodes of actors, standards, resources and governing entities 
2. **Explanations** in plain language, readable by newcomer and policymaker
3. **Connections** between nodes show the meaningful relationships
4. **Verified** by primary sources and experts
5. **Maintained** openly by design

::: notes
The Open Neuroscience Graph is a map of that network, built around five things.

First, it is curated: nodes for the actors who do the research, the standards that encode the data, the resources that store and process it, and the governing entities that regulate it. Not everything, but the entities that matter and connect and are relevant for neuroscience.

Second, each node is explained in plain language, readable by a newcomer and a policymaker, not only by a specialist already inside one corner of the field.

Third, the nodes are joined by named connections that state a concrete relationship: which repository implements which standard, which mandate routes to which platform, which body governs which standard. You can follow the relations rather than infer them.

Fourth, it is verified against primary sources and, increasingly, by the experts in each community, so the claims can be trusted and the source is on the node.

Fifth, it is maintained openly by design: a living map that knows where its own edges are, corrected in the open as the field moves. That is also the honest limit, it is semi-complete on purpose, and it improves by being used and challenged.

Those five describe each node. On top of them sits an editorial layer that slices the graph into perspectives, which is where we point the reader next.
:::

---

## Perspectives — an editorial layer

- A **perspective** selects and arranges nodes for one need: a point of view, written, not generated
- Three kinds: **practice** (sharing your data), **domain** (genomics, neuroimaging), **region** (France, Europe, Japan), or **multimodal** (Open access publishing)
- Openly editorial: we decide what matters for a reader, and we say so
- It can be re-argued, expanded, or replaced **without a single node changing**

```mermaid
graph TD
  p1([practice:<br/>sharing your data])
  p2([domain:<br/>genomics])
  p3([region:<br/>France])
  p1 -.-> bids([BIDS])
  p1 -.-> ega([EGA])
  p2 -.-> ega
  p2 -.-> vcf([VCF])
  p3 -.-> ega
  p3 -.-> snds([SNDS])
  p4([general:<br/>open access publishing])
  p4 -.-> hal([HAL])
  p4 -.-> plans([Plan S])
```

::: notes
The nodes are the facts. The perspectives are the writing about the facts, and writing gets revised.

A perspective is a curated view. It selects the nodes that matter for one need and arranges them into a narrative: a practical guide such as sharing your data, a domain such as genomics or neuroimaging, or a country or region such as France, Europe, or Japan. The same node appears in several of them, EGA sits in the genomics perspective, the France perspective, and the sharing-your-data guide at once, while a node like the VCF variant format belongs only to genomics, which is why the diagram shows three perspectives drawing on a shared set of nodes.

This layer is openly editorial, and that is the point rather than a caveat. We decide what belongs in a perspective and in what order, and we say so. If you disagree with a perspective, that is a contribution: propose a better one.

The payoff is that this layer can grow and change on its own. A perspective can be re-argued, expanded as a field moves, or replaced entirely, and not a single underlying node has to change. The facts stay still; the interpretation of them is free to improve. The four examples that follow are each one of these perspectives.
:::

---

## Example 1 — Europe: the forces hardening

- One perspective gathers the policies, infrastructures, and bodies across the continent
- Read over time, it shows the *security & sovereignty* principle at work
- Open science (EOSC), protection (GDPR), now sovereignty (EHDS, federated genomics)
- Shows convergence and divergence directly, not inferred from stacked regulations

::: notes
The Europe perspective gathers the policies, infrastructures, and bodies shaping the field across the continent, and read over time it shows the third principle at work. European data policy has tightened and coordinated fast: open-science mandates through Horizon Europe and EOSC, data protection through GDPR, and now security and sovereignty through the European Health Data Space and the federated genomic infrastructure being built across more than twenty member states. The graph shows these not as a reading list but as a connected structure: which mandate routes to which platform, which body governs which standard, where the national mirror of an EU rule lands. For a policymaker the value is seeing convergence and divergence directly, rather than inferring it from a stack of separate regulations.
:::

---

## Example 2 — Genomics: one domain, many homes

- Where data goes is set by two axes: **pipeline stage** (format) × **access tier**
- Crossed again by region; one domain, a dozen valid destinations
- Raw reads → ENA / SRA / DDBJ; human-controlled → EGA / dbGaP; variants → EVA / dbSNP
- A flat list gives the dozen names; the graph gives the route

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
The Genomics perspective shows the opposite face: not policy converging, but destinations multiplying. Where genomic data goes is settled by two axes at once, its pipeline stage (raw reads, aligned reads, variants, expression) carried by its format, and its access tier (open, or controlled when re-identification is a risk), crossed again by region. Raw reads in FASTQ go to the INSDC partners, ENA in Europe, SRA in the US, DDBJ in Japan. Human reads that cannot be openly released go instead to controlled archives, EGA or dbGaP. Variants can often be shared openly, to EVA or dbSNP. Expression matrices go to GEO, open, or to the controlled archives when human. One domain, a dozen valid destinations, and the right one is a path through those choices rather than a name you can memorise. A flat list gives you the dozen names; the graph gives you the route.
:::

---

## Example 3 — Health data: divergence converging

- The most hopeful pattern: a tangle un-tangling, by design
- National systems built separately, stored differently
- Under EHDS, pulled to shared standards: **FHIR** (exchange), **OMOP CDM** (research)
- France centralised, Netherlands federated — one shared destination, combinable data

```mermaid
graph TD
  ehds([EHDS regulation])
  ehds -->|access body, France| hdh([Health Data Hub])
  hdh -->|centralised| snds([SNDS])
  snds --> frfhir([FHIR])
  frfhir --> fromop([OMOP CDM])

  ehds -->|access body, Netherlands| hri([HDAB-NL])
  hri -->|federated| lifelines([Lifelines cohort])
  lifelines --> nlfhir([FHIR])
  nlfhir --> nlomop([OMOP CDM])

  fromop --> comb([combinable dataset])
  nlomop --> comb
```

::: notes
The Health perspective shows the most hopeful pattern: a tangle actively un-tangling, by design. National health systems were built separately and store data differently, yet under the European Health Data Space they are being pulled toward shared standards: FHIR to exchange records, OMOP CDM to structure them for research. France reaches it one way, through the centralised Health Data Hub and SNDS. The Netherlands reaches it another, through HDAB-NL and federated holders such as the Lifelines cohort. Different national routes, one shared destination, so datasets that began in incompatible systems can be combined. The graph makes the convergence legible: you can see where the standards now meet that did not meet before.
:::

---

## Example 4 — BIDS & HED: finding your neighbours

- The first three keep you out of trouble; this is why you open the map anyway
- **BIDS** organises a dataset; **HED** annotates events, *modality-agnostic*
- EEG, fMRI, behaviour can share one event vocabulary → comparable across boundaries
- Follow HED and you find the neighbours you didn't know you had

```mermaid
graph TD
  hed([HED<br/>event vocabulary])
  eeg([EEG study]) -->|annotates with| hed
  fmri([fMRI study]) -->|annotates with| hed
  behav([behavioural study]) -->|annotates with| hed
  hed -->|integrated with| bids([BIDS])
  hed -->|integrated with| nwb([NWB])
  hed -.->|makes comparable| cross([cross-modal datasets])
```

::: notes
The first three examples keep you out of trouble. This one is why the map is worth opening when nothing is wrong.

BIDS organises a dataset; HED, Hierarchical Event Descriptors, annotates what happened inside it, and HED is modality-agnostic: it describes time-stamped events in any paradigm, and is integrated with both BIDS and NWB. That means an EEG study, an fMRI study, and a behavioural experiment can describe their events in the same shared vocabulary. The moment that vocabulary is shared, your data and your neighbour's become comparable across the boundary that used to separate you.

This is where the graph stops being logistics and becomes discovery. Follow HED across the graph and you find the modalities that already speak it, the repositories that accept it, the cross-modal datasets it makes possible, the community standardising it. You learn what is happening one or two modalities over, which you had no way of knowing to look for. The map does not just route your data. It shows you the neighbours you did not know you had, and the shared work you can build on. The connections you cannot see are the ones with the most to offer, and a map of relations is the only thing that surfaces them.
:::

---

## How to contribute

- The map is semi-complete on purpose; value grows with connectedness
- **Map your corner, so your neighbours can find you**
- Wrong, stale, or missing? Corrected in the open, plain language, against sources
- Human-readable text under version control; reviewed and merged into the live map

::: notes
The map is semi-complete on purpose. Its value grows with its connectedness, and the parts mapped best are the parts whose communities show up.

So the invitation is direct: map your corner, so your neighbours can find you. If a node is wrong, out of date, or missing, it can be corrected in the open, in plain language, against primary sources. Every node and relation is human-readable text under version control, the contribution path is documented, and changes are reviewed and merged into the live map. The people in this room are exactly the neighbours the last example was about. The more of you who add what you know, the more the map can show any one of you what you were missing.

The next part covers how the graph is built, and how to contribute to it or build your own.
:::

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
