import json
import sys
import tempfile
import textwrap
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import check_content as checker  # noqa: E402

GOOD_POST = """\
---
title: A post
date: '2025-01-01'
tags: [R]
slug: a-post
summary: What it is about.
description: What it is about, for search.
image:
  path: featured.png
  alt: A bar chart.
---

Body.
"""

GOOD_DATA = {
    "packages": {"name": "p", "title": "P", "description": "d", "on_cran": True, "source": None, "docs": "https://x.org"},
    "publications": {"title": "T", "year": 2020, "venue": "V", "url": "https://doi.org/x", "authors": ["A"]},
    "talks": {"title": "T", "date": "2020-01-01", "url": "https://x.org"},
}


class Site:
    def __init__(self):
        self.dir = tempfile.TemporaryDirectory()
        self.root = Path(self.dir.name)
        for name, record in GOOD_DATA.items():
            self.write(f"data/{name}/one.json", json.dumps(record))

    def write(self, rel, text):
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(text) if isinstance(text, bytes) else path.write_text(text)
        return path

    def post(self, text=GOOD_POST, rel="content/blog/2025/a-post"):
        self.write(f"{rel}/featured.png", b"png")
        return self.write(f"{rel}/index.md", text)

    def check_source(self):
        checker.ROOT, checker.CONTENT, checker.DATA = self.root, self.root / "content", self.root / "data"
        checker.problems.clear()
        checker.warnings.clear()
        checker.check_source()
        return [message for _, message in checker.problems]


def check_built(html):
    with tempfile.TemporaryDirectory() as public:
        Path(public, "index.html").write_text(html)
        checker.problems.clear()
        checker.check_built(Path(public))
        return [message for _, message in checker.problems]


class SourceChecks(unittest.TestCase):
    def setUp(self):
        self.site = Site()
        self.addCleanup(self.site.dir.cleanup)

    def test_a_complete_post_passes(self):
        self.site.post()
        self.assertEqual(self.site.check_source(), [])

    def test_a_missing_required_key_is_named(self):
        self.site.post(GOOD_POST.replace("description: What it is about, for search.\n", ""))
        self.assertEqual(self.site.check_source(), ["frontmatter is missing description"])

    def test_a_misspelt_key_is_caught(self):
        self.site.post(GOOD_POST.replace("summary:", "ssummary:"))
        problems = self.site.check_source()
        self.assertIn("frontmatter is missing summary", problems)
        self.assertTrue(any("'ssummary'" in p for p in problems))

    def test_an_image_needs_alt_text_and_a_file(self):
        self.site.post(GOOD_POST.replace("  path: featured.png\n  alt: A bar chart.\n", "  path: gone.png\n"))
        self.assertCountEqual(self.site.check_source(), ["image 'gone.png' does not exist", "image has no alt describing it"])

    def test_a_long_description_warns_without_failing(self):
        self.site.post(GOOD_POST.replace("description: What it is about, for search.", "description: " + "word " * 40))
        self.assertEqual(self.site.check_source(), [])
        self.assertEqual([m for _, m in checker.warnings], ["description is 199 characters; search results cut it at about 160"])

    def test_keys_the_site_no_longer_uses_are_caught(self):
        self.site.post(GOOD_POST.replace("slug: a-post\n", "slug: a-post\nauthor: Someone\n"))
        self.assertEqual(self.site.check_source(), ["unknown frontmatter key 'author' (a typo, or add it to BLOG_KEYS)"])

    def test_a_bad_date_is_caught(self):
        self.site.post(GOOD_POST.replace("'2025-01-01'", "'first of May'"))
        self.assertEqual(self.site.check_source(), ["date 'first of May' is not an ISO date"])

    def test_frontmatter_must_match_its_source(self):
        self.site.post()
        self.site.write("content/blog/2025/a-post/index.qmd", GOOD_POST.replace("slug: a-post", "slug: old-slug"))
        self.assertEqual(self.site.check_source(), ["slug differs from index.qmd; re-render, or copy it across"])

    def test_a_key_the_source_lacks_would_be_lost_on_re_render(self):
        self.site.post()
        self.site.write("content/blog/2025/a-post/index.Rmd", GOOD_POST.replace("slug: a-post\n", ""))
        self.assertEqual(self.site.check_source(), ["slug is missing from index.Rmd, so re-rendering it would drop it"])

    def test_folded_and_single_line_text_count_as_the_same(self):
        self.site.post()
        folded = GOOD_POST.replace("summary: What it is about.", "summary: >-\n  What it\n  is about.")
        folded = folded.replace("  alt: A bar chart.", "  alt: >\n    A bar\n    chart.")
        self.site.write("content/blog/2025/a-post/index.Rmd", folded)
        self.assertEqual(self.site.check_source(), [])

    def test_two_pages_cannot_claim_one_alias(self):
        with_alias = GOOD_POST.replace("slug: a-post\n", "slug: a-post\naliases: [/old/]\n")
        self.site.post(with_alias)
        self.site.post(with_alias.replace("a-post", "b-post"), rel="content/blog/2025/b-post")
        problems = self.site.check_source()
        self.assertEqual(len(problems), 1)
        self.assertIn("alias '/old/' is also claimed by", problems[0])

    def test_data_records_are_checked(self):
        self.site.post()
        self.site.write("data/talks/one.json", json.dumps({"title": "T", "date": "2020", "url": "not a url"}))
        self.assertEqual(self.site.check_source(), ["url is not an http(s) URL: 'not a url'"])

    def test_tags_must_be_a_list_of_words(self):
        self.site.post(GOOD_POST.replace("tags: [R]", "tags: R"))
        self.assertEqual(self.site.check_source(), ["tags must be a list of non-empty strings"])

    def test_a_tag_outside_the_list_is_caught(self):
        self.site.post(GOOD_POST.replace("tags: [R]", "tags: [R, rstats]"))
        self.assertEqual(self.site.check_source(), ["tag 'rstats' is not one of the site's tags (see ALLOWED_TAGS)"])

    def test_a_series_is_a_list_and_matches_its_source(self):
        in_series = GOOD_POST.replace("tags: [R]", "tags: [R]\nseries: [The apply family]")
        self.site.post(in_series)
        self.site.write("content/blog/2025/a-post/index.qmd", in_series.replace("The apply family", "Apply"))
        self.assertEqual(self.site.check_source(), ["series differs from index.qmd; re-render, or copy it across"])
        self.site.post(GOOD_POST.replace("tags: [R]", "tags: [R]\nseries: The apply family"))
        self.site.write("content/blog/2025/a-post/index.qmd", GOOD_POST.replace("tags: [R]", "tags: [R]\nseries: The apply family"))
        self.assertEqual(self.site.check_source(), ["series must be a list of non-empty strings"])

    def test_project_pages_need_alt_text_for_their_image(self):
        self.site.post()
        self.site.write("content/projects/p/logo.png", b"png")
        self.site.write("content/projects/p/index.md", "---\ntitle: P\nimage:\n  path: logo.png\n---\n")
        self.assertEqual(self.site.check_source(), ["image has no alt describing it"])

    def test_an_alt_alone_describes_the_bundle_image_found_by_name(self):
        self.site.post()
        self.site.write("content/design/d/featured.jpg", b"jpg")
        self.site.write("content/design/d/index.md", "---\ntitle: D\nimage:\n  alt: A poster.\n---\n")
        self.site.write("content/design/e/index.md", "---\ntitle: E\nimage:\n  alt: A poster.\n---\n")
        problems = self.site.check_source()
        self.assertEqual(problems, ["image has an alt but no path, and the bundle has no featured/cover/thumbnail/logo image"])

    def test_the_flat_image_keys_are_caught(self):
        self.site.post(GOOD_POST.replace("image:\n  path: featured.png\n  alt: A bar chart.\n", "image: featured.png\nimage_alt: A bar chart.\n"))
        problems = self.site.check_source()
        self.assertIn("image_alt is no longer read; move it under image as alt", problems)
        self.assertIn("image should be a map of path and alt, got 'featured.png'", problems)

    def test_the_image_map_must_match_its_source(self):
        self.site.post()
        self.site.write("content/blog/2025/a-post/index.qmd", GOOD_POST.replace("alt: A bar chart.", "alt: A line chart."))
        self.assertEqual(self.site.check_source(), ["image differs from index.qmd; re-render, or copy it across"])

    def test_a_post_published_elsewhere_redirects_there(self):
        external = "layout: redirect\nexternal:\n  url: https://x.org/post/\n  site: X\nslug: a-post\n"
        self.site.post(GOOD_POST.replace("slug: a-post\n", external))
        self.assertEqual(self.site.check_source(), [])
        for broken, message in (
            (external.replace("layout: redirect\n", ""), "external and layout: redirect go together"),
            ("layout: redirect\nslug: a-post\n", "external and layout: redirect go together"),
            (external.replace("  site: X\n", ""), "external should be a map of url and site, got {'url': 'https://x.org/post/'}"),
            (external.replace("site: X", "site: ''"), "external should be a map of url and site, got {'url': 'https://x.org/post/', 'site': ''}"),
            ("layout: redirect\nexternal: https://x.org/\nslug: a-post\n", "external should be a map of url and site, got 'https://x.org/'"),
            (external.replace("https://x.org/post/", "x.org"), "external url is not an http(s) URL: 'x.org'"),
        ):
            self.site.post(GOOD_POST.replace("slug: a-post\n", broken))
            self.assertEqual(self.site.check_source(), [message])

    def test_a_single_string_alias_counts_as_one_alias(self):
        self.site.post(GOOD_POST.replace("slug: a-post\n", "slug: a-post\naliases: /old/\n"))
        self.assertEqual(self.site.check_source(), [])

    def test_frontmatter_in_any_line_ending_or_at_end_of_file_is_read(self):
        self.site.post()
        self.site.write("content/blog/_index.md", "---\r\ntitle: Blog\r\n---\r\n")
        self.site.write("content/about/_index.md", "---\ntitle: About\n---")
        self.site.write("content/talks/_index.md", "---\n---\n")
        self.assertEqual(self.site.check_source(), [])

    def test_a_data_folder_must_hold_records(self):
        self.site.post()
        (self.site.root / "data/talks/one.json").unlink()
        self.site.write("data/publications/one.json", json.dumps(["not", "a", "record"]))
        self.assertCountEqual(
            self.site.check_source(),
            ["should hold one JSON file per record", "is not an object: ['not', 'a', 'record']"],
        )

    def test_a_year_is_a_number_not_a_flag(self):
        self.site.post()
        record = dict(GOOD_DATA["publications"], year=True)
        self.site.write("data/publications/one.json", json.dumps(record))
        self.assertEqual(self.site.check_source(), ["year should be a non-empty int, got True"])

    def test_optional_package_urls_may_be_null_but_not_junk(self):
        self.site.post()
        record = dict(GOOD_DATA["packages"], docs="ftp://x")
        self.site.write("data/packages/one.json", json.dumps(record))
        self.assertEqual(self.site.check_source(), ["docs is not an http(s) URL: 'ftp://x'"])


class BuiltChecks(unittest.TestCase):
    def page(self, body):
        return textwrap.dedent(f"<html><body><img src='logo.png' alt=''><main><div class='prose'>{body}</div></main></body></html>")

    def test_body_images_need_alt_text(self):
        problems = check_built(self.page("<p><img src='a.png'><img src='b.png' alt='  '><img src='c.png' alt='A cat'></p>"))
        self.assertEqual(len(problems), 2)
        self.assertIn("a.png", problems[0])
        self.assertIn("b.png", problems[1])

    def test_images_outside_the_post_body_are_the_themes_business(self):
        self.assertEqual(check_built(self.page("<p>No images.</p>")), [])

    def test_hidden_and_presentational_images_are_skipped(self):
        body = (
            "<span aria-hidden='true'><img src='a.png'><iframe src='w.html'></iframe></span>"
            "<img src='b.png' role='presentation'>"
        )
        self.assertEqual(check_built(self.page(body)), [])

    def test_iframes_need_a_title(self):
        problems = check_built(self.page("<iframe src='w.html'></iframe><iframe src='v.html' title='A video'></iframe>"))
        self.assertEqual(len(problems), 1)
        self.assertIn("iframe w.html has no title", problems[0])

    def test_self_closing_tags_do_not_swallow_the_rest_of_the_page(self):
        body = "<br/><img src='a.png' alt='ok'/></div><div><img src='outside.png'>"
        self.assertEqual(check_built(self.page(body)), [])


if __name__ == "__main__":
    unittest.main()
