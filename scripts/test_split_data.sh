#!/usr/bin/env bash
# Checks split_data.sh on a scratch copy: entries become files, counts move to
# metrics, a dropped entry's file goes, and bad input leaves data untouched.
set -euo pipefail

root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
mkdir -p "$root/scripts" "$root/data"
cp "$(dirname "$0")/split_data.sh" "$root/scripts/"
split() {
  printf '%s' "$1" >"$root/in.json"
  bash "$root/scripts/split_data.sh" "$root/in.json" pk .name n >/dev/null 2>&1
}
fail() {
  echo "split_data: $1" >&2
  exit 1
}

split '[{"name":"a.B","n":1,"t":"tab\there \"q\" \\ line\nnext"},{"name":"c","n":2}]'
[ "$(ls "$root/data/pk")" = "$(printf 'a-b.json\nc.json')" ] || fail "file names not slugged from keys"
[ "$(jq -c . "$root/data/metrics/pk.json")" = '{"a-b":{"n":1},"c":{"n":2}}' ] || fail "metrics not split out"
[ "$(jq -c . "$root/data/pk/c.json")" = '{"name":"c"}' ] || fail "metric left in entry"
[ "$(jq -r .t "$root/data/pk/a-b.json")" = "$(printf 'tab\there "q" \\ line\nnext')" ] || fail "escapes mangled"

split '[{"name":"c","n":3}]'
[ "$(ls "$root/data/pk")" = "c.json" ] || fail "dropped entry kept"

for bad in '[]' '[{"name":"x.y"},{"name":"X-Y"}]'; do
  if split "$bad"; then fail "accepted $bad"; fi
  [ "$(ls "$root/data/pk")" = "c.json" ] || fail "$bad changed the data"
done

[ "$(find "$root/data" -name '.*' | wc -l)" -eq 0 ] || fail "temporary folder left behind"
echo "split_data: ok"
