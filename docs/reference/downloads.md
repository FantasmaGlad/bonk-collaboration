# Downloads

Downloads are counted without telemetry: nothing is sent by Bonk. One total, computed once a day by bonk-packages and read by the site, the badges and bonk-os.app/api/downloads.json.

## What is counted

| Source | Counted by | Content |
| :--- | :--- | :--- |
| GitHub releases | GitHub API | program files only, no sums, signatures, keys nor manifests |
| packages.bonk-os.app repositories | Cloudflare, by path | deb, rpm, pacman, Termux and FreeBSD packages |
| redirected channels | Cloudflare, by path | Homebrew, install scripts, Scoop, Gentoo ebuilds, site buttons |

GitHub drops the counts of a deleted release, so the highest count read for each file is kept. An update counts as a download: nothing tells it apart from a first install. CI installs from the public address count too.

## Paths

packages.bonk-os.app/dl/CHANNEL/TAG/FILE answers with a 302 redirect to the GitHub release file, and the count reads its channel: site, homebrew, script, scoop or gentoo. The AUR and winget manifests attached to each release keep the GitHub address.

packages.bonk-os.app/download/FILE/, with the version left out of the file name, is the stable address of that file in the latest release. It is an HTML page that redirects: a browser follows it, while curl -L receives the page. The count reads these pages as the readme channel.

## Daily count

A workflow of bonk-packages reads every finished day of the last 30 that has not been counted, and the GitHub releases, then writes the results to a data branch. A missed day is caught on the next run; a counted day is never counted again. The site rebuilds when the counted date changes.

## Privacy

Cloudflare sees the address, user agent and path of requests, as for the site. The count reads only the path and the status, and keeps only numbers per day and per channel. Integrity is unchanged: packages are signed, formulas and manifests carry checksums, the install scripts check signature and attestation whatever the path.
