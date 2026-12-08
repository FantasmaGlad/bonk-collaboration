#!/usr/bin/env bash
# Only files known to git are published: nothing untracked, no .git, no workflows.
set -euo pipefail

out=${1:?usage: site/build.sh OUTPUT_DIR}
root=$(git rev-parse --show-toplevel)
cd "$root"

site/check-pages.sh

src=$(mktemp -d)
trap 'rm -rf "$src"' EXIT
git ls-files -z | tar --null -T - -cf - | tar -x -C "$src"
rm -rf "$src/.github"
site/summary.sh > "$src/SUMMARY.md"
mkdir -p "$out"
mdbook build "$src" --dest-dir "$(realpath "$out")"
rm -rf "$out/book.toml" "$out/site/build.sh" "$out/site/check-pages.sh" "$out/site/summary.sh" "$out/site/addresses.sh" "$out/site/pages.txt" "$out/site/theme" "$out/site/style.css"
site/addresses.sh "$out"
