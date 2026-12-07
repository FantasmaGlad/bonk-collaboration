#!/usr/bin/env bash
# mdBook reads its chapters from a Markdown list; site/pages.txt holds them as "Title: path", indented for a sub-page.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
echo "# Summary"
while IFS= read -r line; do
  case $line in
    "") echo ;;
    "# "*) part=1; echo "$line" ;;
    "  "*) entry=${line#  }; echo "  - [${entry%: *}](${entry##*: })" ;;
    *) echo "${part:+- }[${line%: *}](${line##*: })" ;;
  esac
done < site/pages.txt
