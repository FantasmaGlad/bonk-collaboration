# Status

Last update: 2026-12-06.

Bonk 0.1.10 was released on 2026-12-06: proxy relay in the Android settings, Android downloads of write sources and vault GRUB through Rust, FAT short names with punctuation, write held during a vault action, Orbot on Android. Packages, the Homebrew tap and the GitLab copy follow it; SHA256SUMS is signed. The hardware checklist for 0.1.10 is not run yet. See [releases/0.1.10.md](releases/0.1.10.md).

## Next

1. Work package 42: images from the survey of 2026-11-27. Steps 1 and 2 done; step 4 merged the RPM, Debian and Ubuntu families; independents, BSD, Arch, openSUSE and Windows remain, then archives and catalog v3. See [work/42-survey-images.md](work/42-survey-images.md).
2. Work package 43: network, proxy and Tor. Steps 1 to 3 done; step 4: engine and command line, https proxies, the window, certificates without network lookups, proxy pause, and all Android slices (route chosen in Rust, every download by Rust, proxy relay in the settings) merged; step 5 merged. Released in 0.1.9 and 0.1.10; the website guide follows (BonkWeb 144), then the package closes. See [work/43-network-proxy.md](work/43-network-proxy.md).
3. Work package 41, step 5: bonk-catalog checks its sources with bonk catalog check from 0.1.8, then drops its own conformance script. Catalog key delegation is decided, to code. See [work/41-key-delegation.md](work/41-key-delegation.md).
4. Work package 40, step 6: i686 ISOs of known vault families, to design.
5. Work package 11: RISC-V. Step 1 done: release targets come from one table (Bonk 420). Next, riscv64 builds.

## Pending decisions

Fedora 44: the catalog serves 43 as stable and 45. Add 44, or move 43 to archive.

openEuler, seven aarch64 images served as USB images: they have no partition table, so Bonk refuses them in automatic mode. Either mark them optical and unbootable from USB now, or prove a hybrid route under QEMU first.

Local link speed (Wi-Fi) during a write: outside the write progress package, to decide.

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

Catalog: 135 systems, 692 images, 244 of them with a vault family, 16 vault families; GRUB 2.14 for the vault.

winget: the pull request to microsoft/winget-pkgs moved to 0.1.10 and waits for a moderator. AUR: ready, registration closed. Google Play: publishing needs targetSdk 37, which waits for an Android 17 device or emulator; 36 today.

## CI

All workflows green on main; Dependabot in all seven repositories. Pull requests to main need quality (Linux), CodeQL (Rust) and zizmor.

OpenSSF Scorecard alerts left: Best Practices, until its questionnaire is filled; Maintained, which closes by itself 90 days after creation; Code-Review, which needs a second reviewer; Binary-Artifacts, the Gradle wrapper, checked against Gradle's checksum in CI.

## Known defects

Network: bonk-net bounds the connection (30 s) and the response header (60 s), not the reading of the body. A mirror that stalls mid-download leaves bonk waiting forever. Seen on 2026-12-05: two QEMU boot jobs cut at 45 minutes with a silent bonk process, against 3 minutes usually (cause inferred, not proven). Fix: a per-read timeout on the body, with resume.

Window: no file drop under Wayland until Iced moves to winit 0.31.

macOS: the descriptor returned by authopen is tied to the disk by its size only. The block crate pulled by Iced triggers a future-incompatibility warning upstream.

Vault: the Ubuntu iso-scan script injected into the initrd must be checked at each casper version; an i686 ISO of a known family is taken for x86_64.

Links under packages.bonk-os.app/download/ are HTML redirect pages; curl -L receives the page.

Android catalog: an image meant for the vault has no Download button, while its note says to download it; the window offers one. The screen protocol has a single id that carries both write and download. Fix: a download-only field.

French name left: the .validateur suffix of partial downloads, to rename while still reading the old one. Kept on purpose: oui and non accepted by bonk config set, French texts of the tests of the French interface.

Android CI has no Gradle cache; resolving the Compose Gradle plugin sometimes fails on the runner (again on 2026-12-06, cleared by a rerun). Fix: gradle/actions/setup-gradle, pinned.

Tests: the workspace suite failed twice on one test (name not captured) on 2026-12-05, then passed six times in a row; to capture at the next failure.

## Debt: one rule, data driven

Interfaces: "image without hash" and "free space" copied in Kotlin; desktop and media labels in a table in bonk-ui instead of the catalog; fallback taxonomy copied in Bonk and in the website; the bonk list, info, write, verify and repair-gpt shortcuts repeat the help of bonk disk.

Core: the hybrid route reads the FAT boot sector more loosely than the FAT reader; sharing them changes which images the hybrid route accepts, to decide with a set of real images. EFI loader names are listed twice; they join when RISC-V boot is added.

Website: catalog vocabularies, local logos, the command model, release artifacts and the Tails storage requirement are written by hand; to serve from the catalog and the release.

Other repositories: style sheet, static site template and the mirror, workflow-security and prune workflows identical in four to six repositories; the SHA256SUMS reader written six times; install commands and the package key fingerprint written in the website and in bonk-packages, already diverging for Zypper. One source to decide: a reusable workflow, or JSON published by bonk-packages.

## Not verified

Linux x86 (glibc), Windows x86 and ARM64, macOS outside CI runners; exFAT read by Windows, macOS and Android. Real boot of a hybrid key on a real PC; vault in BIOS (CSM) on real hardware. Image analysis: CA 2023 boot loader, install.esd, a PC that revoked PCA 2011. Linux write to an internal disk; format above 32 GiB and with 4 KiB sectors. bonk:// links outside Xvfb; Homebrew, Scoop and install.ps1 outside CI; Gpg4win; Tor with a whole image.
