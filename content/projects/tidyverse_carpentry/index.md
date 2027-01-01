---
eyebrow: "Workshop"
lead: "How to work efficiently with datasets in R using the Tidyverse, a Carpentries-style workshop."
title: "R and the Tidyverse for working with data"
mark: carpentries
image:
  path: "logo.png"
  alt: "tidyverse hex sticker: the word tidyverse in white on a dark background scattered with small multicoloured hexagons."
date: 2022-06-17
tags:
  - workshop
  - tidyverse
  - carpentry
facts:
  - label: Length
    value: "4 hours to 2 days"
  - label: Style
    value: "Carpentries"
  - label: For
    value: "Beginners & base-R users"
links:
  - text: Source
    url: https://github.com/drmowinckels/tidyquintro
    icon: github
  - text: Materials
    url: https://drmowinckels.io/tidyquintro/
    icon: website
summary: |
  **Workshop**: How to work efficiently with datasets in R using the Tidyverse, a Carpentries-style workshop.
  The workshop is intended to be interactive, was initially developed to be run as a webinar, and can be expanded to single or two whole day workshop.
  The workshop is intended both for R beginners as well as intermediate R users who know base-R well but wish to learn more about the Tidyverse way of working with data. 
  At the end of the workshop you will have a grasp of the Tidyverse way of working with data, and have learned new ways of efficiently working with data in R.
---

R has become a popular tool for statistical analysis.
However, the sheer number of packages for data preparation and analysis makes R code heterogeneous, hard to read, and error-prone.

The Tidyverse is a collection of packages that work well together, with particular emphasis on streamlining data wrangling (reshaping data, adding or removing variables, and so on) in a syntax that mimics natural language.
Its aim is to make code easier both to write and to read, through a unified interface.

## What it covers

The workshop works through seven short tutorials, each building on the last:

1. **Plotting** with ggplot2, to see the data before changing it
2. **Subsetting** rows with `filter()` and columns with `select()`
3. **Chaining** steps together with the pipe
4. **Mutating**: adding or altering variables, also within groups
5. **Pivoting** between long and wide formats
6. **Summarising** the whole dataset, or one group at a time
7. **Nesting**: keeping whole data sets inside a column

## Practising as you go

The tutorials ship as an R package, built with [learnr](https://rstudio.github.io/learnr/).
Each one runs in the browser with small R consoles where learners try things out, with the tidyverse and the [palmerpenguins](https://allisonhorst.github.io/palmerpenguins/) data already loaded.
Exercises are checked as you go with [gradethis](https://pkgs.rstudio.com/gradethis/), and the plotting and subsetting tutorials end with a short quiz.

## Who it is for

The workshop is for R beginners, and for intermediate users who know base R well but want to learn the Tidyverse way of working with data.
By the end, you will have a grasp of that way of working, and new ways of handling data efficiently in R.

## How it runs

The workshop combines presentation, live coding and exercises.
It was first developed to run as a webinar, and can be expanded to a single or a two-day workshop.
