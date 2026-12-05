---
title: Brain atlases
dek: Turning a parcellation into a figure you can read
ornament: anemone
weight: 10
lead: >-
  A brain atlas is a table of region names with no picture attached. The ggseg
  family of packages turns your numbers on those regions into a plot.
facts:
  - label: Since
    value: "2018"
  - label: Atlas packages
    value: "18"
  - label: ggseg downloads
    value: ~57,000 since 2018
links:
  - text: The ggsegverse
    url: https://github.com/ggsegverse
    icon: github
  - text: The paper
    url: https://doi.org/10.1177/2515245920928009
    icon: website
---

Nearly every neuroimaging paper needs the same figure: a brain, coloured by
whatever the analysis found. Making one used to mean exporting results,
opening a different program, and losing the link between the picture and the
numbers behind it.

[ggseg](https://ggsegverse.github.io/ggseg/) does it inside ggplot2. You join
your data to an atlas by region name, and you get a brain you can facet,
theme and colour like any other plot.
[ggseg3d](https://ggsegverse.github.io/ggseg3d/) does the same in 3D, for when
you want to turn the thing around.

Didac Vidal-Piñeiro and I started it in 2018, and
[wrote it up in 2020](https://doi.org/10.1177/2515245920928009). It has since
grown into a whole family: the core packages, tools for building your own
atlases, and a package for each atlas people have asked for. Making a new
atlas is still the fiddly part, so that's where most of my work on it goes
these days.
