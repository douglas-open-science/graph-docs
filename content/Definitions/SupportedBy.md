---
title: SupportedBy
verified: true
tags:
  - definition
  - type:edge
---
 
Denotes material or financial support extended from parent node to child node.

In particular, this relationship may be used to reflect a volunteer (i.e. unpaid or otherwise uncompensated) contribution whereby an [[Organization]] is `SupportedBy` a [[Researcher]].  For example, participation in a working group or service to an academic community may be recognized as material support extended from a [[Researcher]] to an [[Organization]]. However, should a regular stipend or ongoing compensation be received by the [[Researcher]] in recognition of the volunteer work or other work for the same, the [[Researcher]] should be considered `SupportedBy` the [[Organization]], and the inverse relationship should not be applied. Note that a [[ResearchObject]] may not be `SupportedBy` a [[Researcher]], as these contributions would fall under the scope of `AuthoredBy`.

## Allowable uses
* [[ResearchObject]] --> [[FundingSource]]
* [[ResearchResource]] --> [[FundingSource]]
* [[Researcher]] --> [[FundingSource]]
* [[Organization]] --> [[FundingSource]]
* [[ResearchObject]] --> [[Organization]]
* [[ResearchResource]] --> [[Organization]]
* [[Researcher]] --> [[Organization]]
* [[Organization]] --> [[Organization]]
* [[Organization]] --> [[Researcher]]