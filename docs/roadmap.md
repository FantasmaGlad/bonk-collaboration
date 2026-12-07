# Roadmap

The only list of work left, for every repository. Package numbers are stable. A package ships through one or more pull requests, each step reaches the proof level it names (P0 to P4, see [COLLABORATION.md](COLLABORATION.md)), and a file in [work/](work/) follows it while it runs. A finished package leaves this file; its remaining hardware tests go to [hardware-tests.md](hardware-tests.md).

Order: 42, 36, 11, 17 and 34 in progress, then 41 (key delegation), 40, 29, then 35, 38, 39, 13, 14 and 18 to 20. 37 is postponed until after 20. 6, 4 and 7 come last: they wait on hardware.

## At a glance

| Package | Subject | State |
| :--- | :--- | :--- |
| [42](#42-images-from-the-survey-of-2026-11-27) | Images from the survey of 2026-11-27 | in progress, step 4 |
| [41](#41-catalog-bench-and-counter-hardening) | Catalog, bench and counter hardening | in progress, key delegation |
| [40](#40-every-image-covered) | Every image covered | in progress, steps 6 and 7 |
| [29](#29-catalog-open-to-all) | Catalog open to all | in progress |
| [34](#34-command-line-progress-and-notifications) | Command-line progress and notifications | in progress, step 2 |
| [35](#35-optical-disc-burning) | Optical disc burning | planned, needs a burner |
| [36](#36-archives-and-virtual-machine-disks) | Archives and virtual machine disks | in progress, bzip2 next |
| [37](#37-vault-secure-boot-postponed) | Vault Secure Boot | postponed after 20 |
| [38](#38-mac) | Mac | planned, needs an Intel Mac |
| [39](#39-portable-drives) | Portable drives | planned |
| [11](#11-risc-v) | RISC-V | in progress, waits for a release |
| [13](#13-bonk-links-and-anonymity) | bonk:// links and anonymity | planned |
| [14](#14-windows-customization) | Windows customization | planned |
| [17](#17-version-1-features) | Version 1 features | in progress, bonk clone next |
| [18](#18-fewer-libraries-on-need) | Fewer libraries (on need) | on measured need |
| [19](#19-channels-and-trust) | Channels and trust | waiting on accounts |
| [20](#20-bonk-uefi-loader) | Bonk UEFI loader | planned |
| [6](#6-chromebook) | Chromebook | waiting on hardware |
| [4](#4-macos-on-a-real-machine) | macOS on a real machine | one item left |
| [7](#7-command-line-on-rooted-android) | Command line on rooted Android | blocked, no rooted device |

## 42. Images from the survey of 2026-11-27

Serve every image of the survey that Bonk can write, through catalog rules, checked and signed; no hard-coded address. Beta images go to a new v3 catalog next to v2; one source expands into variants. Plan: [work/42-survey-images.md](work/42-survey-images.md).

## 41. Catalog, bench and counter hardening

No online key exposed to outside content, no unprotected data in the signed catalog, no duplicate between repositories. Done: rulesets on proofs and counters, the separate sign job and protected environments, the freshness alarm, a bench driven by catalog identifiers, a hardened counter, sources per family, English names. The catalog is checked by bonk catalog check of the published Bonk, and conformance.py is removed (bonk-catalog 183). Left: key delegation, decided (D-141), to code ([work/41-key-delegation.md](work/41-key-delegation.md)).

## 40. Every image covered

One bonk write writes any bootable image by the route that boots it, chosen automatically, proved and explained, or refuses it and names the alternative. Left: vault families beyond the sixteen (Debian installer, Kali, Devuan, Alpine, openSUSE DVD, Mageia DVD), i686 ISOs of known families, DVD-only ISOs booted in BIOS from the vault. Plan: [work/40-image-coverage.md](work/40-image-coverage.md).

## 29. Catalog open to all

Any bootable system, modified Windows builds included, with a clear non-affiliation notice. Left: Parabola, official pages of commercial systems, site descriptions of the newer families.

## 34. Command-line progress and notifications

Done: --notify on every long command (Bonk 449). Left: the notify setting applied by default, which waits for a decision, and an activity indicator for steps without a known size. Plan: [work/34-notifications.md](work/34-notifications.md).

## 35. Optical disc burning

Burn CD and DVD for systems only a disc boots and DVD-only images: xorriso on Linux, IMAPI2 on Windows, hdiutil on macOS, behind one Burner trait. Needs a burner and discs.

## 36. Archives and virtual machine disks

Write an image delivered inside an archive or a virtual machine disk, without converting it first: zip, 7z, bzip2, vhd, vhdx, qcow2, vmdk. One module per format, recognized by its signature, each fuzzed. Done: zip, vhd, qcow2, vmdk, vhdx. Left: bzip2, 7z, and a QEMU boot of an image taken from each format. Plan: [work/36-archives.md](work/36-archives.md).

## 37. Vault Secure Boot (postponed)

Boot the vault with Secure Boot on, each ISO by its own signed chain, through the loader of package 20 signed by an offline Bonk key. Waits for package 20 and a decision on enrollment.

## 38. Mac

Windows key for Intel Macs with Boot Camp drivers; macOS installer from a Mac; then from Windows or Linux if an Intel Mac boots it.

## 39. Portable drives

Linux live with persistence and Windows To Go, one extra choice for the user: Install or Portable.

## 11. RISC-V

RISC-V 64 as a vault target and as a host. Done: bonk and bonk-cli built, tested under QEMU and packaged; riscv64 ISOs recognized by the vault, Ubuntu booted under emulation. Left: a release that carries the files, GRUB riscv64-efi published by the catalog, the QEMU bench. Plan: [work/11-riscv.md](work/11-riscv.md).

## 13. bonk:// links and anonymity

Links proved outside Xvfb on Linux, Windows and phones. Tor without the command line is done (detection, persistent proxy setting, package 43). Left: the Tor help page and a whole image downloaded through Tor.

## 14. Windows customization

bonk customize windows: autounattend.xml with a local account and requirement checks; unattended install booted in CI.

## 17. Version 1 features

One pull request each. Done: bonk hash, bonk backup. Left: usbfs transport tested in CI, disk eject on every host, persistent operation log, faster writes measured against dd, bonk dos, bonk clone, several keys at once, bad block and fake capacity check. Plan: [work/17-version-1.md](work/17-version-1.md).

## 18. Fewer libraries (on need)

Replace a library only when the gain is measured: direct unmount calls, minimal ext4 and NTFS, polkit without zbus. Fuzzing required.

## 19. Channels and trust

Winget and AUR packages updated automatically and install tested in CI; signed release tags. Google Play, Microsoft Store and Apple notarization need publisher accounts.

## 20. Bonk UEFI loader

A UEFI loader written in Rust under MIT, in place of GRUB on UEFI for x86_64 and ARM64. Shares the exFAT and ISO 9660 readers with bonk-core. Every vault family booted by it in CI, then on real hardware.

## 6. Chromebook

Left: the window inside Crostini (software rendering, shader refusal).

## 4. macOS on a real machine

Left: tie the authopen descriptor to the disk by more than its size.

## 7. Command line on rooted Android

Enumeration through /sys/block without udev, internal storage excluded. No rooted device available.

## Set aside

UEFI:NTFS and GPL drivers on the Windows key; UEFI validation at boot, covered by bonk verify; file copy mode for hybrid ISOs unless a real need appears; Linux x86 32-bit beyond the archive and the bonk-cli deb.
