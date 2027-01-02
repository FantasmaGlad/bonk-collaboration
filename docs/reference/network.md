# Network

Every connection of Bonk goes through bonk-net, on one route for the whole process: direct, a proxy, or a local Tor client. The test every_connection_takes_the_bonk_net_route in crates/bonk/tests/architecture.rs fails when other code opens a connection. The hosts Bonk's code names are on [hosts-contacted.md](hosts-contacted.md).

## Proxy

A proxy address uses socks5h://, http:// or https://. Each sends the destination name to the proxy, so behind a proxy Bonk never resolves a name itself. socks5:// and socks:// are refused, since they resolve names on the machine; socks4:// and socks4a:// are refused, since SOCKS4 carries no password and no name.

With https://, the CONNECT request travels inside TLS: the proxy's certificate is checked like a site's, and the credentials and the destination never travel in clear. A proxy without TLS, or with an untrusted certificate, gives E3010.

The route comes from --proxy, then BONK_PROXY, then the proxy setting, then a direct connection. The variables HTTPS_PROXY, HTTP_PROXY and ALL_PROXY are ignored. The setting network.proxy_paused keeps the saved address but connects directly; --proxy and BONK_PROXY still apply. bonk network check reaches the catalog server through the route and shows it.

A proxy that does not answer is an error, never a direct connection. A configuration that cannot be read closes the network for the process.

## Credentials

A user name and a password each hold 255 bytes at most (RFC 1929). The password never goes in a process argument: bonk config set proxy, with no value, reads the address from standard input. Every output masks the password, and secrets are wiped from memory when they are dropped.

A saved proxy keeps its login apart from the settings. config.json holds the address alone; the file proxy-credentials, beside it, holds one line, the address with its user name and password. Both files are private to their user (mode 0600 on Unix) and replaced by rename under one exclusive lock; on Android they are in the application's private storage, which its backups leave out.

The login is replaced by bonk config set proxy or by editing proxy-credentials, and removed with the proxy. It is used only when its address equals the one in config.json, so it is never sent to another proxy. A config.json that still holds a login is read as before, and split at the next change of a setting.

The window refuses to start with --proxy.

## Tor

Bonk never installs Tor. Incognito uses a Tor client already listening on the device, on port 9050, 9150 or one of 9051 to 9059, and nothing reaches the network until it answers.

The relay proves that it is Tor before each connection, resumed downloads included: Bonk asks it for the RESOLVE extension on a numeric address, which Tor answers itself, without a circuit, and another SOCKS5 relay refuses.

Incognito lasts for the whole session, through offline mode, a change of language or theme that opens the window again, and an Android screen made again. Asked for while a connection is open outside Tor, it closes the network, stops that connection, waits for its end, then reads the catalog through Tor. When Tor stops, the network closes.

## Certificates

HTTPS goes through ureq with rustls and ring. Certificates are checked against the system's trusted roots, read locally; no request checks revocation.

## Offline mode

With network.offline set, the window and the Android application read neither the catalog nor any address, and write only local image files. Turning it on stops a catalog read or a proxy test under way, and a transfer already started goes to its end; the route reads as going offline until nothing leaves.

## Android

The application declares only the permissions INTERNET, FOREGROUND_SERVICE, FOREGROUND_SERVICE_CONNECTED_DEVICE, FOREGROUND_SERVICE_DATA_SYNC, POST_NOTIFICATIONS and WAKE_LOCK. It refuses clear-text traffic and is excluded from backups. On Android 10 and later, a downloaded image is saved to Downloads through MediaStore, without a storage permission.
