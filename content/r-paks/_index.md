---
title: R packages
layout: hexwall
# Packages had pages of their own on the old site; they now open on the wall.
aliases: [/r-paks/ggseg/, /r-paks/ggseg3d/, /r-paks/ggsegextra/, /r-paks/nettskjemar/]
lead: "What I maintain, pulled weekly from r-universe. Most-starred first; the ggseg brain atlases live on [ggsegverse](https://ggsegverse.github.io). Open one for the details."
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
