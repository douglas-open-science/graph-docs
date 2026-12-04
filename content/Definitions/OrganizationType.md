---
title: OrganizationType
verified: true
tags:
  - definition
  - type:metadata
  - type:tag
---

## Definition
*OrganizationType* reflects the identity of an [[Organization]].

## Use
The *OrganizationType* metadata tag may be specified in the header of an [[Organization]] node: <!-- would be good to link to template here -->
```
tags:
|  - OrganizationType:<value>
```

## Allowable values
| OrganizationType | Description |
| ---- | ----------- |
| __institution__ | An institution of research. |
| __research-group__ | Research group within an institution. |
| __community-group__ | Encompasses working groups, groups of researchers with common interests, and non-academic community groups. |
| __funding-organization__ | An organization whose primary activity involves the distribution of research funding. |
| __other__ | Any other kind of organization. |
