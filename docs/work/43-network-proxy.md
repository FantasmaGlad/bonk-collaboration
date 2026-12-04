# Work package 43: network, proxy and Tor

Status: planned, decisions to take first.
Branches: one per step, starting with refactor/network-module.
Started: 2026-12-04.

## Goal

Proxy and Tor live in one network module, split by concern: proxy address, Tor detection, route choice, settings. The command line, the window and Android use it as is. A user plugs in a classic proxy (HTTP, HTTPS, SOCKS5, residential with credentials) or Tor by giving only its address, in the window as on the command line, and every network feature goes through that one route.

## Done when

No proxy or Tor rule lives outside the network module. Each network feature (catalog, logos, downloads, vault, bonk:// links) has a test proving it takes the chosen route, against a fake SOCKS server and a fake HTTP CONNECT proxy. An unreachable proxy is a clear error and never a direct connection. A proxy password never appears in logs, bonk diagnose or JSON output. The window and the application have a proxy relay setting with a connection test, next to Incognito.

## Out of scope

Installing Tor or a proxy client. Reading the system proxy silently.

## Facts

Today Bonk accepts socks5h:// only, through --proxy or BONK_PROXY, held in a global in bonk-catalog. The window and Android use a proxy only in Incognito, and only the local Tor or Orbot. ureq resolves names through the proxy for HTTP, HTTPS and SOCKS5h, and locally for SOCKS4 and SOCKS5; it supports SOCKS5 credentials. HTTPS_PROXY and ALL_PROXY are ignored because Bonk always sets its own value. The code involved spreads over about 30 files in six crates.

## Pending decisions

Accepted schemes: add http:// and https://; refuse socks5:// or rewrite it to socks5h://. Incognito and proxy: exclusive, or chained. Environment variables: ignored, or read outside Incognito and shown. Where the password is kept. A bonk-net crate, or a network folder in bonk-catalog.

## Steps

1. Inventory of every network feature, and the decisions above.
2. Move proxy and Tor code into the network module without behavior change (P0, tests unchanged).
3. Schemes, the network.proxy setting and the command line, with route tests (P0, P2).
4. Window and Android: proxy relay setting, connection test, English and French texts (P2).
5. Documentation: user guide, bonk explain for the new errors, this repository.

## Progress

2026-12-04: package opened at the maintainer's request; first audit done.
