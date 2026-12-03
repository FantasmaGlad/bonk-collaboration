#!/usr/bin/env bash
# Only files known to git are published: nothing untracked, no .git, no workflows.
set -euo pipefail

out=${1:?usage: site/build.sh OUTPUT_DIR}
root=$(git rev-parse --show-toplevel)
cd "$root"

missing=0
while read -r page; do
  if ! grep -qF "($page)" SUMMARY.md; then
    echo "ERROR: $page is not listed in SUMMARY.md" >&2
    missing=1
  fi
done < <(git ls-files '*.md' ':!:SUMMARY.md' ':!:.github/*')
[ "$missing" -eq 0 ]

src=$(mktemp -d)
trap 'rm -rf "$src"' EXIT
git ls-files -z | tar --null -T - -cf - | tar -x -C "$src"
rm -rf "$src/.github"
mkdir -p "$out"
mdbook build "$src" --dest-dir "$(realpath "$out")"
rm -rf "$out/book.toml" "$out/site/build.sh" "$out/site/theme" "$out/site/style.css"
