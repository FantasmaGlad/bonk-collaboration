#!/usr/bin/env bash
# A listed page missing from the output fails the build: the sitemap never names a dead address.
set -euo pipefail

out=${1:?usage: site/sitemap.sh BUILT_SITE_DIR}
cd "$(git rev-parse --show-toplevel)"
base="https://$(<"$out/CNAME")/"

{
  echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
  while IFS= read -r line; do
    case $line in "" | "# "*) continue ;; esac
    html=${line##*: }
    html=${html%.md}.html
    html=${html/%README.html/index.html}
    if [[ ! -f "$out/$html" ]]; then
      echo "ERROR: ${line##*: } was not built" >&2
      exit 1
    fi
    echo "  <url><loc>$base${html%index.html}</loc></url>"
  done < site/pages.txt
  echo '</urlset>'
} > "$out/sitemap.xml"

printf 'User-agent: *\nAllow: /\n\nSitemap: %ssitemap.xml\n' "$base" > "$out/robots.txt"
