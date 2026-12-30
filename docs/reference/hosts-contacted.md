# Hosts contacted

Bonk's code names four hosts and connects to one of them. The test only_known_hosts_are_written_in_the_code, in crates/bonk/tests/architecture.rs, reads the production Rust and the Android Kotlin and refuses any http or https address whose host is not in the known list.

| Host | Use |
| :--- | :--- |
| catalog.bonk-os.app | catalog, signature, logos, vault GRUB; BONK_CATALOG_URL replaces it |
| www.torproject.org | link shown on a computer when no Tor client answers; opened by the browser, never fetched by Bonk |
| bonk-os.app | link to the site and its privacy policy; opened by the browser, never fetched by Bonk |
| orbot.app | link shown on Android when no Tor client answers; opened by the browser, never fetched by Bonk |

Bonk downloads neither Tor nor Orbot: it names where to get them and uses the client once it listens on the device.

catalog.bonk-os.app is served through Cloudflare, without cache and without challenge. Cloudflare sees the address, user agent and path of each request, as for the website. The signature that Bonk checks proves the content of the catalog, whatever the path it took.

Everything else comes from data: the image address in the signed catalog or given by the user, HTTPS required including redirects, except on the local machine and onion services; the user's proxy or a local Tor client on ports 9050, 9150 and 9051 to 9059.

Nothing else: no telemetry, no update check, no remote font or resource. The catalog generator reads publishers' sites in CI only, never on a user's machine.
