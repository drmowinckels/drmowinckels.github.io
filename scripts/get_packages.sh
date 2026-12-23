#!/usr/bin/env bash
# Writes data/packages.json: every package I maintain across my r-universes,
# once each, most-starred first.
set -euo pipefail

# lcbc-uio is left out: its packages are internal to LCBC.
universes=(drmowinckels ggsegverse capro-uio)
out="$(dirname "$0")/../data/packages.json"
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
  | sort_by(-.stars, .name)
' <<<"$all" >"$out.tmp"

count=$(jq length "$out.tmp")
if [ "$count" -eq 0 ]; then
  rm "$out.tmp"
  echo "No packages found; leaving $out untouched" >&2
  exit 1
fi
mv "$out.tmp" "$out"
echo "$count packages → $out"
