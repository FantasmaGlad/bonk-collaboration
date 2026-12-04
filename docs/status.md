# Status

Last update: 2026-12-04.

Bonk 0.1.7 was released on 2026-11-28. Packages, the Homebrew tap, the website and the GitLab copies follow it; SHA256SUMS is signed. The vault boots in UEFI and in BIOS. Signing keys live in protected CI environments.

## Next

1. Work package 42: images from the survey of 2026-11-27. Steps 1 and 2 done; step 4 in progress, family by family. See [work/42-survey-images.md](work/42-survey-images.md).
2. Work package 41: catalog key delegation, decided, to code. It ships with the beta channel of package 42 in the same release if both are ready. See [work/41-key-delegation.md](work/41-key-delegation.md).
3. Work package 43: network, proxy and Tor in one module, and a proxy relay in the window and the application. Decisions first. See [work/43-network-proxy.md](work/43-network-proxy.md).
4. After the next release: bonk-catalog checks its sources with the published bonk catalog check and drops its own conformance script; its QEMU bench calls the boot script of Bonk with the English option names.
5. OpenSSF Best Practices questionnaire (maintainer).
6. Work package 40, step 6: i686 ISOs of known vault families, to design; then the order of the [roadmap](roadmap.md).

## Pending decisions

Fedora 44: the catalog serves 43 as stable and 45. Add 44, or move 43 to archive.

openEuler, seven aarch64 images served as USB images: they have no partition table, so Bonk refuses them in automatic mode. Either mark them optical and unbootable from USB now, or prove a hybrid route under QEMU first.

## Hosts

| Host | Write | Proof |
| :--- | :--- | :--- |
| Linux | published | real key, QEMU, real boots |
| Windows | published, UAC helper | VHD in CI (x86_64, ARM64); real x86_64 tests |
| macOS | published, authopen | RAM disk in CI; real Mac tested on 2026-11-29 |
| Android | published, ARM64 and x86_64 | five phones; Termux tested with 0.1.7 |
| ChromeOS | command line in Crostini, application | tested; window not tried |

## Online

Releases on GitHub: v0.1.7, and v0.1.0 kept as the website's test release. GitLab: v0.1.7. Releases and tags are never deleted any more.

Catalog: 135 systems, 451 images before package 42; GRUB 2.14 for the vault.

winget: the pull request to microsoft/winget-pkgs waits for a moderator. AUR: ready, registration closed.

The Pages certificate of packages.bonk-os.app is to watch from 2026-12-29.

## CI

All workflows green on main; Dependabot in every repository.

Scheduled runs: GitHub starts only part of them (14 of about 110 between November 29 and December 3).

Four OpenSSF Scorecard alerts open, no vulnerability.

## Known defects

Window: no file drop under Wayland until Iced moves to winit 0.31.

macOS: the descriptor returned by authopen is tied to the disk by its size only. The block crate pulled by Iced triggers a future-incompatibility warning upstream.

Vault, Ubuntu: the iso-scan script injected into the initrd must be checked at each casper version.

Vault: an i686 ISO of a known family is taken for x86_64 and offered to the 64-bit UEFI GRUB, which cannot boot it.

Links under packages.bonk-os.app/download/ are HTML redirect pages; curl -L receives the page.

Some workflow, job, script and required check names are still French. They are renamed in the pull request that touches them, readers first.

Length: one file and a few functions of 52 to 73 lines are accepted exceptions.

## Not verified

Linux x86 (glibc), Windows x86 and ARM64, macOS outside CI runners; exFAT read by Windows, macOS and Android. Real boot of a hybrid key on a real PC; vault in BIOS (CSM) on real hardware. Image analysis: CA 2023 boot loader, install.esd, a PC that revoked PCA 2011. Linux write to an internal disk; format above 32 GiB and with 4 KiB sectors. bonk:// links outside Xvfb; Homebrew, Scoop and install.ps1 outside CI; Gpg4win; Tor with a whole image.
