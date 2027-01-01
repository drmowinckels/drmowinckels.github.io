
<!-- README.md is generated from README.Rmd. Please edit that file -->

<p align="center">
  <a href="https://drmowinckels.io">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/img/lockup_dark.svg">
      <img src="assets/img/lockup_light.svg" alt="Dr. Mowinckel's" width="280">
    </picture>
  </a>
</p>
<p align="center"><em>R, brains and other things I build</em></p>
<p align="center">
  <a href="https://drmowinckels.io">Website</a> ·
  <a href="https://drmowinckels.io/blog/">Blog</a> ·
  <a href="https://drmowinckels.io/index.xml">RSS</a> ·
  <a href="https://drmowinckels.kit.com/f8d3131d6d">Newsletter</a>
</p>

# Dr. Mowinckel’s

This is the source for **<https://drmowinckels.io>**: my blog, talks, R packages and projects.
I write mostly about R and research software, with some neuroimaging in there, and the occasional post on life with long covid.

The site is built with [Hugo](https://gohugo.io), and most of what keeps it fresh happens on its own in GitHub Actions.

## The blog in numbers

🎉 **62** posts since **March 2018**.

📅 **10** of them in the last 12 months.

✍️ Most recent (2026-11-26): [The NOT_CRAN Line I Don’t Remember Writing](https://drmowinckels.io/blog/2026/not-cran/).

😉 I’ll post as often as I am able, and hope people find it interesting.
I’d love your feedback in the comments!

<img src="README-files/plot-1.png" alt="Bar chart of the number of blog posts published each year." width="100%" />

## What’s in here

| Where | What |
|----|----|
| `content/blog/` | Every post, one folder each, filed by year. Posts are written in R Markdown or Quarto and committed with their rendered `index.md`. |
| `content/` | The other rooms: about, talks, projects, R packages, design, newsletter. |
| `data/` | Publications, packages and talks, fetched on a schedule rather than typed by hand. |
| `scripts/` | The fetchers behind `data/`, and the content check that runs on every pull request. |
| `layouts/`, `assets/` | The few templates, shortcodes and images that belong to this site rather than to the theme. |
| `themes/hugo-deco` | The theme, as a git submodule. It lives in a private repository. |

## What runs on its own

| When | What happens |
|----|----|
| Every push and pull request | The content is checked (front matter, data files, image alt text), the site is built, and pull requests get a Netlify preview. |
| A new post lands on `main` | It gets a DOI from Zenodo, then is announced on Bluesky, Mastodon and LinkedIn, and sent to the newsletter. |
| Every morning | Pull requests labelled `pending` are merged once their post date has arrived, which is how I schedule posts. |
| Sundays | Publications are fetched from OpenAlex, packages from r-universe, and talks from my slides repository. |
| Mondays | Every external link is checked, and the broken ones are collected in an issue. |
| Wednesdays | This README is rebuilt, numbers and all. |

## Building it yourself

I’ll be honest with you: you can’t, at least not all the way.
The theme is private, so a fresh clone has an empty `themes/hugo-deco` folder and Hugo has nothing to draw the pages with.

Everything I’ve written is right here in `content/` though, and readable as it is.
If it’s the code in a post you are after, each post’s folder holds the `.Rmd` or `.qmd` it was rendered from.

For me, with access to the theme, it is:

``` sh
git clone --recurse-submodules git@github.com:drmowinckels/drmowinckels.github.io.git
cd drmowinckels.github.io
hugo server
```

## Reusing and citing

The writing and original images are licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): share and adapt them, credit me, and pass the same licence on.
The logo, the wordmark, the Mowinckel Initials typeface and the theme are not part of that, and are all rights reserved.
[LICENSE.md](LICENSE.md) has the details.

Every post written for this site is archived on Zenodo with its own DOI, and has a ready-made citation at the bottom of its page.

Found a typo, or something that no longer works?
[Open an issue](https://github.com/drmowinckels/drmowinckels.github.io/issues), or leave a comment under the post.

## All the posts

<details>

<summary>

📂 Click to expand the full list, newest first
</summary>

| Date | Title |
|:---|:---|
| 2026-11-26 | [The NOT_CRAN Line I Don’t Remember Writing](https://drmowinckels.io/blog/2026/not-cran/) |
| 2026-09-17 | [Why ggseg Atlases Became Function Calls](https://drmowinckels.io/blog/2026/atlases-as-functions/) |
| 2026-08-01 | [A Rust Crate, an R Package, and One Very Stubborn Windows Crash](https://drmowinckels.io/blog/2026/rust-in-r-rambutan/) |
| 2026-07-15 | [Outside My Stack: Building Entracte and Cairn With Claude](https://drmowinckels.io/blog/2026/outside-my-stack/) |
| 2026-06-01 | [Tidier Quarto Figures in Hugo: a Tiny Lua Filter](https://drmowinckels.io/blog/2026/quarto-hugo-figures/) |
| 2026-05-04 | [Two Years of Visible: New Angles on the Long Covid Data](https://drmowinckels.io/blog/2026/visible-year-two/) |
| 2026-04-01 | [Norway’s New ME/CFS Guidelines Got It Backwards](https://drmowinckels.io/blog/2026/mecfs-guidelines-norway/) |
| 2026-03-02 | [Dotfiles: Taming Your Dev Environment (and Your AI Coding Agents)](https://drmowinckels.io/blog/2026/dotfiles-coding-agents/) |
| 2026-02-02 | [Why Every R Package Wrapping External Tools Needs a sitrep() Function](https://drmowinckels.io/blog/2026/sitrep-functions/) |
| 2026-01-19 | [Year in review — 2025](https://drmowinckels.io/blog/2026/year-in-review-2025/) |
| 2025-12-28 | [R Package Development Advent Calendar 2025: A Complete Journey](https://drmowinckels.io/blog/2025/rpackage-dev-calendar/) |
| 2025-11-01 | [Mastering Apply: From Matrices to Multidimensional Neuroimaging Data](https://drmowinckels.io/blog/2025/apply-multidimensional/) |
| 2025-10-31 | [Neon Ghosts with ggplot2](https://drmowinckels.io/blog/2025/neon-ghosts/) |
| 2025-10-01 | [Mapply: When You Need to Iterate Over Multiple Inputs](https://drmowinckels.io/blog/2025/mapply/) |
| 2025-09-02 | [Hugo modules vs. Git submodules: manage your website more easily](https://drmowinckels.io/blog/2025/submodules/) |
| 2025-08-01 | [Automate LinkedIn Carousels with R and Gemini](https://drmowinckels.io/blog/2025/linkedin_gemini/) |
| 2025-07-01 | [Decoding OAuth2 M2M with httr2: Client Setup & API Testing](https://drmowinckels.io/blog/2025/httr2_client/) |
| 2025-06-02 | [Unmasking Long Covid: PCA & Clustering Analysis of Symptom Syndromes](https://drmowinckels.io/blog/2025/visible-pca/) |
| 2025-05-01 | [A year with Visible Long-Covid Tracking](https://drmowinckels.io/blog/2025/visible/) |
| 2025-04-01 | [Positron: current joys and pains](https://drmowinckels.io/blog/2025/positron-debugging/) |
| 2025-03-03 | [Harness Local LLMs and GitHub Copilot for Enhanced R Package Development](https://drmowinckels.io/blog/2025/ollama/) |
| 2025-02-01 | [Cracking the LinkedIn API through R](https://drmowinckels.io/blog/2025/linkedin-api/) |
| 2025-01-01 | [The difficult year](https://drmowinckels.io/blog/2025/the-difficult-year/) |
| 2024-12-02 | [Posting to Bluesky from R](https://drmowinckels.io/blog/2024/bluesky/) |
| 2024-11-01 | [Reading in multiple files without loops](https://drmowinckels.io/blog/2024/lapply-files/) |
| 2024-10-07 | [Creating post summary with AI from Hugging Face](https://drmowinckels.io/blog/2024/ai-blog-summary/) |
| 2024-09-06 | [Making your blog FAIR](https://drmowinckels.io/blog/2024/fair-blog/) |
| 2024-08-01 | [Positron IDE - A new IDE for data science](https://drmowinckels.io/blog/2024/positron/) |
| 2024-07-01 | [Improving your GitHub Profile](https://drmowinckels.io/blog/2024/github-profile/) |
| 2024-06-01 | [Customise your R startup message](https://drmowinckels.io/blog/2024/rproject/) |
| 2024-05-01 | [The IDEs I use](https://drmowinckels.io/blog/2024/ide/) |
| 2024-04-01 | [Too much git cleaning](https://drmowinckels.io/blog/2024/git-clean-woes/) |
| 2024-03-01 | [Setting up a Freesurfer LMM through R](https://drmowinckels.io/blog/2024/freesurfer-lmm-r/) |
| 2024-02-01 | [Teaching you - teaching me](https://drmowinckels.io/blog/2024/teaching-unlocks/) |
| 2024-01-01 | [New year, New blog](https://drmowinckels.io/blog/2024/newyear-newblog/) |
| 2023-11-03 | [Reorganising Hugo Content and Aliasing](https://drmowinckels.io/blog/2023/reorganising-hugo/) |
| 2023-09-26 | [Posit::conf 2023](https://drmowinckels.io/blog/2023/positconf-2023/) |
| 2022-12-01 | [Advent of R Functions](https://drmowinckels.io/blog/2022/advent-of-r-functions/) |
| 2022-11-07 | [Let’s Get Apply’ing](https://drmowinckels.io/blog/2022/lets-get-applying/) |
| 2021-12-17 | [Rmarkdown Child Templates](https://drmowinckels.io/blog/2021/rmarkdown-child-templates/) |
| 2021-12-04 | [Adding giscus to your blogdown site](https://drmowinckels.io/blog/2021/adding-giscus-to-your-blogdown-site/) |
| 2021-03-23 | [Using GitHub Actions to Build your Hugo Website](https://drmowinckels.io/blog/2021/using-github-actions-to-build-your-hugo-website/) |
| 2021-03-14 | [New {ggseg} with Geom!](https://drmowinckels.io/blog/2021/new-ggseg-with-geom/) |
| 2020-12-31 | [New Year’s Wishes](https://drmowinckels.io/blog/2020/new-year-s-wishes/) |
| 2020-12-25 | [R-Package Advent Calendar 2020](https://drmowinckels.io/blog/2020/r-package-advent-calendar/) |
| 2020-06-24 | [The Linear Regression Family in R](https://drmowinckels.io/blog/2020/the-linear-regression-family-in-r/) |
| 2020-05-25 | [Changing your Blogdown Workflow](https://drmowinckels.io/blog/2020/changing-you-blogdown-workflow/) |
| 2020-04-30 | [Using Freesurfer annotation files to plot in R](https://drmowinckels.io/blog/2020/using-freesurfer-annotation-files-to-plot-in-r/) |
| 2019-12-11 | [Do you wanna build a snowman?](https://drmowinckels.io/blog/2019/do-you-wanna-build-a-snowman/) |
| 2019-12-06 | [ggseg3d - creating interactive brain segmentation plots with plotly](https://drmowinckels.io/blog/2019/ggseg3d-creating-interactive-brain-segmentation-plots-with-plotly/) |
| 2019-11-16 | [Plotting GAMM interactions with ggplot2](https://drmowinckels.io/blog/2019/plotting-gamm-interactions-with-ggplot2/) |
| 2019-07-17 | [R for Psychologists - part II](https://drmowinckels.io/blog/2019/r-for-psychologists-part-ii/) |
| 2019-02-02 | [Building tidy tools - a quick recap of RStudio::conf 2019 workshop & teeny demonstration](https://drmowinckels.io/blog/2019/building-tidy-tools-a-quick-recap-of-rstudio-conf-2019-workshop/) |
| 2019-01-19 | [Why RStudio::conf is the best conference experience I have had](https://drmowinckels.io/blog/2019/why-rstudio-conf-is-the-best-conference-experience-i-have-had/) |
| 2018-12-13 | [Christmas tree in ggplot](https://drmowinckels.io/blog/2018/christmas-tree-in-ggplot/) |
| 2018-11-09 | [R for psychologists - just dive into it!](https://drmowinckels.io/blog/2018/r-just-dive-into-it/) |
| 2018-10-01 | [Get the brain animated!](https://drmowinckels.io/blog/2018/get-the-brain-animated/) |
| 2018-08-30 | [Introducing the ggseg R-package for brain segmentations](https://drmowinckels.io/blog/2018/introducing-the-ggseg-r-package-for-brain-segmentations/) |
| 2018-05-25 | [Circular plots in R and adding images](https://drmowinckels.io/blog/2018/circluar-plots-in-r-and-adding-images/) |
| 2018-05-07 | [Adding external images to plots](https://drmowinckels.io/blog/2018/adding-external-images-to-plots/) |
| 2018-04-05 | [GAMM random effects](https://drmowinckels.io/blog/2018/gamm-random-effects/) |
| 2018-03-08 | [GAMM spaghetti plots in R with ggplot](https://drmowinckels.io/blog/2018/gamm-spaghetti-plots-in-r-with-ggplot/) |

</details>

------------------------------------------------------------------------

*Automated README inspired by [Matt Dray](https://www.rostrum.blog/2021/04/14/gha-readme/) and [Piping Hot Data](https://github.com/shannonpileggi/pipinghotdata_distill/blob/master/README.Rmd).*

*Updated 2026-12-31 00:19 CET*
