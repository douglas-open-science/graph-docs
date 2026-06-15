# Part 1 — Why the graph, and how to use it

*For researchers, data stewards, policymakers, and anyone trying to find their way through open neuroscience.*

---

## Three communities, three principles, one tangle

Three groups of people are writing the rules for neuroscience data. Each is doing something reasonable. Each is doing it well. And each is largely unaware of the others.

**Researchers, data scientists, and engineers** build the standards that let data be shared and reused. Their principle is **open knowledge**: that findings, data, and methods serve everyone when they are as open as possible. This is what produces FAIR, BIDS, the repositories, the formats.

**Lawyers, ethicists, and data-protection authorities** build the rules that shield people from over-sharing and misuse. Their principle is **protection of the individual**: that a person's data, especially health and biometric data, is theirs, cannot be recalled once leaked, and comes before the convenience of openness. This is what produces GDPR in Europe, HIPAA and health codes elsewhere, consent frameworks, and controlled access.

**States and regions** build the laws that keep sensitive data within trusted borders. Their principle is **security and sovereignty**: that a nation safeguards its citizens' data as critical infrastructure, against foreign access and strategic risk. In the current climate this is the force moving fastest, and it is the reason so many policies have hardened in the last two years. This is what produces national law, localisation requirements, and federated-by-design infrastructure.

You agree with all three. Almost everyone does. That is the difficulty: not that one side is wrong, but that three reasonable principles, written by three communities that rarely meet, all land on the same dataset at once.

```mermaid
graph TD
  r([researchers, engineers]) -->|open knowledge| fair([data standards<br/>& repositories])
  l([lawyers, ethicists]) -->|protect the individual| dp([GDPR, HIPAA,<br/>health codes])
  s([gouvernments, regions]) -->|security & sovereignty| nat([national &<br/>regional laws])

  fair --> net([one network of rules,<br/>standards & infrastructures])
  dp --> net
  nat --> net
```

The three principles converge cleanly on their own instruments. The instruments do not converge cleanly on each other. What you are left with is a single, dense network of rules, agreements, standards, and infrastructures that nobody designed as a whole, because no one was ever in charge of the whole.

---

## What that network does to anyone trying to use it

Stand anywhere in that network and the same questions appear, whoever you are.

If you produce data: where, and what, are you allowed or required to publish? Where can you share what you want to share, or must share, and under which conditions? If you do not produce the data: what is even out there, where do you find it, and on what terms can you use it? If you shape policy: where do we already agree, where do we still disagree, and who is actually making these decisions? And if you want to change something, or simply see what is coming, where do you engage?

Underneath all of these sits one more, and it is the hardest. **How do you know that what you are reading is true, current, and means what you think it means?** The rules move. A repository's status changes. A standard is endorsed, or quietly deprecated. Most maps of this field are out of date the day they are published, and you usually cannot tell which part went stale. Confidence, not information, is the scarce thing.

---

## What this is

The Open Neuroscience Graph is a map of that network.

It is a curated, openly accessible **knowledge graph**: the principles, policies, institutions, standards, and repositories of open neuroscience, written as **nodes** and joined by **named edges** that state how each thing relates to the next. It does two things a list cannot. It **describes** each entity in plain language, so you can read what something is without already being an expert. And it **maps** the relations between them, so you can follow how a funder mandate reaches a repository, or how a standard reaches the body that governs it.

Three commitments are what make it answer the confidence question:

- **Verified from primary sources.** Each claim is checked against the authoritative document or the body responsible, not paraphrased from secondary summaries.
- **Plain language.** The map is readable by a newcomer and a policymaker, not only by a specialist already inside one corner of it.
- **Maintained, and increasingly verified by the community itself.** It is a living map that knows where its own edges are, corrected in the open as the field moves. This is also the honest limit: it is semi-complete by design, and it improves by being used and challenged.

The rest of this part is examples. Each is a slice of the same graph, cut to match a real need.

---

## Example 1 — Europe: the forces hardening

The Europe perspective gathers the policies, infrastructures, and bodies shaping the field across the continent, and read over time it shows the third principle at work. European data policy has tightened and coordinated, fast: open-science mandates through Horizon Europe and EOSC, data-protection through GDPR, and now security and sovereignty through the European Health Data Space and the federated genomic infrastructure being built across more than twenty member states. The graph shows these not as a reading list but as a connected structure: which mandate routes to which platform, which body governs which standard, where the national mirror of an EU rule lands. For a policymaker the value is seeing convergence and divergence directly, rather than inferring it from a stack of separate regulations.

---

## Example 2 — Genomics: one domain, many homes

The Genomics perspective shows the opposite face: not policy converging, but destinations multiplying. Where genomic data goes is settled by two axes at once, its pipeline stage (raw reads, aligned reads, variants, expression) and its access tier (open, or controlled when re-identification is a risk), crossed again by region. Raw reads in [[FASTQ]] go to the INSDC partners, [[ENA]] in Europe, [[SRA]] in the US, [[DDBJ]] in Japan. Human reads that cannot be openly released go instead to controlled archives, [[EGA]] or [[dbGaP]]. Variants can often be shared openly, to [[EVA]] or [[dbSNP]]. One domain, a dozen valid destinations, and the right one is a path through those choices rather than a name you can memorise. A flat list gives you the dozen names; the graph gives you the route.

---

## Example 3 — Health data: divergence converging

The Health perspective shows the most hopeful pattern: a tangle actively un-tangling, by design. National health systems were built separately and store data differently, yet under the European Health Data Space they are being pulled toward shared standards: [[FHIR]] to exchange records, [[OMOP CDM]] to structure them for research. France reaches it one way, through the centralised Health Data Hub and SNDS. The Netherlands reaches it another, through HDAB-NL and federated holders such as the Lifelines cohort. Different national routes, one shared destination, so datasets that began in incompatible systems can be combined. The graph makes the convergence legible: you can see where the standards now meet that did not meet before.

---

## Example 4 — BIDS and HED: finding your neighbours

The first three examples keep you out of trouble. This one is why the map is worth opening when nothing is wrong.

[[BIDS]] organises a dataset; [[HED]] (Hierarchical Event Descriptors) annotates what happened inside it, and HED is **modality-agnostic**: it describes time-stamped events in any paradigm, and it is integrated with both [[BIDS]] and [[NWB]]. That means an EEG study, an fMRI study, and a behavioural experiment can describe their events in the same shared vocabulary. The moment that vocabulary is shared, your data and your neighbour's become comparable across the boundary that used to separate you.

This is where the graph stops being logistics and becomes discovery. Follow [[HED]] across the graph and you find the modalities that already speak it, the repositories that accept it, the cross-modal datasets it makes possible, the community standardising it. You learn what is happening one or two modalities over, which you had no way of knowing to look for. The map does not just route your data. It shows you the neighbours you did not know you had, and the shared work you can build on.

That is the case for understanding the ecosystem, not just your corner of it. The connections you cannot see are the ones with the most to offer, and a map of relations is the only thing that surfaces them.

---

## How to contribute

The map is semi-complete on purpose. Its value grows with its connectedness, and the parts mapped best are the parts whose communities show up.

So the invitation is direct: map your corner, so your neighbours can find you. If a node is wrong, out of date, or missing, it can be corrected in the open, in plain language, against primary sources. Every node and relation is human-readable text under version control, the contribution path is documented, and changes are reviewed and merged into the live map. The people in this room are exactly the neighbours the last example was about. The more of you who add what you know, the more the map can show any one of you what you were missing.

Part 2 covers how the graph is built, and how to contribute to it or build your own.
