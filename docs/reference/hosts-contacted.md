# Hosts contacted

Bonk writes only two hosts in its production code. A test reads the production Rust and the Android Kotlin and refuses any http or https address whose host is not in the known list.

| Host | Use |
| :--- | :--- |
| catalog.bonk-os.app | catalog, signature, logos, vault GRUB; BONK_CATALOG_URL replaces it |
| www.torproject.org | a link shown to the user, never downloaded |

Everything else comes from data: the image address in the signed catalog or given by the user, HTTPS required including redirects, except on the local machine and onion services; the user's proxy or a local Tor client on ports 9050 and 9150.

Nothing else: no telemetry, no update check, no remote font or resource. The catalog generator reads publishers' sites in CI only, never on a user's machine.
