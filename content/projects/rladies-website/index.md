---
eyebrow: "Website"
lead: "The [RLadies+](https://rladies.org/) website, built with Hugo from the community's own data."
title: "The RLadies+ website"
mark: rladies
image:
  path: "logo.png"
  alt: "The RLadies+ logomark in lavender on a purple hexagon."
date: 2019-10-23
tags:
  - rladies
  - hugo
  - community
facts:
  - label: Since
    value: "2019"
  - label: Built with
    value: "Hugo"
  - label: Hosted on
    value: "Netlify"
  - label: Languages
    value: "4"
  - label: Contributors
    value: "44"
links:
  - text: Source
    url: https://github.com/rladies/rladies.github.io
    icon: github
  - text: rladies.org
    url: https://rladies.org/
    icon: website
summary: |
  The RLadies+ website, built with Hugo and deployed on Netlify. Chapter pages, the speaker directory and event listings are generated from the community's own data repositories.
---

The RLadies+ website is the front door for the global community: chapters, events, the speaker directory, the blog and the news.
It is built with [Hugo](https://gohugo.io/) and deployed on Netlify, in English, Spanish, Portuguese and French.

## Built from data

Much of the site is not written by hand.
Each build pulls the directory and the Meetup archive from their own repositories, merges chapters with their events, fills in pages that have not been translated yet, and renders it all into one multilingual site.
Every pull request gets its own preview deploy.

```mermaid
graph TB
A[Checkout] --> F[Fill in untranslated pages]
F --> G[Directory data]
F --> H[Meetup archive]
G --> K[Merge chapters and events]
H --> K
K --> M[Hugo build]
M -->|Production| N[Deploy]
M -->|Pull request| P[Preview on Netlify]
```

## Built by many

Forty-four people have contributed to the repository, credited through the [all-contributors](https://allcontributors.org) specification.
How it all fits together is documented in the [RLadies+ Organisational Guide](https://guide.rladies.org/website/), so that the next maintainer does not have to reverse-engineer it.
