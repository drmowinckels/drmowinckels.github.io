# Runs needs_doi() alone: sourcing add_doi.R would start publishing.
script <- parse(".github/scripts/add_doi.R")
is_needs_doi <- vapply(
  script,
  function(x) is.call(x) && identical(x[[2]], quote(needs_doi)),
  logical(1)
)
stopifnot(sum(is_needs_doi) == 1)
eval(script[is_needs_doi])

post <- function(...) {
  path <- tempfile(fileext = ".md")
  writeLines(c("---", "title: T", "date: '2025-01-01'", ..., "---"), path)
  path
}

stopifnot(
  "an own post gets a DOI" = needs_doi(post()),
  "a post with a DOI gets no second one" = !needs_doi(post("doi: 10.1/x")),
  "a draft gets no DOI" = !needs_doi(post("draft: true")),
  "a post published elsewhere gets no DOI" = !needs_doi(
    post("external:", "  url: https://x.org", "  site: X")
  )
)
