# Work package 43: network, proxy and Tor

Status: in progress, step 5 done except what waits for the next release.
Branches: one per pull request; next: at the next release, the Android guide sentence and commands.json on the site.
Started: 2026-12-04.

## Goal

Proxy and Tor live in one network crate, bonk-net, used as is by the command line, the window and Android. A user plugs in an http://, https:// or socks5h:// proxy, with credentials if needed, or Tor, by giving only its address, in the window as on the command line, and every network feature goes through that one route.

## Done when

No proxy or Tor rule lives outside bonk-net. Each network feature (catalog, logos, downloads, vault, bonk:// links) has a test proving it takes the chosen route, against a fake SOCKS server and a fake HTTP CONNECT proxy. An unreachable proxy is a clear error and never a direct connection. A proxy password never appears in logs, bonk diagnose or JSON output. The window and the application have a proxy relay setting with a connection test, next to Incognito.

## Out of scope

Installing Tor or a proxy client. Reading the system proxy silently.

## Decisions

D-146: bonk-net owns the route; http:// and socks5h:// accepted, socks5:// and socks4:// refused; Incognito comes first and excludes the proxy; HTTPS_PROXY and ALL_PROXY ignored; the address lives in the proxy setting or BONK_PROXY. D-147: the password never goes on a command line, only on standard input; three pull requests: engine and command line, window, Android.

## Steps

1. Inventory of every network feature, and the decisions above. Done.
2. Move proxy and Tor code into bonk-net without behavior change (P0, tests unchanged). Done (Bonk 371).
3. Schemes, the proxy setting and the command line, with route tests (P0, P2). Done (Bonk 372; Tor detection reworked in 373).
4. Window and Android: proxy relay setting, connection test, English and French texts (P2). Engine and command line (Bonk 374), https proxies (403, D-148), the window (404), certificates without network lookups (406, D-149), proxy pause (407), Android route chosen in Rust with the catalog and logos fetched by Rust (408), images downloaded by Rust (409), the write-from-address download and the vault GRUB fetched by Rust (412), the configuration file store shared with Android (413) and the Android proxy relay setting (414) merged. Done.
5. Documentation: user guide (BonkWeb 138), bonk explain for the network errors (Bonk 415), this repository. Done, except the Android proxy relay in the guide, which waits for the next release.

## Progress

2026-12-06: the two open end criteria are met. The command line and Android read the proxy setting through one function in bonk-ops (Bonk 416), and an architecture test fails if any code outside bonk-net opens a connection, or calls the bonk-net client without being listed with what it fetches (Bonk 417). Left for the next release: the Android sentence in the guide and the site's commands.json, then the package closes.

2026-12-06: step 5 merged. bonk explain E3008 and E3009 now name a silent proxy or Tor as a cause and point to bonk network check. The user guide has a Proxy and Tor section: schemes, the window's proxy relay, setting the proxy from standard input, --proxy and BONK_PROXY ahead of the setting, the pause, bonk network check, and Tor. The guide only quotes commands of the published release, so the Android proxy relay and the site's commands.json follow at the next release.

2026-12-06: Android slice F merged: the settings page of the app sets, tests, pauses and removes the proxy. The setting lives in a private config.json in the app storage, in the same format as on a computer, and the address being tested never leaves Rust. Step 4 is done.

2026-12-06: Android slice E merged: Kotlin no longer opens any connection, and a unit test fails if one comes back. Free space for an address download is now read from the app cache, without asking Android to clear system caches first.

2026-12-06: Android slices B to D merged and released in 0.1.9.

2026-12-04: steps 1 to 3 done; step 4, first pull request merged. Next, the window: a proxy relay section (address, user, masked password, encoded by bonk-net), the password passed to bonk config set proxy on standard input, a test through bonk network check, Incognito first, and a window started with --proxy refused. Then Android, in its own pull request.
