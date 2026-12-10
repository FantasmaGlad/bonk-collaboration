# Roadmap

What Bonk intends to add during 2027, and what it does not intend to do. The table is in the order of work. No date is promised: a subject is announced in the release notes once it is proved at the level [COLLABORATION.md](COLLABORATION.md#pull-requests) asks of it. What is published today is on [status.md](status.md).

## Planned for 2027

| Subject | Intended result |
| :--- | :--- |
| Optical discs | bonk burn writes an image to a CD, DVD or BD on every host, through one MMC engine written in Rust and no host tool; the disc is read back and compared, as a key is |
| FreeBSD | FreeBSD as a host: command line, window, key writing, packages |
| Catalog coverage | every image of the catalog has a route proved by a boot under QEMU, or a refusal that names the alternative; i686 ISO files and more families boot from the vault |
| Catalog signature | an offline root key signs a short-lived signing key, so a signing key is replaced without a release of Bonk |
| Archives | bzip2 and 7z sources read in place, like gzip, xz, zstd and zip |
| Command line | one progress display and one desktop notification for every long operation |
| Commands | bonk clone copies a drive to another; bonk check finds bad blocks and false capacities; bonk dos writes a FreeDOS key |
| RISC-V | the vault booted under qemu-system-riscv64 by the boot bench, with riscv64 images in the catalog |
| Portable keys | a key that runs a system and keeps its data: Linux live with persistence, Windows To Go |
| Mac | a Windows key for Intel Macs, and a macOS installer key |
| Windows setup | bonk customize windows writes an answer file for an unattended installation |
| Channels | winget and AUR packages, built from the files of the release; signed release tags |
| UEFI loader | a loader written in Rust replaces GRUB in UEFI on x86_64 and ARM64; GRUB stays for BIOS |

## Not planned

Bonk does not host or redistribute an image: the catalog gives official addresses and checksums only.

Bonk sends no telemetry, and no option adds any.

No paid certificate is bought, neither Authenticode nor Developer ID, and no shim signed by Microsoft is requested: provenance rests on Sigstore attestations and signed checksums ([decisions.md](decisions.md#platforms-and-distribution)).

Bonk does not modify the content of an image, and does not sign the loaders of other publishers.

rar archives are not read, since their format is not free to implement. An image split over several discs is not written.

Bonk does not install Tor ([reference/network.md](reference/network.md#tor)).

Bonk does not run in a web page: WebUSB forbids the mass storage class to web pages.

Linux x86 without SSE2 is not built.

## Changes

A subject enters or leaves this page by a decision, as [governance.md](governance.md) describes. The page is revised at least once a year.
