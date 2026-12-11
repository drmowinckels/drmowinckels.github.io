#!/usr/bin/env bash
# Splits a JSON array of entries into data/<name>/<key>.json, one file per
# entry, and moves the fields that change on every fetch (counts) into
# data/metrics/<name>.json keyed the same way. A new entry is then one new
# file, and a routine refresh touches only the metrics file.
#
#   split_data.sh <array.json> <name> <key jq expression> [metric field ...]
#
# Each entry is rewritten in full, so entries that have left the source are
# removed rather than left behind.
set -euo pipefail

input=$1 name=$2 key=$3
shift 3
metrics=$(jq -cn '$ARGS.positional' --args "$@")

data="$(dirname "$0")/../data"
out="$data/$name"

if [ "$(jq length "$input")" -eq 0 ]; then
  echo "No $name found; leaving $out untouched" >&2
  exit 1
fi

tmp=$(mktemp -d "$data/.$name.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

keyed=$(jq -c --argjson metrics "$metrics" "
  map({ key: ($key | ascii_downcase | gsub(\"[^a-z0-9]+\"; \"-\") | gsub(\"^-|-\$\"; \"\")),
        entry: (reduce \$metrics[] as \$m (.; del(.[\$m]))),
        metrics: with_entries(select(.key | IN(\$metrics[]))) })" "$input")

duplicates=$(jq -r 'group_by(.key) | map(select(length > 1) | .[0].key) | .[]' <<<"$keyed")
if [ -n "$duplicates" ]; then
  echo "Two $name entries share a file name: $duplicates" >&2
  exit 1
fi

while IFS=$'\t' read -r file entry; do
  jq . <<<"$entry" >"$tmp/$file.json"
done < <(jq -r '.[] | "\(.key)\t\(.entry | tojson)"' <<<"$keyed")

if [ "$#" -gt 0 ]; then
  mkdir -p "$data/metrics"
  jq -S 'map({ (.key): .metrics }) | add' <<<"$keyed" >"$data/metrics/$name.json"
fi

rm -rf "$out"
mv "$tmp" "$out"
trap - EXIT
echo "$(jq length <<<"$keyed") $name → $out"
