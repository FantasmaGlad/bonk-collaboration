# Work package 42: images from the survey of 2026-11-27

Status: in progress, step 4.
Branches: one per step and repository.
Started: 2026-12-03. Decisions: D-142 to D-144.

## Goal

Every image of the survey that Bonk can write is harvested by a rule in bonk-catalog/sources, checked, signed and served to Bonk, the application and the site. No address is written by hand, no admission rule is relaxed. Adding an image needs only data.

## Done when

Every writable line of the survey is served, or listed in the catalog rules with its reason (source not named by the publisher, no checksum nor stable address, format not read).

Catalog publishing green, duration measured; no existing image turned stale by the change.

Bonk, the application and the site show the whole catalog without a measured regression.

## Out of scope

Virtual machine and container images (D-143).

## Facts

Before the package: 135 families, 451 images (692 on 2026-12-05). Survey: 2,707 links over 108 families, all already in the catalog; no address already served; no checksum. The catalog format has no beta channel and published Bonk reads strictly: an unknown value makes it reject the whole catalog.

## Steps

1. Sort the survey: writable, not writable, already covered, older, mirror to check; group by family and file name pattern; look for a checksum file next to each image. Done.
2. Generator at scale: variants in a source, one read per list and checksum file per run, per-host concurrency limit, a budget of checksums computed by full download per run. Done; duration still to measure.
3. Beta channel and v3 catalog: Channel::Beta in Bonk, hidden by default, release; bonk-catalog publishes v3 and keeps v2 without betas; site and application read v3.
4. Add families, one pull request per family or publisher, drafts with listed checksums first, then GitHub releases, then the rest. In progress.
5. Archives: Bonk reads zip, 7z, lzma, lzip, bzip2 and tar, one module per format in bonk-core codec, release; such images served in v3 only.
6. Interfaces at scale (about 2,000 images): window list and search, Android, site pages; measured with a test catalog first.
7. Proofs: new images enter unproved; one image per family and type goes through the QEMU bench.

## Progress

Step 1: 1,251 images kept in 482 draft sources; 781 with a checksum file next to them, 259 behind a folder without a listing, 211 without a checksum found; 45 archives to read first.

Step 2: bonk-catalog 150, 151, 152.

Step 4, merged: Fedora 45 (153), Ubuntu (154), Debian (155), Rocky (156), AlmaLinux (157), CentOS (158), Ultramarine (159), OpenMandriva (160), Mageia (161), openEuler (162), Devuan (164), Kali (165), Linux Mint (166), xubuntu minimal (167), KDE neon (168), Proxmox, Clonezilla, Raspberry Pi Desktop (170), Zorin (171).

Set aside: deepin riscv64 (faulty checksum file), Trisquel 11 (maintenance not stated). Waiting for a vault proof: images without a partition table (Rocky riscv64, AlmaLinux live aarch64, openEuler aarch64).

Open questions: Fedora 44, openEuler aarch64 (see status.md).
