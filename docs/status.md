# Status

Last update: 2026-12-07.

Bonk 0.1.10 was released on 2026-12-06: proxy relay in the Android settings, Android downloads of write sources and vault GRUB through Rust, FAT short names with punctuation, write held during a vault action, Orbot on Android. Packages, the Homebrew tap and the GitLab copy follow it; SHA256SUMS is signed. The hardware checklist for 0.1.10 is not run yet. See [releases/0.1.10.md](releases/0.1.10.md).

Merged on main since 0.1.10, not released: bonk hash and bonk backup; --notify on every long command; images read from a zip archive and from vhd, vhdx, qcow2 and vmdk disks, with --entry on write and verify; Linux riscv64 builds and packages; riscv64 ISOs recognized by the vault; pacman packages for Arch Linux ARM; a download whose server stops sending fails after 60 seconds. The website's command model does not describe the new commands and options yet, and its test requires every command of a release.

## Next

1. Work package 42: images from the survey of 2026-11-27. Steps 1 and 2 done; step 4 merged the RPM, Debian and Ubuntu families; independents, BSD, Arch, openSUSE and Windows remain, then archives and catalog v3. See [work/42-survey-images.md](work/42-survey-images.md).
2. Work package 36: archives and virtual machine disks. zip, vhd, qcow2, vmdk and vhdx merged (Bonk 450, 451, 452, 454, 455); bzip2 and 7z remain. See [work/36-archives.md](work/36-archives.md).
3. Work package 11: RISC-V. Builds, packages and the website entry merged; the vault recognizes riscv64 ISOs and booted Ubuntu 26.04.1 under emulation. Left: a release that carries the files, the README columns, GRUB riscv64-efi in the catalog. See [work/11-riscv.md](work/11-riscv.md).
4. Work package 17: version 1 features. bonk hash and bonk backup merged; bonk clone is next, to scope first. See [work/17-version-1.md](work/17-version-1.md).
5. Work package 34: command-line notifications. Step 1 merged; step 2 waits for a decision below. See [work/34-notifications.md](work/34-notifications.md).
6. Work package 41: step 5 done, bonk-catalog checks its sources with bonk catalog check of the published Bonk and dropped its own conformance script (bonk-catalog 183). Catalog key delegation is decided, to code. See [work/41-key-delegation.md](work/41-key-delegation.md).
7. Work package 40, step 6: i686 ISOs of known vault families, to design.

## Pending decisions

Fedora 44: the catalog serves 43 as stable and 45. Add 44, or move 43 to archive.

openEuler, seven aarch64 images served as USB images: they have no partition table, so Bonk refuses them in automatic mode. Either mark them optical and unbootable from USB now, or prove a hybrid route under QEMU first.

Local link speed (Wi-Fi) during a write: outside the write progress package, to decide.

GRUB riscv64-efi in catalog v2: published Bonk already write BOOTRISCV64.EFI when the catalog offers it, and adding the architecture changes the build identifier, so the x86_64, aarch64 and BIOS images are rebuilt and every vault is offered an update. Publish after the emulated proof, as was done for aarch64, or wait for a test on RISC-V hardware.

Command-line notifications by default: the notifications setting is on by default, which suits the window; applied to the command line as is, every long command started from a script would notify the desktop. Apply it with a --no-notify option, or give the command line its own setting, off by default.

bonk clone: two drives open at once, a target larger than the source, and which safety filter applies to the source.

Entry choice for archives: --entry exists on the command line only. In the window and on Android, an archive with several images is refused with their names; a choice list is to decide.

Windows Defender diagnostic workflow (Bonk 439, draft): close it, or keep it as a permanent scan of the Windows files of a release.

FreeBSD as a host: bonk-core, bonk-hal and bonk-ops compile for x86_64-unknown-freebsd; adding the host to the roadmap is to decide.

## Hosts

| Host | Write | Proof |
| :--- | :--- | :--- |
| Linux | published | real key, QEMU, real boots |
| Windows | published, UAC helper | VHD in CI (x86_64, ARM64); real x86_64 tests |
| macOS | published, authopen | RAM disk in CI; real Mac tested on 2026-11-29 |
| Android | published, ARM64 and x86_64 | five phones; Termux tested with 0.1.7 |
| ChromeOS | command line in Crostini, application | tested; window not tried |

## Online

Releases on GitHub: v0.1.10, v0.1.9, v0.1.8, v0.1.7, and v0.1.0 kept as the website's test release. GitLab: v0.1.9 and v0.1.10, the latest two. GitHub releases and all tags are never deleted.

Downloads: 3 020 net, 3 993 for every release file, counted until 2026-12-03.

Catalog: 135 systems, 692 images, 244 of them with a vault family, 16 vault families read at the tag of the latest release; GRUB 2.14 for the vault.

winget: the pull request to microsoft/winget-pkgs moved to 0.1.10; its installation validation failed, see known defects. AUR: ready, registration closed. Google Play: publishing needs targetSdk 37, which waits for an Android 17 device or emulator; 36 today.

## CI

All workflows green on main; Dependabot in all seven repositories. Pull requests to main need quality (Linux), CodeQL (Rust) and zizmor.

OpenSSF Scorecard alerts left: Best Practices, until its questionnaire is filled; Maintained, which closes by itself 90 days after creation; Code-Review, which counts approving reviews on merged pull requests; Binary-Artifacts, the Gradle wrapper, checked against Gradle's checksum in CI.

## Known defects

winget: the installation validation of the 0.1.10 pull request ended with a Windows Defender detection, with no file or detection name published. Not reproduced: a diagnostic workflow (Bonk 439, draft) scans the twelve Windows files of 0.1.10 and their extracted bonk.exe on x86_64 and ARM64 runners, real-time protection on, programs started, without any detection. The binaries are unsigned, so a reputation false positive is likely (deduced, not proven). An investigation is requested on the pull request.

Android: an image written from an address is measured against the free space of the application cache, without asking Android to free system caches first; an image that would fit only after that is refused, with the size needed.

Window: no file drop under Wayland until Iced moves to winit 0.31.

macOS: the descriptor returned by authopen is tied to the disk by its size only. The block crate pulled by Iced triggers a future-incompatibility warning upstream.

Vault: the Ubuntu iso-scan script injected into the initrd must be checked at each casper version; an i686 ISO of a known family is taken for x86_64.

Links under packages.bonk-os.app/download/ are HTML redirect pages; curl -L receives the page.

Android catalog: an image meant for the vault has no Download button, while its note says to download it; the window offers one. The screen protocol has a single id that carries both write and download. Fix: a download-only field.

French names kept on purpose: oui and non accepted by bonk config set, French texts of the tests of the French interface.

Android CI has no Gradle cache; resolving the Compose Gradle plugin sometimes fails on the runner (again on 2026-12-06, cleared by a rerun). Fix: gradle/actions/setup-gradle, pinned.

## Debt: one rule, data driven

Interfaces: "image without hash" and "free space" copied in Kotlin; desktop and media labels in a table in bonk-ui instead of the catalog; fallback taxonomy copied in Bonk and in the website; the bonk list, info, write, verify and repair-gpt shortcuts repeat the help of bonk disk.

Core: the hybrid route reads the FAT boot sector more loosely than the FAT reader; sharing them changes which images the hybrid route accepts, to decide with a set of real images. EFI loader names are listed twice; they join when RISC-V boot is added.

Website: catalog vocabularies, local logos, the command model, release artifacts and the Tails storage requirement are hard-coded; to serve from the catalog and the release.

Other repositories: style sheet, static site template and the mirror, workflow-security and prune workflows identical in four to six repositories; the SHA256SUMS reader written six times; install commands and the package key fingerprint written in the website and in bonk-packages, already diverging for Zypper. One source to decide: a reusable workflow, or JSON published by bonk-packages.

## Not verified

Linux x86 (glibc), Windows x86 and ARM64, macOS outside CI runners; exFAT read by Windows, macOS and Android. Real boot of a hybrid key on a real PC; vault in BIOS (CSM) on real hardware. Image analysis: CA 2023 boot loader, install.esd, a PC that revoked PCA 2011. Linux write to an internal disk; format above 32 GiB and with 4 KiB sectors. bonk:// links outside Xvfb; Homebrew, Scoop and install.ps1 outside CI; Gpg4win; Tor with a whole image.

RISC-V: every test is emulated (QEMU); nothing ran on RISC-V hardware.

bonk backup: never run on a real drive; the refusal of a destination located on the saved drive is not checked under Windows. bonk hash: throughput of a release build not measured. --notify on the new commands: not tried on a desktop.

Archives and virtual machine disks: zip archives made by Python zipfile and Info-ZIP only, none above 4 GiB, none made by Windows or macOS; vhd, vhdx, qcow2 and vmdk files made by qemu-img only, none from Hyper-V, Azure, VirtualBox or VMware; no vhdx with 4 KiB logical sectors; qcow2 subclusters are refused, not read; no QEMU boot of an image taken from any of these formats.
