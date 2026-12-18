---
eyebrow: "Desktop app"
lead: "A quiet, local-first time tracker that watches your work signals so you don't have to."
title: "Cairn"
mark: cairn
image:
  path: "logo.png"
  alt: "The Cairn mark: four rounded stones stacked into a cairn, a coral one on top."
date: 2026-05-22
tags:
  - desktop-app
  - rust
  - tauri
facts:
  - label: Since
    value: "2026"
  - label: Built with
    value: "Tauri, Rust & React"
  - label: Your data
    value: "Stays on your machine"
links:
  - text: Website
    url: https://cairn.drmowinckels.io/
    icon: website
  - text: Source
    url: https://github.com/drmowinckels/cairn
    icon: github
---

Cairn is a desktop time tracker.
It does what you would expect, starting and stopping a timer with a project, tags and a description, and reporting on where the time went.

What makes it different is that it also listens, passively, to your work signals: the folder open in your editor, your git branch, the site in your browser, your calendar.
Rules you write turn those signals into time on a project automatically.
When a rule is not sure, Cairn asks a quiet "Working on X?" rather than guessing.

All data stays on your machine.
There are no accounts, no telemetry and no cloud.
