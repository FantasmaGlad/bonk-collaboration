# Overview

Bonk writes bootable drives (USB keys, SD cards, external disks) from Linux, Windows, macOS, Android, ChromeOS and FreeBSD, and burns optical discs from Linux, in the window and on the command line, and from Android, in the application and under Termux. One binary holds the window and the command line; bonk-cli, command line only, serves servers and terminals; an Android application covers phones. The command line is the common base: nothing exists only in the window.

## Principles

A system disk is never offered nor written, and every write goes through a single gate that checks the target's identity again immediately before writing.

Bonk is one binary, with no runtime and no WebView, and uses as few third-party libraries as possible.

The image is checked before writing, and the drive is read back and compared after.

Bonk sends no telemetry. The network is used only for the catalog and the downloads the user asks for, and Bonk never hosts an image.

Bonk runs on every system it writes drives for, in every architecture it targets; [reference/platforms.md](reference/platforms.md) names each exception.

The interface uses text and vector icons. Its palette comes from crates/bonk/assets/design/tokens.json, shared with the Android application, and a test holds every text color at a contrast of 4.5:1 or more in the light, dark and both incognito themes.

## Stack

Rust, in a Cargo workspace, edition 2024; the compiler version is pinned in rust-toolchain.toml and raised by Dependabot. The window uses Iced, with wgpu rendering and a light or dark theme; after a wgpu panic it relaunches once with the tiny-skia software renderer. Fira Sans and Fira Mono are embedded, under the SIL Open Font License. The command line uses clap. The Android application uses Kotlin and Compose over the Rust core.

## Workspace

| Crate | Role |
| :--- | :--- |
| bonk | the only binary: window without a command, command line otherwise |
| bonk-core | pure code over a BlockDevice trait: partition tables, FAT32, exFAT, BIOS boot code, ISO 9660, UDF, WIM, write, read back, GPT repair, image analysis, route choice, vault |
| bonk-hal | safety filter and the Platform trait: enumeration, raw access, unmount, privileges; the system-specific code of disks |
| bonk-optical | optical drives: MMC commands, burn and read back; SG_IO on Linux, USB bulk-only transport on Android and Termux |
| bonk-ops | the single write gate and the stable error codes; no network |
| bonk-net | the single network route: http, https and socks5h proxies, Tor detection, HTTP client |
| bonk-catalog | resumable downloads through bonk-net, signed catalog, vault GRUB assembly |
| bonk-cli | commands, text and JSON output, the bonk serve service, the elevated helper |
| bonk-ui | screen state and rules, shared by the window and Android |
| bonk-gui | the Iced window; writes through a bonk write subprocess |
| bonk-android | native library of the Android application |

bonk-core depends on nothing in the workspace and on no system API. bonk-cli and bonk-gui do not know each other. The test crates/bonk/tests/architecture.rs enforces these rules. Details: [reference/architecture.md](reference/architecture.md).

## Invariants

These do not change without a decision in [decisions.md](decisions.md).

1. A host system disk is never listed nor writable. An internal disk is listed only on request, with --show-internal or the view.show_internal setting, and written only with --force or after a confirmation in the window. The target's identity is checked again immediately before the write. Command line: --yes is required, --dry-run exists, the target is named by a stable identifier.
2. The interface never runs as root or administrator. Only disk operations are elevated: UDisks2 and polkit, a UAC helper, authopen. FreeBSD has no such elevation: there the command line writes as root, through doas or sudo.
3. The image is checked before writing and the drive read back after.
4. No telemetry.
5. No image is ever hosted or redistributed: official addresses and checksums only.
6. Everything is available from the command line and logged locally; nothing is sent. bonk diagnose and bonk debug only read.
7. One write gate, in bonk-ops. The command line, the service and the window all go through it.
8. Stable contracts: error codes Exxxx, exit codes 0 to 6, versioned JSON schemas, service protocol version. An incompatible change needs a decision and a version bump.
9. Bonk ships for every system it writes drives for; binaries are built and attested at each tag, every week and on demand.

## Hosts

The hosts Bonk is published for, their builds and their system floors are on [reference/platforms.md](reference/platforms.md). The validation of each host is on [status.md](status.md).
