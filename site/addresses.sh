#!/usr/bin/env bash
set -euo pipefail
shopt -s inherit_errexit

out=${1:?usage: site/addresses.sh BUILT_SITE_DIR}
cd "$(git rev-parse --show-toplevel)"
base="https://$(<"$out/CNAME")/"
name=$(sed -n 's/^title = "\(.*\)"$/\1/p' book.toml)
if [[ -z "$name" ]]; then echo "ERROR: book.toml has no title" >&2; exit 1; fi
image=docs/icons/bonk-collaboration.png
if [[ ! -f "$out/$image" ]]; then echo "ERROR: $image was not built" >&2; exit 1; fi

structured() {
  local json
  json=$(jq -cn --arg name "$name" --arg base "$base" '
    $ARGS.positional as $parts
    | [range(0; $parts | length; 2) as $i | $parts[$i:$i + 2]] as $trail
    | {"@context": "https://schema.org"} + if $trail == [] then
        {"@type": "WebSite", name: $name, url: $base, inLanguage: "en"}
      else
        {"@type": "BreadcrumbList", itemListElement: ([[$name, $base]] + $trail
          | to_entries | map({"@type": "ListItem", position: (.key + 1), name: .value[0], item: .value[1]}))}
      end' --args -- "$@")
  printf '<script type="application/ld+json">%s</script>' "${json//</\\u003c}"
}

{ echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
  section=()
  while IFS= read -r line; do
    case $line in
      "" | "# "*) continue ;;
    esac
    html=${line##*: }; html=${html%.md}.html; html=${html/%README.html/index.html}
    if [[ ! -f "$out/$html" ]]; then echo "ERROR: ${line##*: } was not built" >&2; exit 1; fi
    url=$base${html%index.html}
    title=${line%: *}
    if [[ "$url" == "$base" ]]; then
      trail=()
    elif [[ "$line" == "  "* ]]; then
      trail=("${section[@]}" "${title#  }" "$url")
    else
      section=("$title" "$url")
      trail=("${section[@]}")
    fi
    data=$(structured "${trail[@]}")
    head="<link rel=\"canonical\" href=\"$url\">
<meta property=\"og:url\" content=\"$url\">
<meta property=\"og:image\" content=\"$base$image\">
<meta name=\"twitter:card\" content=\"summary\">
$data
</head>"
    page=$(<"$out/$html")
    if [[ "$page" != *"</head>"* ]]; then echo "ERROR: $html has no head" >&2; exit 1; fi
    printf '%s\n' "${page/"</head>"/"$head"}" > "$out/$html"
    echo "  <url><loc>$url</loc></url>"
  done < site/pages.txt
  echo '</urlset>'; } > "$out/sitemap.xml"
printf 'User-agent: *\nAllow: /\n\nSitemap: %ssitemap.xml\n' "$base" > "$out/robots.txt"
