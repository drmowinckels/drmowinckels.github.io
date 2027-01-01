#!/usr/bin/env bash
# Prints the newest blog post written for this site: the one the DOI check and
# the announcement look at. A post with `external:` was published elsewhere.
set -euo pipefail

cd "$(dirname "$0")/.."
grep -L '^external:' content/blog/2*/*/index.md | sort | tail -n1
