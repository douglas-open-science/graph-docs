---
title: ResearcherType
verified: true
tags:
  - definition
  - type:metadata
  - type:tag
---

## Definition
The *ResearcherType* metadata tag differentiates different career stages and roles taken on by [[Researcher]]s at the Douglas.

## Use
The *ResearcherType* metadata tag may be specified in the header of a [[Researcher]] node: <!-- would be good to link to template here -->
```
tags:
|  - ResearcherType:<value>
```

## Allowable values
| ResearcherType | Description |
| ---- | ----------- |
| __trainee__ | A trainee (i.e. an undergraduate student, graduate student, or postdoctoral researcher). |
| __faculty__ | A faculty member. |
| __staff__ | A member of research staff. |
| __other__ | Any other [[Researcher]]. |

## Notes
This metadata type is [[PRINCIPLES|additive]], meaning that a [[Researcher]] who has been a __trainee__ but goes on to be a member of __staff__ or __faculty__ may have multiple *ResearcherType* tags defined to denote historical and present roles.