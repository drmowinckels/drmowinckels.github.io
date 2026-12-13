---
eyebrow: "R packages"
lead: "A set of R packages for brain region visualisation, built on ggplot2."
title: The ggsegverse
mark: ggsegverse
image:
  path: "ggseg.png"
  alt: "ggseg hex sticker: a lateral view of the brain with cortical regions in distinct colours above the word ggseg."
date: 2020-07-01
weight: 1
aliases:
  - /projects/ggseg-suite/
summary: |
  **R packages**: The ggsegverse is a set of R packages for brain region visualisation, built on ggplot2.
  The packages plot brain atlas data directly as 2D brains or brain slices through ggplot2, and as 3D meshes.
  They are intended to create easier workflows for researchers working in R and neuroimaging, reducing the need to switch between software too often.
facts:
  - label: Since
    value: "2018"
  - label: Language
    value: "R"
  - label: Core packages
    value: "5"
links:
  - text: GitHub
    url: https://github.com/ggsegverse
    icon: github
  - text: Website
    url: https://ggsegverse.github.io/
    icon: website
  - text: r-universe
    url: https://ggsegverse.r-universe.dev
    icon: website
---

Almost every analysis of brain MRI ends in numbers per region: a thickness, a volume, an effect size for each area of an atlas.
The ggsegverse turns those numbers into pictures without leaving R.
It started in 2018 as a single package, ggseg, and has grown into a family of packages under its own [GitHub organisation](https://github.com/ggsegverse).

## The core packages

- **[ggseg](https://ggsegverse.github.io/ggseg/)** adds a geom and a position to ggplot2, so a brain atlas is just another layer.
  Faceting, scales and themes work as they do for any other plot.
- **[ggseg3d](https://ggsegverse.github.io/ggseg3d/)** draws the same atlases as interactive 3D meshes with Three.js, or renders static images for papers through rgl and rayshader.
- **[ggseg.formats](https://ggsegverse.github.io/ggseg.formats/)** holds the atlas class every other package shares, with a handful of bundled atlases and readers for FreeSurfer statistics files.
- **[ggseg.extra](https://ggsegverse.github.io/ggseg.extra/)** builds new atlases from FreeSurfer annotations, GIFTI and CIFTI surfaces, cerebellar flatmaps and volumetric NIfTI images.
- **[ggseg.meshes](https://ggsegverse.github.io/ggseg.meshes/)** supplies extra cortical and cerebellar surfaces to draw on.

## The atlases

Beyond the atlases that ship with the core, the [ggsegverse r-universe](https://ggsegverse.r-universe.dev) carries {{< r-universe-count universe="ggsegverse" prefix="ggseg" exclude="ggseg ggseg3d ggseg.formats ggseg.extra ggseg.meshes" >}} atlas packages, covering cortical, subcortical, white-matter and cerebellar parcellations.

Missing one?
The [atlas wishlist](https://github.com/orgs/ggsegverse/discussions/categories/atlas-wishlist) is the place to ask, or ggseg.extra is the place to build it.

There is also an experimental Python port, [ggsegpy](https://ggsegverse.github.io/ggsegpy/), built on plotnine.

## Citing

If you use the ggsegverse in your research, please cite Mowinckel, A. M., & Vidal-Piñeiro, D. (2020). Visualization of brain statistics with R packages ggseg and ggseg3d. _Advances in Methods and Practices in Psychological Science_, 3(4), 466–483.
[doi:10.1177/2515245920928009](https://doi.org/10.1177/2515245920928009)

## Talks

{{< talks tag="ggseg" >}}
