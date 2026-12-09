---
eyebrow: "Web app"
lead: "Find a time, together: an API-first alternative to when2meet."
title: "Samkoma"
mark: samkoma
image: "logo.png"
image_alt: "The Samkoma app icon: a three-by-three grid of teal squares with the centre one bright white."
date: 2026-06-19
tags:
  - web-app
  - cloudflare
facts:
  - label: Since
    value: "2026"
  - label: Built with
    value: "React & Cloudflare Workers"
  - label: Accounts
    value: "None"
links:
  - text: samkoma.org
    url: https://samkoma.org/
    icon: website
  - text: Source
    url: https://github.com/drmowinckels/samkoma
    icon: github
---

Samkoma helps a group find a time to meet. A host creates a poll and shares
one link. Everyone paints the times they are free, and a live heatmap brings
out the slot that works for the most people.

## What it does

- **Paint your availability** across a grid, as available, maybe or busy, by
  mouse or keyboard.
- **See the best slot** ringed on the heatmap, with the runners-up listed, and
  filter people to see what works for a subset.
- **Your own time zone**: everyone paints in theirs, and the same moment lands
  on the same slot.
- **Dates or weekdays**: poll for specific days, or for a recurring week.
- **Lock it in**: the host locks the winning slot, and anyone can add it to
  their calendar.
- **No accounts**: polls are run with links, not logins, and expire on their
  own.

## API first

Everything the web app does goes through a public REST API, so a script, a
command-line tool or a bot can create and answer polls too. The app is static
pages on GitHub Pages; the API and its database run on Cloudflare Workers.
