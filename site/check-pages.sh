#!/usr/bin/env bash
# mdBook publishes only the listed pages: an unlisted page would silently vanish.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
missing=0
while read -r page; do
  if ! grep -qF ": $page" site/pages.txt; then
    echo "ERROR: $page is not listed in site/pages.txt" >&2
    missing=1
  fi
done < <(git ls-files --cached --others --exclude-standard '*.md' ':!:.github/*')
exit "$missing"
