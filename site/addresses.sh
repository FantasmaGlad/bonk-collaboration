#!/usr/bin/env bash
# Each listed page gets its public address in its head and in the sitemap; a
# listed page missing from the output fails the build, so no address is dead.
set -euo pipefail

out=${1:?usage: site/addresses.sh BUILT_SITE_DIR}
cd "$(git rev-parse --show-toplevel)"
base="https://$(<"$out/CNAME")/"
image=docs/icons/bonk-collaboration.png
if [[ ! -f "$out/$image" ]]; then echo "ERROR: $image was not built" >&2; exit 1; fi

{ echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
  while IFS= read -r line; do
    case $line in
      "" | "# "*) continue ;;
    esac
    html=${line##*: }; html=${html%.md}.html; html=${html/%README.html/index.html}
    if [[ ! -f "$out/$html" ]]; then echo "ERROR: ${line##*: } was not built" >&2; exit 1; fi
    url=$base${html%index.html}
    sed -i "s|</head>|<link rel=\"canonical\" href=\"$url\">\n<meta property=\"og:url\" content=\"$url\">\n<meta property=\"og:image\" content=\"$base$image\">\n<meta name=\"twitter:card\" content=\"summary\">\n</head>|" "$out/$html"
    echo "  <url><loc>$url</loc></url>"
  done < site/pages.txt
  echo '</urlset>'; } > "$out/sitemap.xml"
printf 'User-agent: *\nAllow: /\n\nSitemap: %ssitemap.xml\n' "$base" > "$out/robots.txt"
