# AI Agent Instructions for drmowinckels.io

This is Dr. Mowinckel's personal blog and portfolio site built with Hugo.

## Writing Blog Posts

**Always use the `/drmo-voice` skill when drafting or editing blog content.**
This ensures posts match the established writing style for technical content, tutorials, and educational material.

```
/drmo-voice
```

The voice skill captures:
- Conversational yet technically precise tone
- Educational approach with clear explanations
- R and neuroimaging domain expertise
- Personal anecdotes balanced with practical content

## Line breaks

Markdown prose (`.md`, `.qmd`, `.Rmd`, READMEs) is one sentence per line, never wrapped at a column, so a one-word edit is a one-line diff.
If the surrounding text is still wrapped, reflow it rather than matching it.
The **Built site** check runs `themes/hugo-deco/tools/check-line-breaks.mjs` on every tracked Markdown file and fails on a sentence that runs on to the next line.

## Post Structure

Posts live in `content/blog/YYYY/MM-DD_slug/index.md` with frontmatter:

```yaml
---
title: Post Title
date: 'YYYY-MM-DD'
tags: [R, topic]
slug: "url-slug"
image:
  path: featured.png
  alt: "alt text for image"
description: Short SEO description, max 155 characters.
summary: Brief Summary of the post, longer than SEO, narrative form.
---
```

A post published on another site (rOpenSci, The Carpentries) gets a page with no body, `layout: redirect`, `sitemap: {disable: true}` and an `external:` map of `url` and `site`.
It gets a garnet card that links straight to the original, and no DOI or announcement.

Add the tag `R Weekly highlight` once an issue of R Weekly lists the post under its Highlight heading.

## Hugo Development

Use `/hugo-site` for site structure changes, theme modifications, or layout work.
The site uses:
- Hugo Igloo theme (custom)
- Bulma CSS framework
- SCSS for styling
- Semantic CSS class naming


## Code Standards

- Self-explanatory naming
- R code: tidyverse style
- CSS: semantic class names, minimal JavaScript

## Key Directories

| Path | Purpose |
|------|---------|
| `content/blog/` | Blog posts by year |
| `content/projects/` | Project showcases |
| `themes/hugo-igloo/` | Primary theme |
| `assets/css/` | Custom styles |
| `R/` | Helper R functions |
| `.github/scripts/` | Automation (DOI, social posting) |

## Build & Preview

```bash
hugo server -DM   # Local preview with drafts
hugo              # Build site
```

## Automation

The repo has GitHub Actions for:
- Site building and deployment
- Zenodo DOI assignment for posts
- Social media announcements: `announce.yml` runs as the last job of `build-site.yaml` on main (or manually, dry run by default) and posts to Bluesky (a thread: title, image, tags and link, then the summary as replies), Mastodon and LinkedIn via Buffer, built from the post's title, summary, tags (R becomes #rstats) and image.
  Posted channels are recorded in the post's `announced:` field so reruns never double-post.
- Newsletter: the same workflow creates a Kit broadcast (v4 API) with the post's cover image (the share card if it has none), title and summary.
  The email's look comes from the account's default Kit template; its source is `.github/kit-template.html`, and edits there must be pasted into Kit by hand.
  Dry runs save it as a Kit draft so a test email can be sent from Kit
