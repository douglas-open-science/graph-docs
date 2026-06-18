---
title: The Open Neuroscience Graph
subtitle: openneuroscience.org
author: Data Analysis Core, Paris Brain Institute
---

<!--
DERIVED SLIDE FILE. Presentation.md is the single source of truth.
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


  r([researchers, engineers]) -->|open knowledge| fair([data standards<br/>& repositories])
  l([lawyers, ethicists]) -->|protect the individual| dp([GDPR, HIPAA,<br/>health codes])
  s([nations, regions]) -->|security & sovereignty| nat([national &<br/>regional laws])

```

::: notes
Three communities are writing the rules for neuroscience data, each from its own motivation.

Researchers and engineers want to share knowledge and make data and methods accessible. That gave us the FAIR principles, and bottom-up, the data standards, repositories, and tools for sharing data, code, and articles.

Lawyers, ethicists, and data-protection authorities want to shield people from misuse. A person's data, especially health and biometric data, is theirs and cannot be recalled once leaked. That gives us GDPR, HIPAA, consent frameworks, and controlled access.

Nations and regions want to keep (sensitive) data within trusted borders, as a matter of security, sovereignty, and economic interest. This force is increasingly visible, and it is why parts of the landscape are diverging, for example between the EU and the US, even as they converge on shared standards.

:::

---
## A field shaped by principles (2/3)

- **Researchers & engineers** create open knowledge with data standards & data repositories
- **Lawyers & ethicists** protect the individual, creating regulations such as the GDPR, HIPAA, and French health codes
- **Nations & regions** defend security & sovereignty with national & regional laws

```mermaid
graph TD


  r([researchers, engineers]) -->|open knowledge| fair([data standards<br/>& repositories])
  l([lawyers, ethicists]) -->|protect the individual| dp([GDPR, HIPAA,<br/>health codes])
  s([nations, regions]) -->|security & sovereignty| nat([national &<br/>regional laws])

  fair .-> net([network of rules,<br/>standards & infrastructures])
  dp .-> net
  nat .-> net
```

::: notes
You probably agree with all three. Almost everyone does.

That is the difficulty. Three reasonable principles, written by three communities that rarely meet, all land on the same data at once. They do not cancel out, they compose: the standards, tools, and repositories sit inside policies and regulations that push and pull in the same and sometimes different directions, leaving a single complex network that nobody designed as a whole.
:::

---

## A field shaped by principles (3/3)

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
Working groups, committees, and joint actions try to align the people and translate between domains, for example CoSO, the EHDS joint actions, and standards bodies such as GA4GH and INCF. 
:::

---

##  Questions when dealing with neuroscience data

- **Produce data?** Where, and what, can or must you share, and on what terms?
- **Reuse data?** What is out there, where is it, how, and under which conditions can I use it?
- **Shape policy?** Where do we agree, where not, and who decides?
- **Importantly:** What is true, up to date, and what does it mean?

::: notes
As a result, similar questions face anyone working with neuroscience data.

If you produce data: where, and what, may you (or must you) publish, and on what terms?

If you reuse data: what is even out there, where is it, in what format, and under which conditions can you use it?

If you shape policy: where do we already agree, where do we still disagree, and who is actually making these decisions? And if you want to change something, where do you engage?

And underneath all of them, the hardest one: how do you know that what you are reading is true, current, and means what you think it means? Especially when the network keeps shifting, with new tools and new rules. Navigating it with confidence is the real challenge, and it is what the graph is built to answer.
:::

---

## Open Neuroscience Graph: principles

1. **Curated** nodes of actors, standards, resources and governing entities 
2. **Explanations** in plain readable language
3. **Connections** that show the meaningful relationships
4. **Verified** by primary sources and field experts
5. **Maintained** openly and in line with FAIR principles and practices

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

## Open Neuroscience Graph: flow vs. structure

- **synthetic** editorial points of view, written for you (1-4 minute reads):
	- **practical** (sharing your data)
	- **domain** (genomics, neuroimaging)
	- **regional** (France, Europe, Japan)
	- **general** (Open access publishing)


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

A perspective is a curated view. It selects the nodes that matter for one need and arranges them into a narrative: a practical guide such as sharing your data, a domain such as genomics or neuroimaging, or a country or region such as France, Europe, or Japan. The same node appears in several of them, EGA sits in the genomics perspective, the France perspective, and the sharing-your-data guide at once, while a node like the VCF variant format belongs only to genomics, which is why the diagram shows three perspectives drawing on a shared set of nodes.

This layer is openly editorial, and can be changed easily without changing the underlying nodes representing individual facts. These are also easy to contribute to.

The payoff is that this layer can grow and change on its own. A perspective can be re-argued, expanded as a field moves, or replaced entirely, and not a single underlying node has to change. 
:::

---

## Example: Europe

- The graph's edges record dependence: each node points up to the authority or standard it relies on
- Drawn that way, European open neuroscience is not one tree but several disconnected fragments
- Open science, health sovereignty, and the neuroscience platform share no common root
- Nobody designed the continent's landscape as a whole, and the dependency edges show it

```mermaid
graph BT
  zen([Zenodo]) -->|recommendedBy| ec([EC Open Science<br/>policy])
  eosc([EOSC]) -->|implements| fair([FAIR principles])
  fhir([HL7 FHIR]) -->|endorsedBy| ehds([EHDS])
  gdi([GDI]) -->|implements| onemg([1+MG Framework])
  ebrains([EBRAINS]) -->|accepts| bids([BIDS])
  ebrains -->|accepts| nwb([NWB])
  ebrains -->|implements| omind([openMINDS])
```

::: notes
The Europe perspective gathers the policies, infrastructures, and bodies shaping the field across the continent. Start from how the graph actually records relationships: every edge points from a dependent node up to the authority or standard it relies on. Zenodo is recommended by the EC open science policy, EOSC implements the FAIR principles, EHDS designates HL7 FHIR, GDI implements the 1+MG Framework, and EBRAINS accepts the BIDS and NWB data standards and implements the openMINDS metadata framework.

Drawn strictly, these do not form a single tree. They are several disconnected fragments, because European open neuroscience has no common root: open-science mandates, health-data sovereignty, and the neuroscience platform each depend on different authorities and standards, and those never converge into one. This is the same point as Part 1, now visible in the edges: nobody designed the landscape as a whole.
:::

---

## Example: Europe

- The editorial perspective threads the same entities into one connected view
- It supplies a root the dependency graph lacks, and routes along the three forces
- Open science (EOSC, Zenodo, FAIR), health sovereignty (FHIR, GDI, 1+MG), platform (EBRAINS on BIDS, NWB, openMINDS)
- A perspective makes the fragments traversable without changing a single node

```mermaid
graph TD
  eu([European open<br/>neuroscience])
  eu -->|open science| ec([EC Open Science<br/>policy])
  eu -->|health sovereignty| ehds([EHDS])
  eu -->|neuro platform| ebrains([EBRAINS])

  ec -->|federated cloud| eosc([EOSC])
  eosc -->|recommended deposit| zen([Zenodo])
  eosc -->|built on| fair([FAIR principles])

  ehds -->|record exchange| fhir([HL7 FHIR])
  ehds -->|federated genomics| gdi([GDI])
  gdi -->|framework| onemg([1+MG Framework])

  ebrains -->|accepts| bids([BIDS])
  ebrains -->|accepts| nwb([NWB])
  ebrains -->|metadata| omind([openMINDS])
```

::: notes
The same entities, now threaded by the perspective into one connected view. Where the dependency graph fragmented, the editorial layer supplies a root, European open neuroscience, and a route through it along the three forces: open science (the EC policy reaching EOSC, which recommends Zenodo and is built on FAIR), health sovereignty (EHDS designating FHIR for record exchange and driving GDI and the 1+MG Framework for federated genomics), and the neuroscience platform (EBRAINS, which accepts the BIDS and NWB data standards and uses the openMINDS metadata framework). The platform branch lands on the same shared standards that run through the rest of this talk, which is the point: the European hub rests on the community standards, not on anything proprietary.

This is what a perspective is and does. It is openly editorial: a human decided what to connect and in what order, and not a single underlying node changed. The dependency facts on each node stay exactly as they were in the previous slide. For a policymaker the value is seeing convergence and divergence directly, which mandate routes to which platform, where the EU rule's national mirror lands, rather than inferring it from a stack of separate regulations.
:::

---

## Example: Genomics

- Where data goes is set by two axes: **pipeline stage** (format) × **access tier**
- Crossed again by region; one domain, a dozen valid destinations
- Raw reads → ENA / SRA / DDBJ; human-controlled → EGA / dbGaP; variants → EVA / dbSNP
- The graph shows the route to the right destination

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
The Genomics perspective shows the opposite face: not policy converging, but destinations multiplying. Where genomic data goes is settled by two axes at once, its pipeline stage (raw reads, aligned reads, variants, expression) carried by its format, and its access tier (open, or controlled when re-identification is a risk), crossed again by region. Raw reads in FASTQ go to the INSDC partners, ENA in Europe, SRA in the US, DDBJ in Japan. Human reads that cannot be openly released go instead to controlled archives, EGA or dbGaP. Variants can often be shared openly, to EVA or dbSNP. Expression matrices go to GEO, open, or to the controlled archives when human. One domain, a dozen valid destinations, and the right destination is a path through those choices rather than a name you can memorise. The graph shows that path.
:::

---

## Example: Health data

- The most hopeful pattern: a tangle un-tangling, by design
- National systems built separately, stored differently
- Each country is developing a designated EHDS access body (HDAB) for secondary use
- Two standards are emerging: **FHIR** for primary exchange, **OMOP CDM** for secondary reuse

```mermaid
graph TD
  ehds([EHDS regulation])

  ehds -->|France| hdh([Health Data Hub])
  hdh -->|portal over| snds([SNDS])
  hdh -.->|is developing| hdabfr([designated HDAB])
  snds -.-> hdabfr

  ehds -->|Netherlands| hri([Health-RI])
  hri -->|federated holders| lifelines([Lifelines cohort])
  hri -.->|is developing| hdabnl([designated HDAB])
  lifelines -.-> hdabnl

  hdabfr -.-> fromop([OMOP CDM<br/>*secondary reuse*])
  hdabfr <-.-> fhir([FHIR<br/>*primary data exchange*])
  hdabnl <-.-> fhir
  hdabnl -.-> nlomop([OMOP CDM<br/>*secondary reuse*])

  fromop -.-> comb([combined data reuse])
  nlomop -.-> comb
```

::: notes
National health systems were built separately and store data differently. The EHDS does not yet mandate a single technical standard, but two have emerged as the pair the ecosystem is converging on: FHIR for primary exchange of records between live systems, and OMOP CDM as the common model for secondary research reuse. The bridging work between them is still ongoing, through the TEHDAS2 joint action.

Each member state must designate a Health Data Access Body (HDAB) as its national access point for secondary use, by 2027. These are still being built (shown dotted). France: the Health Data Hub is the portal over the SNDS and the candidate HDAB. Netherlands: Health-RI coordinates federated holders such as Lifelines and is building the Dutch HDAB. Each HDAB converges on the shared FHIR layer for cross-border exchange, and structures its own data in OMOP for research, which is what allows combined reuse across countries. Different national routes, one shared destination.
:::

---

## Example: Multimodal data & HED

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
```

::: notes
The first three examples keep you out of trouble. This one is why the map is worth opening when nothing is wrong.

BIDS organises a dataset; HED, Hierarchical Event Descriptors, annotates what happened inside it, and HED is modality-agnostic: it describes time-stamped events in any paradigm, and is integrated with both BIDS and NWB. That means an EEG study, an fMRI study, and a behavioural experiment can describe their events in the same shared vocabulary. The moment that vocabulary is shared, your data and your neighbour's become comparable across the boundary that used to separate you.

This is where the graph stops being logistics and becomes discovery. Follow HED across the graph and you find the modalities that already speak it, the repositories that accept it, the cross-modal datasets it makes possible, the community standardising it. You learn what is happening one or two modalities over, which you had no way of knowing to look for. The map does not just route your data. It shows you the neighbours you did not know you had, and the shared work you can build on. The connections you cannot see are the ones with the most to offer, and a map of relations is the only thing that surfaces them.
:::

---

## Map your corner

- The map is semi-complete on purpose; its value grows with connectedness
- **Map your corner, so your neighbours can find you**
- Add missing nodes, or write your own perspective, like the four just shown
- The next part shows how to contribute

::: notes
The map is semi-complete on purpose. Its value grows with its connectedness, and the parts mapped best are the parts whose communities show up. So the invitation is direct: map your corner, so your neighbours can find you.

There are two ways in. You can add the nodes that are missing in your area, the actors, standards, and resources you know that the graph does not yet cover. Or you can write a perspective of your own, a curated view like the four examples just shown, arranging the nodes that matter for one need into a narrative. The people in this room are exactly the neighbours the last example was about, and the more of you who add what you know, the more the map can show any one of you what you were missing.

The next part shows how: how the graph is built and maintained, and how to contribute to it or build your own.
:::

# Part 2 — How the graph is built and maintained

*For those who might contribute to the graph, fork it, or build something like it.*

---

## A node is a plain text file

- Every node originates as one Markdown file in Obsidian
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
  - type/datamodel       # directory + graph colour
  - domain/multimodal    # research area, used for filtering
verified: true
last_reviewed: 2026-06-01
---
```

::: notes
Every node originates as a single Markdown file, written in Obsidian: a YAML frontmatter header and a short body. The frontmatter holds name and aliases, website, status and founding year, parent organisation, the type/ and domain/ tags, and a verified flag with the date last checked against primary sources. The type/ tag places the node in one of four families: Actors that do research, Standards that encode data, Resources that store and process it, and Governance that coordinates and regulates it. Anyone who can edit a text file can read, check, or contribute a node. The body has three sections: Overview (a 3-6 sentence plain-language summary), Connections (the labelled edges, e.g. governedBy: BIDS Steering Group), and Resources (primary-source URLs).
:::

---

## Nodes and edges

- Every entity is a node; each carries labelled edges to its neighbours
- The edge is written once, in the dependent node, pointing up to the authority
- Labels come from a controlled vocabulary (FAIRsharing, schema.org, custom)
- Reverse links surface automatically as **backlinks**; hubs stay clean

```mermaid
graph BT
  on([OpenNeuro]) -->|requires| bids([BIDS])
  nidm([NIDM]) -->|extends| bids
  bids -->|governedBy| sg([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  bids -.->|backlink, automatic| on
```

::: notes
Every entity, a format, repository, consortium, or policy, is a node, and each node carries labelled edges to its neighbours. A node earns its place only if it generates at least one real connection; an unconnected node says nothing about how the field is organised.

An edge has a direction and a label. It is written once, in the more specific or dependent node, pointing up to the authority, standard, or parent it depends on. OpenNeuro requires BIDS; BIDS is governedBy its steering group and endorsedBy INCF. The label comes from a controlled vocabulary composited from FAIRsharing (data-flow terms), schema.org and Dublin Core (structural terms), and custom governance terms. Writing each edge once keeps every fact in one place and stops central nodes from becoming unreadable hubs: the reverse relationships surface automatically as backlinks, so BIDS shows everything that depends on it without having claimed any of it. The full predicate list is on the vault's Vocabulary page.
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

## Where it lives

- Site: **openneuroscience.org**
- Repository: **gitlab.com/icm-institute/dac/opensciencegraph**
- DOI: **10.5281/zenodo.20741803**
- More than 300 nodes
- Contributions via GitLab (or email) are welcome

::: notes
The graph is open. If an entity is missing, a connection is wrong, or a perspective needs updating, contributions via GitLab are welcome. Adding a node or correcting a link takes a text editor and a merge request.

More than 300 nodes across Actors, Standards, Resources, and Governance, with geographic and thematic Perspectives. Greatest depth in European and French context; contributions expanding coverage elsewhere are welcome.
:::

---
