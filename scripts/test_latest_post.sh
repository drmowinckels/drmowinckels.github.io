#!/usr/bin/env bash
# Checks latest_post.sh on a scratch copy: a newer post published elsewhere, and
# the undated drafts folder, are passed over.
set -euo pipefail

root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
mkdir -p "$root/scripts" "$root"/content/blog/{2025/12-01_old,2026/11-26_own,2026/12-01_guest,XX-XX-draft}
cp "$(dirname "$0")/latest_post.sh" "$root/scripts/"
for post in 2025/12-01_old 2026/11-26_own XX-XX-draft; do
  printf -- '---\ntitle: T\n---\n' >"$root/content/blog/$post/index.md"
done
printf -- '---\ntitle: T\nexternal:\n  url: https://x.org\n---\n' >"$root/content/blog/2026/12-01_guest/index.md"

found=$(bash "$root/scripts/latest_post.sh")
if [ "$found" != "content/blog/2026/11-26_own/index.md" ]; then
  echo "latest_post: picked $found" >&2
  exit 1
fi
