# Roadmap

The one plan of the work ahead, for every repository, in the order it runs. Package numbers and letters are stable. A package ships through one or more pull requests, each step reaches the proof level it names (P0 to P4, see [COLLABORATION.md](COLLABORATION.md)), and a finished package leaves this page. What is published today is on [status.md](status.md).

## Order

| Rank | Package | Next step |
| :--- | :--- | :--- |
| 1 | [R](#r-next-release), next release | command model of the website, then the release |
| 2 | [42](#42-images-from-the-survey-of-2026-11-27), survey images | independents, BSD, Arch, openSUSE, Windows |
| 3 | [41](#41-catalog-key-delegation), key delegation | chain check in Bonk |
| 4 | [40](#40-every-image-covered), image coverage | i686 ISOs, then more vault families |
| 5 | [36](#36-archives-and-virtual-machine-disks), archives | bzip2, then 7z |
| 6 | [34](#34-command-line-progress-and-notifications), notifications | setting applied by default |
| 7 | [17](#17-version-1-features), version 1 features | bonk clone |
| 8 | [U](#u-one-rule-one-source), one rule, one source | vocabularies served by the catalog |
| 9 | [11](#11-risc-v), RISC-V | GRUB riscv64-efi in the catalog |
| 10 | [W](#w-user-guide), 29, 35, 38, 39, 13, 14, 18, 19, 20 | in this order |
| 11 | [37](#37-vault-secure-boot), vault Secure Boot | after package 20 |
| 12 | [F](#f-freebsd-host), FreeBSD host | entry among the hosts |
| 13 | [6](#6-chromebook-window), [4](#4-macos-descriptor), [7](#7-command-line-on-rooted-android) | on dedicated hardware |

## R. Next release

The first release built from the single table of release targets, with the Arch Linux ARM and RISC-V packages and everything merged since 0.1.10 (see [status.md](status.md)).

Before the tag: the website's command model describes bonk hash, bonk backup, --notify, --entry and the archive and disk formats, since its test requires every command of a release.

After the tag: install tests for aarch64 and riscv64 in the package repository, the Arch Linux ARM and RISC-V download entries of the website and the READMEs checked against the published files, the release page of this documentation, and the hardware checklist of [hardware-tests.md](hardware-tests.md).

## 42. Images from the survey of 2026-11-27

Every image of the survey that Bonk can write is harvested by a rule in bonk-catalog/sources, checked, signed and served to Bonk, the Android application and the website. No address is hard-coded, no admission rule is relaxed, and adding an image needs only data. Virtual machine and container images are out of scope (D-143).

The survey holds 2,707 links over 108 families; 1,251 images are kept, 781 of them with a checksum file next to the image. The generator expands one source into variants and reads each list and checksum file once per run.

Served so far: Fedora, Ubuntu, Debian, Rocky, AlmaLinux, CentOS, Ultramarine, OpenMandriva, Mageia, openEuler, Devuan, Kali, Linux Mint, xubuntu minimal, KDE neon, Proxmox, Clonezilla, Raspberry Pi Desktop and Zorin.

Steps ahead, in order:

1. The remaining families, one pull request per family or publisher: independents, BSD, Arch, openSUSE, Windows.
2. A beta channel in a v3 catalog published next to v2, hidden by default in Bonk.
3. Images delivered in archives, served in v3 once package 36 reads them.
4. Interfaces measured with a catalog of about 2,000 images: window list and search, Android, website pages.
5. One image per family and type through the QEMU bench.

Done when every writable line of the survey is served, or listed in [reference/catalog-rules.md](reference/catalog-rules.md) with its reason.

To decide: Fedora 44, served between 43 and 45 or left out; the seven openEuler aarch64 images without a partition table, marked as optical or proved through a hybrid route under QEMU.

## 41. Catalog key delegation

A key taken from CI can sign the catalog for a bounded time only, and no key trusted by Bonk is ever online (D-141).

Roots are the keys of trusted-keys.txt, all offline; they sign certificates only. A publication key, an Ed25519 pair made offline, signs the catalog in CI. Its certificate, catalog.cert, is canonical JSON with the key and its validity, signed by a root and published next to the catalog. Bonk accepts a catalog signed by a root, or signed by the publication key when the certificate is signed by a root, valid now and at most 90 days long. Publishing checks the whole chain and raises an alarm 14 days before expiry. Renewal is an offline script. A leaked publication key is replaced at once and stays valid until its certificate expires: the lifetime is the exposure window.

Steps: the chain check in Bonk, one implementation for every interface, with a release; the same check on the website with the same test vectors; publishing with two signatures for three months; then the cut, after which older Bonk must be updated to read the catalog. The release notes and the download page announce the cut.

Done when the catalog is accepted through the delegated key, refused with an expired or unsigned certificate, and the website checks the same chain.

## 40. Every image covered

One bonk write writes any bootable image by the route that boots it, chosen automatically, proved and explained, or refuses it and names the alternative.

A vault family is added in bonk-core vault families.json, proved in CI under QEMU up to the login prompt on the serial console (P3), and served by the catalog after the release that carries its code (D-128). Seventeen families are on main; the catalog serves the sixteen of the latest release.

Steps ahead:

1. i686 ISOs of a known family: read the CPU from the ISO, limit the menu entry to the firmware that boots it, refuse otherwise; one rule in the core.
2. More families: the Debian installer, Kali and Devuan, whose hd-media initrd is published outside the ISO; Alpine, which needs Bonk code in its initramfs; openSUSE DVD and NET; Mageia DVD and netinstall; the Q4OS CD installer.
3. DVD-only ISOs booted in BIOS from the vault, by family (P3), then on real hardware (P4).

## 36. Archives and virtual machine disks

An image delivered inside an archive or a virtual machine disk is written without converting it first. One module per format in bonk-core, recognized by its signature and never by its extension, read by position without a temporary file, with a fuzz target each. The size of the image is known before the write, so a drive that is too small is refused first. An encrypted archive, a differencing disk or an unknown method is refused with E3002.

Merged: zip (ZIP64 included), vhd, qcow2, vmdk and vhdx, each compared by SHA-256 with the output of qemu-img or with the image put into the archive. --entry names the image when an archive holds several.

Steps ahead: bzip2; 7z with LZMA and LZMA2; a QEMU boot of an image taken from each format (P3); an entry choice in the window and on Android. rar and writing to these formats are out of scope.

## 34. Command-line progress and notifications

Every long operation of the command line is followed the same way, in the terminal and outside it. --notify exists on write, verify, backup, vault init, vault add and catalog download, through one module that watches the progress stream of each command.

Steps ahead: the notifications setting applied to the command line by default, with --no-notify; an activity indicator for steps without a known size. --progress json does not change. macOS, which needs a signed application, and Android, where the application shows its own notifications, are out of scope.

To decide: whether the command line shares the window's setting, on by default, or gets its own, off by default, so that scripts stay silent.

## 17. Version 1 features

One pull request per feature.

Merged: bonk hash, which gives SHA-256, SHA-512, SHA-1 and MD5 of a file in one read; MD5 and SHA-1 are never used to verify. bonk backup, which copies a whole drive to a raw image file that bonk write writes back: the drive is opened read only, the file is never overwritten and is read back against the SHA-256 of the bytes read.

Ahead: bonk clone; a bad block and fake capacity check; bonk dos; several keys at once; disk eject on every host; a persistent operation log; write speed measured against dd; usbfs transport tested in CI.

To decide for bonk clone: two drives open at once, a target larger than the source, and the safety filter applied to the source.

## U. One rule, one source

Each rule, error text and vocabulary exists once, in the core or in published data. A step moves where a rule lives, never what it decides.

Done: error titles in the error catalog, one masking token, write readiness written once and read by the window and Android, and a website test that requires every command of a release.

Steps ahead:

1. Desktop, type and media vocabularies served by the catalog, with tolerant readers first.
2. Website logos, command model, release files and storage requirements read from published data.
3. Reusable mirror, workflow-security and prune workflows; one style sheet and site template; one SHA256SUMS reader per language.
4. Install commands and the package key fingerprint published as JSON by bonk-packages and read by the website.
5. One settings store on Android; command shortcuts that reuse the help of bonk disk; one FAT boot sector reader for the hybrid route, decided with a set of real images.

## 11. RISC-V

RISC-V 64 as a host and as a vault target. Windows, BIOS and Android on RISC-V are out of scope.

Merged: bonk, with the window in software rendering, and bonk-cli built for Linux riscv64 (glibc 2.27, and a static musl bonk-cli); deb and rpm packages; repositories and install.sh that derive the architecture from the packages; the website entry, shown once a release carries the files; riscv64 ISOs recognized by the vault. Ubuntu 26.04.1 riscv64 boots from the vault to its installer under QEMU 10 with the RVA23 profile.

Steps ahead: package R publishes the files; GRUB riscv64-efi published by the catalog; the QEMU bench for riscv64; Ubuntu riscv64 images in the catalog. RISC-V is validated under emulation and joins the validated platforms after a run on RISC-V hardware.

To decide: publishing GRUB riscv64-efi changes the build identifier, so every vault is offered an update; publish after the emulated proof, as was done for aarch64, or after the hardware run.

## W. User guide

The guide on bonk-os.app/docs covers the path from an empty key to a verified one, in English and French, and every command it quotes is checked against the command model. Ahead: the Android application, proxy and Tor in detail, bonk config, and bonk serve for integrators.

## 29. Catalog open to all

Any bootable system, modified Windows builds included, with a clear non-affiliation notice. Ahead: Parabola, official pages of commercial systems, site descriptions of the newer families.

## 35. Optical disc burning

Burn CD and DVD for systems only a disc boots and for DVD-only images: xorriso on Linux, IMAPI2 on Windows, hdiutil on macOS, behind one Burner trait.

## 38. Mac

A Windows key for Intel Macs with Boot Camp drivers; a macOS installer made from a Mac, then from Windows or Linux.

## 39. Portable drives

Linux live with persistence and Windows To Go, as one extra choice: Install or Portable.

## 13. bonk:// links and anonymity

Links handled by the desktop on Linux, Windows and phones; a Tor help page; a whole image downloaded through Tor in CI. Tor detection and the persistent proxy setting are published.

## 14. Windows customization

bonk customize windows: autounattend.xml with a local account and requirement checks; an unattended install booted in CI.

## 18. Fewer libraries

A library is replaced only when the gain is measured: direct unmount calls, minimal ext4 and NTFS, polkit without zbus. Each replacement is fuzzed.

## 19. Channels and trust

Winget and AUR packages updated automatically, with the install tested in CI; signed release tags; then Google Play, Microsoft Store and Apple notarization.

## 20. Bonk UEFI loader

A UEFI loader written in Rust under MIT, in place of GRUB on UEFI for x86_64 and ARM64. It shares the exFAT and ISO 9660 readers with bonk-core. Every vault family is booted by it in CI, then on real hardware.

## 37. Vault Secure Boot

Boot the vault with Secure Boot on, each ISO by its own signed chain, through the loader of package 20 signed by an offline Bonk key.

## F. FreeBSD host

bonk-core, bonk-hal and bonk-ops compile for x86_64-unknown-freebsd. A FreeBSD host is one adapter of the Platform trait and one line in the table of targets, cross-built and tested in a QEMU virtual machine. To decide: its entry among the hosts.

## 6. Chromebook window

The command line in Crostini and the Android application are published. Ahead: the window inside Crostini, in software rendering.

## 4. macOS descriptor

Tie the descriptor returned by authopen to the disk by more than its size.

## 7. Command line on rooted Android

Enumeration through /sys/block without udev, internal storage excluded.

## Set aside

UEFI:NTFS and GPL drivers on the Windows key; UEFI validation at boot, covered by bonk verify; file copy mode for hybrid ISOs; Linux x86 32-bit beyond the archive and the bonk-cli deb.
