---
eyebrow: "Bot"
lead: "The operations bot for [RLadies+](https://rladies.org/): an R package that answers organisers in Slack and on GitHub."
title: "Jinx, the RLadies+ operations bot"
mark: jinx
image:
  path: "logo.png"
  alt: "Jinx, a black cat with a pink crescent moon on her forehead and a purple collar."
date: 2026-03-05
tags:
  - rladies
  - r-package
  - GitHub Actions
  - community
facts:
  - label: Since
    value: "2026"
  - label: Language
    value: "R"
  - label: Runs on
    value: "GitHub Actions & Slack"
  - label: Commands
    value: "48"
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

Jinx runs on GitHub Actions as `jinx[bot]`, with a Cloudflare Worker bridging Slack to the same machinery.
Organisers reach her two ways: by typing `/jinx ...` in Slack, or by posting `/jinx ...` as a comment on an issue or pull request in any RLadies+ repository.
Either way, the same R package answers.

## What she does

Jinx answers 48 commands.
Twenty of them are open to anyone, like `help`, `events` or `chapter-status`.
The other 28 change something, like setting up a chapter, inviting someone to Slack or offboarding an organiser, and only run for members of the global team.

Day to day, that covers the work that used to land on a few volunteers:

- onboarding organisers and new chapters
- reviewing pull requests to the directory
- monitoring chapter health and syncing events from Meetup
- announcements, blog feeds, reports and translation checks
- Slack invites for the community

Around two dozen scheduled workflows run the rest without anyone asking: event sync, the Meetup archive, reminders for stale chapter intakes, and the global team's onboarding and offboarding.

## Reusable workflows

She also ships reusable GitHub Actions workflows that any RLadies+ repository can adopt in a few lines of YAML: welcoming and thanking contributors, labelling and assigning reviewers, posting the blog-review checklist, validating chapter data, and relaying `/jinx` commands.

Every secret a command needs (Airtable, Slack, Cloudflare, Meetup) lives on the Jinx repository alone.
A repository that adopts her commands relays to Jinx without being able to read anything she uses.
