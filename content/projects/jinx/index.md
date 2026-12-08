---
eyebrow: "Bot"
lead: "The operations bot for [RLadies+](https://rladies.org/): an R package that answers organisers in Slack and on GitHub."
title: "Jinx, the RLadies+ operations bot"
mark: jinx
image_alt: "Jinx, a black cat with a pink crescent moon on her forehead and a purple collar."
date: 2026-03-05
tags:
  - rladies
  - r-package
  - github-actions
  - community
facts:
  - label: Since
    value: "2026"
  - label: Language
    value: "R"
  - label: Runs on
    value: "GitHub Actions & Slack"
links:
  - text: Source
    url: https://github.com/rladies/jinx
    icon: github
  - text: Documentation
    url: https://rladies.github.io/jinx/
    icon: website
summary: |
  The operations bot for RLadies+. Organisers type `/jinx ...` in Slack or in a comment on any RLadies+ issue or pull request, and the same R package answers.
---

Jinx runs on GitHub Actions as `jinx[bot]`, with a Cloudflare Worker bridging
Slack to the same machinery. Organisers reach her two ways: by typing
`/jinx ...` in Slack, or by posting `/jinx ...` as a comment on an issue or
pull request in any RLadies+ repository.

Day to day, Jinx handles the work that used to land on a few volunteers:

- onboarding organisers and chapters
- reviewing pull requests to the directory
- monitoring chapters and syncing events
- announcements, reports and translation checks
- Slack invites for the community

She also ships reusable GitHub Actions workflows that any RLadies+ repository
can adopt in a few lines of YAML: welcoming and thanking contributors, labelling
and assigning reviewers, validating chapter data, and relaying `/jinx`
commands. Every secret a command needs lives on the Jinx repository alone, so a
repository can use her without being able to read anything she uses.
