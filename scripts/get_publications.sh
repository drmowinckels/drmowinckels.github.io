#!/usr/bin/env bash
# Writes data/publications.json from OpenAlex, keyed on ORCID.
# Keeps peer-reviewed journal work and theses; drops the Zenodo blog DOIs,
# software, datasets, errata, author responses and repository duplicates.
set -euo pipefail

orcid="0000-0002-5756-0223"
out="$(dirname "$0")/../data/publications.json"
url="https://api.openalex.org/works?filter=author.orcid:${orcid}&per_page=200&sort=publication_date:desc"

response=$(curl -fsS "$url")

total=$(jq '.meta.count' <<<"$response")
if [ "$total" -gt 200 ]; then
  echo "OpenAlex lists $total works; add cursor paging to this script." >&2
  exit 1
fi

jq --arg orcid "https://orcid.org/${orcid}" '
  [ .results[]
    | select(
        ((.type | IN("article", "review", "letter"))
          and .primary_location.source.type == "journal")
        or .type == "dissertation"
      )
    | {
        title,
        year: .publication_year,
        venue: (if .type == "dissertation" then "Thesis"
                else .primary_location.source.display_name end),
        url: (.doi // .primary_location.landing_page_url),
        cited_by: .cited_by_count,
        authors: [ .authorships[]
                   | { name: .author.display_name,
                       me: (.author.orcid == $orcid) } ]
      }
  ]' <<<"$response" >"$out"

echo "$(jq length "$out") publications → $out"
