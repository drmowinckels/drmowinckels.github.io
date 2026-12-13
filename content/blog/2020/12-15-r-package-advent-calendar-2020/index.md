---
doi: 10.5281/zenodo.13273508
title: 'R-Package Advent Calendar 2020'
author: "Athanasia M. Mowinckel"
date: '2020-12-25'
categories: []
tags:
  - R
  - Advent calendar
  - Packages
output:
  html_document:
    keep_md: yes
always_allow_html: yes
image:
  path: "featured.png"
  alt: "Disney's Chip and Dale hugging happily on a Christmas tree branch, surrounded by baubles, tinsel and a candy cane."
type: blog
slug: "r-package-advent-calendar"
aliases:
  - '/blog/2020-12-15-r-package-advent-calendar-2020'
  - '/blog/r-package-advent-calendar-2020'
summary: This year, I started a Twitter advent calendar showcasing one R-package per day, each of which I find essential for my work. The aim is to highlight useful packages, both familiar and lesser-known, and offer insights into their functionalities. Follow along to discover packages from CRAN, BioConductor, GitHub, and more, and perhaps find new tools to enhance your work.
description: Discover useful R-packages in my Twitter advent calendar. One essential package per day, each offering unique functionalities to enhance your work.
---

This year has been truly something different for us all. 
Blogging has definitely taken a toll, as real life has been quite something to handle.
So, in order to end the year with a bang, and something fun, I started a twitter advent calendar!


The advent calendar is one R-package per day that I personally use and find very useful in my work. 
The hope is that it would give people a mix of familiar and less familiar packages that might help their work too. 
In each package sub-thread, I try to highlight some functions or functionality from the various packages that I like in particular.
There are so many packages on CRAN and other online repositories (BioConductor, GitHub, Gitlab, NeuroConductor etc.), that it can be hard to find something to help you along. 
I hope this atleast points you in a good direction.
There are other packages that could cover some or all of the same functionality as the ones listed here, but these are the ones I personally use.




| Date | Package |
|---|---|
| 2020-12-01 | [distill](https://twitter.com/DrMowinckels/status/1334054102905593861) |
| 2020-12-02 | [here](https://twitter.com/DrMowinckels/status/1334055725644058624) |
| 2020-12-03 | [glue](https://twitter.com/DrMowinckels/status/1334404923564437504) |
| 2020-12-04 | [holepunch](https://twitter.com/DrMowinckels/status/1334770520953417729) |
| 2020-12-05 | [xaringan](https://twitter.com/DrMowinckels/status/1335302958989398016) |
| 2020-12-06 | [usethis](https://twitter.com/DrMowinckels/status/1335691689764204544) |
| 2020-12-07 | [nettskjemar](https://twitter.com/DrMowinckels/status/1335858603891232768) |
| 2020-12-08 | [stringr](https://twitter.com/DrMowinckels/status/1336215088089493504) |
| 2020-12-09 | [kableExtra](https://twitter.com/DrMowinckels/status/1336575636324954113) |
| 2020-12-10 | [patchwork](https://twitter.com/DrMowinckels/status/1336943011389992961) |
| 2020-12-11 | [rticles](https://twitter.com/DrMowinckels/status/1337305681385414656) |
| 2020-12-12 | [forcats](https://twitter.com/DrMowinckels/status/1337869018129195012) |
| 2020-12-13 | [vitae](https://twitter.com/DrMowinckels/status/1338028973708677120) |
| 2020-12-14 | [pbmcapply](https://twitter.com/DrMowinckels/status/1338400483229261824) |
| 2020-12-15 | [lubridate](https://twitter.com/DrMowinckels/status/1338802526955728896) |
| 2020-12-16 | [magick](https://twitter.com/DrMowinckels/status/1339110009427423233) |
| 2020-12-17 | [papayar](https://twitter.com/DrMowinckels/status/1339491287003783169) |
| 2020-12-18 | [learnr](https://twitter.com/DrMowinckels/status/1339902456382296064) |
| 2020-12-19 | [janitor](https://twitter.com/DrMowinckels/status/1340205260317581312) |
| 2020-12-20 | [xaringanExtra](https://twitter.com/DrMowinckels/status/1340566661712257030) |
| 2020-12-21 | [reactable](https://twitter.com/DrMowinckels/status/1340938927734222848) |
| 2020-12-22 | [broom](https://twitter.com/DrMowinckels/status/1341293669001932805) |
| 2020-12-23 | [rio](https://twitter.com/DrMowinckels/status/1341655830337302531) |
| 2020-12-24 | pkgdown |



## How I selected a package per day

Before I started the calendar (one day late!), I sat down and wrote a list of all the packages I wanted in my advent calendar.

The rules were:

- One package per day  
- I must personally use it  
- I can find easy examples of why I like using it  

The point of the calendar was to do something fun, that others might find useful, and that would highlight and give credit to great packages.
But I also did not have the possibility of spending lots of time researching other alternative options or the like, it was to be a light-weight and easy thing for me to do. 

So i wrote down my list in R:



```r
pks <- c("usethis", "rio", "distill", 
         "boom", "patchwork", "holepunch",
         "learnr", "xaringan", "magick",
         "nettskjemar", "pkgdown", "here",
         "rticles", "vitae", "xaringanExtra",
         "stringr", "forcats", "lubridate", 
         "glue", "janitor", "pbmcapply",
         "kableExtra", "papayar", "reactable")
```

Then I made a little function that would draw a random one every time I ran it, while omitting the ones I had drawn before


```r
get_todays <- function(completed, pkgs){
  days <- 1:24
  days <- days[!days %in% completed]
  k <- sample(days, 1)  
  cat(pkgs[k], "\n")
  k
}
```


Now I had an itty bitty function that would draw from my list by random each day, so I did not have to think about the order of things. 
Every day I drew a new package, tweeted about it, and added it to the completed list.


```r
completed <- c(3, 12, 19, 6, 8, 1, 
               10, 16, 22, 5, 
               17, 21, 18, 9, 7)

get_todays(completed, pks)
```

```
## rticles
```

```
## [1] 13
```

Now, there is a slight problem with my function.
I forgot to add a random seed, as pointed out by [Tobias Busch](https://twitter.com/tobilottii)

So, always room for improvement! If I do something similar next year, I'll be sure to add that!

Have a great Christmas, everyone!





