#!/usr/bin/env bash
# Writes data/talks/ (one file per deck, named after its folder) from the
# front matter of each deck in talks_repo.
# Needs gh (authenticated), yq and jq.
set -euo pipefail

owner=drmowinckels
repo=talks_repo
here="$(dirname "$0")"
entries_file=$(mktemp)
trap 'rm -f "$entries_file"' EXIT
raw="https://raw.githubusercontent.com/$owner/$repo/main/slides"

folders=$(gh api "repos/$owner/$repo/contents/slides" \
  --jq '.[] | select(.type == "dir") | .name' | sort -r)

entries=()
for folder in $folders; do
  meta=""
  for index in index.qmd index.Rmd; do
    if file=$(curl -fsSL "$raw/$folder/$index" 2>/dev/null); then
      meta=$(awk 'NR == 1 && /^---/ { inside = 1; next }
                  inside && /^---/ { exit }
                  inside' <<<"$file" | yq -o=json '.' 2>/dev/null || true)
      break
    fi
  done
  if [ -z "$meta" ] || [ "$meta" = "null" ]; then
    echo "Skipping $folder: no readable front matter" >&2
    continue
  fi

  entries+=("$(jq -c \
    --arg folder "$folder" \
    --arg raw "$raw" \
    --arg site "https://drmowinckels.io/$repo/slides" '
    def blank: . == null or . == "";
    {
      slug: $folder,
      title,
      summary: (.subtitle | if blank then null else gsub("^[-[:space:]]+|[-[:space:]]+$"; "") end),
      date: ($folder | split("-")[0] | gsub("\\."; "-")),
      image: (.image | if blank then null
                       elif startswith("http") then .
                       else "\($raw)/\($folder)/\(.)" end),
      button: (.button | if blank then "Slides" else . end),
      url: (.link | if blank then "\($site)/\($folder)/" else . end),
      tags: (.tags | if blank then null else . end)
    }' <<<"$meta")")
done

if [ ${#entries[@]} -eq 0 ]; then
  echo "No talks found; leaving data/talks untouched" >&2
  exit 1
fi

printf '%s\n' "${entries[@]}" | jq -s '.' >"$entries_file"
bash "$here/split_data.sh" "$entries_file" talks '.slug'
