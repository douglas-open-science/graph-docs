---
hideInGraph: true
tags:
  - type/perspective
  - domain/behavior

---

# Cognitive and Behavioural Neuroscience

Cognitive and behavioural neuroscience lacks a unified data standard comparable to [[BIDS]] for imaging or [[NWB]] for electrophysiology. The domain is served by a set of complementary vocabularies, annotation tools, and repositories that can be applied across paradigms.

## Vocabularies

[[Cognitive Atlas]] provides a controlled vocabulary of cognitive processes and experimental tasks, establishing a shared language for describing what participants do in neuroscience experiments. [[NBO]] (Neurobehavior Ontology) covers behavioural and neurological phenotypes across species, suitable for describing both normal behaviour and deficits in clinical or animal model contexts.

## Event annotation

[[HED]] (Hierarchical Event Descriptors) provides structured, machine-readable annotation at the trial level, applicable to any paradigm producing time-stamped events. It is integrated with both [[BIDS]] and [[NWB]], making it the primary bridge between behavioural task structure and neural recordings across modalities.

## Linked resources and repositories

[[Neurosynth]] operationalises the Cognitive Atlas link at scale, mapping activation coordinates from thousands of fMRI publications to cognitive terms and enabling large-scale automated meta-analysis of functional neuroimaging data. [[ANC]] (Austrian NeuroCloud) is a dedicated open repository for neurocognitive research data built around [[BIDS]] and [[HED]], and participates in [[Neurobagel]] federated search as the first official European Neurobagel node.
