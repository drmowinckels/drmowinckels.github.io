---
eyebrow: "Web app"
lead: "A no-code builder for [jsPsych](https://www.jspsych.org) experiments that compiles to readable jsPsych you can host anywhere."
title: "Tachisto"
mark: tachisto
image:
  path: "logo.png"
  alt: "The Tachisto app icon: a vermilion fixation cross on a dark hooked tail."
date: 2026-10-14
tags:
  - jspsych
  - experiments
  - capro
facts:
  - label: Since
    value: "2026"
  - label: Built at
    value: "CAPRO, University of Oslo"
  - label: Status
    value: "Early"
links:
  - text: Try it
    url: https://www.capro.dev/tachisto/app/
    icon: website
  - text: Website
    url: https://www.capro.dev/tachisto/
    icon: website
  - text: Source
    url: https://github.com/capro-uio/tachisto
    icon: github
---

jsPsych is a powerful way to run experiments in the browser, but it asks you to write JavaScript, which most psychologists do not.
Tachisto lets researchers assemble a study in a visual builder instead, and compiles it to readable, correct jsPsych source they can host anywhere.

It is named after the tachistoscope, the lab instrument that showed a stimulus for an exact number of milliseconds.

## Why a compiler

Hand-written jsPsych can fail silently.
A timeline that reads its variables the wrong way still runs, and still shows a stimulus, just not the right one, with no error in sight.
A compiler encodes those rules once, so every study built with it gets them right.

It is also what keeps Tachisto small enough to maintain. jsPsych plugins describe their own parameters, so the forms for the whole plugin ecosystem are generated rather than written by hand.

## What it can do

You can build a flanker task end to end in the browser today:

- nested timelines, with a conditions table generated from your design
- rich stimulus text, images and sound
- group assignment, and branching on performance or on an answer
- a psychophysics canvas where you drag objects into place
- live preview of the whole experiment, or of a single step
- participants from Prolific, SONA or CloudResearch Connect, sent back when they are done
- export to a single HTML file or a zipped project

There is nothing to install: the examples open a working experiment in one click.
Tachisto is early, and hosting and a consent flow are still to come.
