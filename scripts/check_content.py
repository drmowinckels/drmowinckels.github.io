#!/usr/bin/env python3
"""Checks the site's content and data, and the HTML Hugo builds from them.

    python3 scripts/check_content.py source
    python3 scripts/check_content.py built public/

Each problem prints as a GitHub annotation on the file that needs the fix.
"""

import datetime
import json
import re
import sys
from html.parser import HTMLParser
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
CONTENT = ROOT / "content"
DATA = ROOT / "data"

BLOG_REQUIRED = ("title", "date", "tags", "slug", "summary", "description")
DESCRIPTION_MAX = 160
# A new tag is a deliberate addition here, not a spelling that drifted.
ALLOWED_TAGS = {
    "advent calendar", "AI", "API", "apply", "blogdown", "debugging", "ggseg", "git", "GitHub",
    "GitHub Actions", "health data", "Hugo", "IDE", "longcovid", "mecfs", "neuroimaging",
    "open science", "package development", "plotting", "Positron", "Quarto", "R", "R Markdown",
    "R Weekly highlight", "reflections", "RStudio", "Rust", "statistics", "teaching", "tooling",
}
BLOG_KEYS = set(BLOG_REQUIRED) | {
    "aliases",
    "allow_html",
    "always_allow_html",
    "announced",
    "bibliography",
    "citation",
    "code-fold",
    "code-summary",
    "doi",
    "doi2",
    "draft",
    "editor_options",
    "execute",
    "external",
    "format",
    "image",
    "layout",
    "output",
    "series",
    "sitemap",
    "toc",
}

DATA_SCHEMAS = {
    "packages": {
        "name": str,
        "title": str,
        "description": str,
        "on_cran": bool,
        "source": "url?",
        "docs": "url?",
    },
    "publications": {
        "title": str,
        "year": int,
        "venue": str,
        "url": "url",
        "authors": list,
    },
    "talks": {"title": str, "date": str, "url": "url"},
}

FRONTMATTER = re.compile(r"\A---[ \t]*\r?\n(.*?)^---[ \t]*(?:\r?\n|\Z)", re.S | re.M)

problems = []
warnings = []


def relative(path):
    return Path(path).relative_to(ROOT) if Path(path).is_absolute() else path


def problem(path, message):
    problems.append((relative(path), message))


def warning(path, message):
    warnings.append((relative(path), message))


def frontmatter(path):
    match = FRONTMATTER.match(path.read_text(encoding="utf-8"))
    if not match:
        problem(path, "no YAML frontmatter between --- lines")
        return None
    try:
        data = yaml.safe_load(match.group(1)) or {}
    except yaml.YAMLError as error:
        problem(path, f"frontmatter is not valid YAML: {error}".splitlines()[0])
        return None
    if not isinstance(data, dict):
        problem(path, "frontmatter is not a mapping")
        return None
    return data


def is_date(value):
    if isinstance(value, (datetime.date, datetime.datetime)):
        return True
    try:
        datetime.datetime.fromisoformat(str(value).replace("Z", "+00:00"))
        return True
    except ValueError:
        return False


BUNDLE_IMAGE = re.compile(r"(featured|cover|thumbnail|logo)\.[a-z]+$")


def check_image(path, fm):
    """image is a map of path and alt; alt alone describes a bundle image found by name."""
    image = fm.get("image")
    if "image_alt" in fm:
        problem(path, "image_alt is no longer read; move it under image as alt")
    if image is None:
        return
    if not isinstance(image, dict) or set(image) - {"path", "alt"}:
        problem(path, f"image should be a map of path and alt, got {image!r}")
        return
    src = image.get("path")
    if src and not (path.parent / src).is_file() and not (ROOT / "static" / str(src).lstrip("/")).is_file():
        problem(path, f"image {src!r} does not exist")
    if not src and not any(BUNDLE_IMAGE.match(f.name) for f in path.parent.iterdir()):
        problem(path, "image has an alt but no path, and the bundle has no featured/cover/thumbnail/logo image")
    if not str(image.get("alt") or "").strip():
        problem(path, "image has no alt describing it")


def check_post(path, fm):
    for key in BLOG_REQUIRED:
        if fm.get(key) in (None, "", []):
            problem(path, f"frontmatter is missing {key}")
    for key in sorted(set(fm) - BLOG_KEYS):
        problem(path, f"unknown frontmatter key {key!r} (a typo, or add it to BLOG_KEYS)")
    description = " ".join(str(fm.get("description") or "").split())
    if len(description) > DESCRIPTION_MAX:
        warning(path, f"description is {len(description)} characters; search results cut it at about {DESCRIPTION_MAX}")
    if "date" in fm and not is_date(fm["date"]):
        problem(path, f"date {fm['date']!r} is not an ISO date")
    for key in ("tags", "series"):
        values = fm.get(key)
        if values is not None and not (isinstance(values, list) and all(isinstance(v, str) and v.strip() for v in values)):
            problem(path, f"{key} must be a list of non-empty strings")
    if isinstance(fm.get("tags"), list):
        for tag in fm["tags"]:
            if isinstance(tag, str) and tag not in ALLOWED_TAGS:
                problem(path, f"tag {tag!r} is not one of the site's tags (see ALLOWED_TAGS)")
    check_image(path, fm)
    check_external(path, fm)


def check_external(path, fm):
    """external is where a post was published, and its page only redirects there."""
    external = fm.get("external")
    if (external is not None) != (fm.get("layout") == "redirect"):
        problem(path, "external and layout: redirect go together")
    if external is None:
        return
    if not isinstance(external, dict) or set(external) != {"url", "site"} or not all(external.values()):
        problem(path, f"external should be a map of url and site, got {external!r}")
    elif not re.match(r"https?://\S+$", str(external["url"])):
        problem(path, f"external url is not an http(s) URL: {external['url']!r}")


SYNCED_KEYS = ("title", "date", "slug", "tags", "series", "summary", "description", "image")


def normalised(value):
    if isinstance(value, str):
        return " ".join(value.split())
    if isinstance(value, (datetime.date, datetime.datetime)):
        return value.isoformat()[:10]
    if isinstance(value, list):
        return [normalised(v) for v in value]
    if isinstance(value, dict):
        return {k: normalised(v) for k, v in value.items()}
    return value


def check_sync(path, fm):
    """The rendered index.md must say what its .qmd/.Rmd source says."""
    for name in ("index.qmd", "index.Rmd"):
        source_path = path.parent / name
        if not source_path.is_file():
            continue
        source = frontmatter(source_path)
        if source is None:
            continue
        for key in SYNCED_KEYS:
            if key not in source and key in fm:
                problem(path, f"{key} is missing from {name}, so re-rendering it would drop it")
            elif key in source and normalised(source[key]) != normalised(fm.get(key)):
                problem(path, f"{key} differs from {name}; re-render, or copy it across")


def check_source():
    aliases = {}
    for path in sorted(CONTENT.rglob("*.md")):
        if path.name not in ("index.md", "_index.md") and path.parent == CONTENT / "blog":
            continue
        fm = frontmatter(path)
        if fm is None:
            continue
        if path.name == "index.md" and path.is_relative_to(CONTENT / "blog"):
            check_post(path, fm)
            check_sync(path, fm)
        elif path.is_relative_to(CONTENT / "projects") or path.is_relative_to(CONTENT / "design"):
            check_image(path, fm)
        aliases_here = fm.get("aliases") or []
        for alias in [aliases_here] if isinstance(aliases_here, str) else aliases_here:
            key = "/" + str(alias).strip("/") + "/"
            if key in aliases:
                problem(path, f"alias {alias!r} is also claimed by {aliases[key]}")
            aliases[key] = path.relative_to(ROOT)

    for name, schema in DATA_SCHEMAS.items():
        files = sorted((DATA / name).glob("*.json"))
        if not files:
            problem(DATA / name, "should hold one JSON file per record")
        for path in files:
            try:
                record = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError) as error:
                problem(path, f"cannot be read as JSON: {error}")
                continue
            if not isinstance(record, dict):
                problem(path, f"is not an object: {record!r}")
                continue
            for field, kind in schema.items():
                value = record.get(field)
                if kind == "url?" and value is None:
                    continue
                if kind in ("url", "url?"):
                    if not (isinstance(value, str) and re.match(r"https?://\S+$", value)):
                        problem(path, f"{field} is not an http(s) URL: {value!r}")
                elif (
                    not isinstance(value, kind)
                    or (kind is int and isinstance(value, bool))
                    or (kind is str and not value.strip())
                ):
                    problem(path, f"{field} should be a non-empty {kind.__name__}, got {value!r}")


class BodyImages(HTMLParser):
    """Collects <img> and <iframe> tags that sit inside a .prose element."""

    VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr"}

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack = []
        self.found = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        in_prose = any(prose for _, prose, _ in self.stack)
        hidden = any(h for _, _, h in self.stack) or attrs.get("aria-hidden") == "true"
        if in_prose and not hidden and tag in ("img", "iframe"):
            self.found.append((tag, attrs, self.getpos()[0]))
        if tag not in self.VOID:
            classes = (attrs.get("class") or "").split()
            self.stack.append((tag, in_prose or "prose" in classes, hidden))

    def handle_endtag(self, tag):
        for i in range(len(self.stack) - 1, -1, -1):
            if self.stack[i][0] == tag:
                del self.stack[i:]
                break


def check_built(public):
    for page in sorted(public.rglob("*.html")):
        parser = BodyImages()
        parser.feed(page.read_text(encoding="utf-8", errors="replace"))
        where = page.relative_to(public)
        for tag, attrs, line in parser.found:
            if tag == "img" and attrs.get("role") != "presentation" and not (attrs.get("alt") or "").strip():
                problems.append((where, f"line {line}: image {attrs.get('src', '?')} has no alt text"))
            if tag == "iframe" and not (attrs.get("title") or "").strip():
                problems.append((where, f"line {line}: iframe {attrs.get('src', '?')} has no title"))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == "source":
        check_source()
    elif len(sys.argv) == 3 and sys.argv[1] == "built":
        check_built(Path(sys.argv[2]))
    else:
        sys.exit(__doc__)
    for path, message in warnings:
        print(f"::warning file={path}::{message}")
    for path, message in problems:
        print(f"::error file={path}::{message}")
    print(f"{len(problems)} problem(s), {len(warnings)} warning(s)", file=sys.stderr)
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main()
