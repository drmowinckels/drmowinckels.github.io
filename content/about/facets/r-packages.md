---
title: R packages
dek: Tools I needed, tidied up so others can use them too
ornament: anemone
weight: 20
lead: >-
  Forty-odd packages, most of them small. Each one started as a problem I kept
  solving by hand, until I finally sat down and turned it into a function.
facts:
  - label: Maintained
    value: "41"
  - label: On CRAN
    value: "7"
  - label: Most downloaded
    value: ggseg, ~57,000 since 2018
links:
  - text: r-universe
    url: https://drmowinckels.r-universe.dev
    icon: website
  - text: GitHub
    url: https://github.com/drmowinckels
    icon: github
  - text: The package wall
    url: /r-paks/
    icon: website
---

Most of my packages exist because a task came up a third time. The first
time I do it by hand. The second time I copy the script. The third time, I
admit defeat and write the function, the tests and the documentation, so
neither I nor anyone else has to think about it again.

So they're a mixed bunch. Some are infrastructure for the places I work:
[nettskjemar](https://github.com/capro-uio/nettskjemar) talks to the University
of Oslo's survey service, and [tsdrtools](https://github.com/lcbc-uio/tsdrtools)
makes working on TSD, the university's secure research cluster, a little less
painful. Some are for the community:
[meetupr](https://rladies.github.io/meetupr/) is what RLadies+ chapters use to
pull their events. And some, like
[neuromapr](https://lcbc-uio.github.io/neuromapr/), grew out of the
brain-atlas work and took on a life of their own.

I'll be honest: the code is rarely the hard part. The hard part is naming the
function, deciding what it returns when there is nothing to return, and
writing the documentation so someone can use it without asking me. I've got
better at that by teaching people to build their own packages, because nothing
shows you where your docs are thin faster than a room full of people trying
to follow them.

Everything ends up on [r-universe](https://drmowinckels.r-universe.dev). The
ones that are stable and broadly useful also go to CRAN.
