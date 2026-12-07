# Status

Last update: 2026-12-07.

Bonk 0.1.10 was released on 2026-12-06. Packages, the Homebrew tap and the GitLab copy follow it; SHA256SUMS is signed and the build is attested. See [releases/0.1.10.md](releases/0.1.10.md).

The work ahead and its order are on [roadmap.md](roadmap.md).

## Platforms

Every published platform is tested and validated on real hardware, in addition to CI. The checklist run for a release is on [hardware-tests.md](hardware-tests.md).

| Host | Published | Validation |
| :--- | :--- | :--- |
| Linux | window and command line; x86_64, aarch64, i686, musl | real keys and real boots; QEMU boots in CI |
| Windows | window and command line, UAC helper; x86_64, ARM64, x86 | real keys; VHD writes in CI |
| macOS | window and command line, authopen; ARM64 and Intel | real Mac; RAM disk writes in CI |
| Android | application, ARM64 and x86_64; Termux | real phones |
| ChromeOS | Android application; command line in Crostini | Chromebook |

## On main, in the next release

bonk hash and bonk backup. --notify on every long command. Images read from a zip archive and from vhd, vhdx, qcow2 and vmdk disks, with --entry on write and verify. Linux riscv64 builds and packages, and riscv64 ISOs in the vault, validated under emulation. pacman packages for Arch Linux ARM. A download whose server stops sending fails after 60 seconds, and the resume takes over.

## Online

The latest release is v0.1.10, on GitHub and on GitLab, which keeps the latest two. GitHub releases and tags are never deleted.

Downloads are counted each day as described in [reference/downloads.md](reference/downloads.md); the current total is at [bonk-os.app/api/downloads.json](https://bonk-os.app/api/downloads.json).

Catalog: 135 systems, 692 images, 244 of them with a vault family; 16 vault families at the tag of the latest release; GRUB 2.14 for the vault.

Channels: the package repositories and the Homebrew tap follow each release, see [reference/packages.md](reference/packages.md). The winget package for 0.1.10 is under review at microsoft/winget-pkgs.

## CI

Dependabot runs in all seven repositories. Pull requests to Bonk need quality (Linux), CodeQL (Rust) and zizmor. QEMU boots run on 34 jobs for each release: Windows, Linux in BIOS, UEFI and Secure Boot, and the vault.

## Known limits

Window: no file drop under Wayland until Iced moves to winit 0.31.

Android: an image written from an address must fit in the free space of the application cache; the refusal gives the size needed.

Vault: an i686 ISO of a known family is taken for x86_64.

Links under packages.bonk-os.app/download/ are HTML redirect pages: a browser follows them, curl -L receives the page.

winget: the installation validation of the 0.1.10 pull request reported a Windows Defender detection without naming a file. A scan of the twelve Windows files of the release on x86_64 and ARM64 runners, real-time protection on, finds nothing.
