---
title: Uses
verified: true
tags:
  - definition
  - type:edge
---

Denotes use and/or re-use of parent node in the creation of child node. 

Such re-use may include reproduction, software and/or data utlization, or adaptation (e.g. translation) but must not include forms of academic use typically expressed by attribution which do not require copyright permission. For example, the use of papers referenced in a scholarly review, used to develop a methodology, or used to guide interpretation in scholarly discussion would not be denoted by `Uses`. However, the open or private re-use of proprietary materials (e.g. templates, standards, software, schematics), the use of a [[ResearchResource]], or the re-use of a data-type [[ResearchObject]], should be denoted by `Uses`. 

Elements of the same research project may be related via the `Uses` relationship: a publication may build on and thereby use a preprint, pre-registration, dataset, or software [[ResearchObject]], while postprint may use a publication and use the same [[ResearchObject]]s as a publication. A knowledge translation output may likewise use a publication. Importantly, in the case of a poster or presentation related to a preprint or publication, the directionality in a parent and child relationship specified with `Uses` should reflect the most accurate relationship between each [[ResearchObject]]'s respective content. For example, a poster presenting preliminary findings may use a journal publication which later includes these findings, while a presentation focused on exploring or validating methodological approaches may be used by a preprint which incorporates these approaches - where appropriate, `Uses` may be bi-directionally applied to both [[ResearchObject]]s.

<!-- would likely be good to put a research stack diagram with anticipated relationships of Uses here -->

Finally, note that only a [[ResearchObject]] `Uses` another node.


## Allowable uses
* [[ResearchObject]] --> [[ResearchResource]]
* [[ResearchObject]] --> [[ResearchObject]]
* [[ResearchResource]] --> [[ResearchResource]]