#!/usr/bin/env bash
# Writes data/packages/ (one file per package) and data/metrics/packages.json
# (stars and downloads): every package I maintain across my r-universes, once each.
set -euo pipefail

# lcbc-uio is left out: its packages are internal to LCBC.
universes=(drmowinckels ggsegverse capro-uio)
here="$(dirname "$0")"
entries_file=$(mktemp)
trap 'rm -f "$entries_file"' EXIT
fields="Package,Title,Description,Version,URL,Maintainer,_pkglogo,_homeurl,_cranurl,_stars,_downloads,_owner"

all=$(for u in "${universes[@]}"; do
  # r-universe refuses curl's default user agent.
  curl -fsS -A "Mozilla/5.0 (drmowinckels.io package list)" \
    "https://$u.r-universe.dev/api/packages?limit=500&fields=$fields"
done | jq -s 'add')

jq '
  map(select(.Maintainer | test("Mowinckel")))
  | unique_by(.Package)
  | map({
      name: .Package,
      title: .Title,
      description: (.Description | gsub("\\s+"; " ")),
      version: .Version,
      on_cran: (._cranurl == true),
      stars: (._stars // 0),
      downloads_last_month: (._downloads.count // null),
      logo: ._pkglogo,
      source: ._homeurl,
      docs: ((.URL // "") | split(",") | map(gsub("^\\s+|\\s+$"; ""))
             | map(select(test("github\\.io"))) | first)
    })
' <<<"$all" >"$entries_file"

bash "$here/split_data.sh" "$entries_file" packages '.name' stars downloads_last_month
