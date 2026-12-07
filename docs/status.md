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
| Android | application, ARM64 and x86_64; Termux | five phones |
| ChromeOS | Android application; command line in Crostini | Chromebook |

## On main, in the next release

bonk hash and bonk backup. --notify on every long command. Images read from a zip archive and from vhd, vhdx, qcow2 and vmdk disks, with --entry on write and verify. Linux riscv64 builds and packages, and riscv64 ISOs in the vault, validated under emulation. pacman packages for Arch Linux ARM. A download whose server stops sending fails after 60 seconds, and the resume takes over.

## Online

Releases on GitHub: v0.1.10, v0.1.9, v0.1.8, v0.1.7, and v0.1.0 kept as the website's test release. GitLab keeps the latest two. GitHub releases and tags are never deleted.

Downloads: 3 020 net, 3 993 for every release file, counted until 2026-12-03 as described in [reference/downloads.md](reference/downloads.md).

Catalog: 135 systems, 692 images, 244 of them with a vault family; 16 vault families at the tag of the latest release; GRUB 2.14 for the vault.

Channels: the package repositories and the Homebrew tap follow each release, see [reference/packages.md](reference/packages.md). The winget pull request is at 0.1.10 and is under review at microsoft/winget-pkgs. Google Play follows targetSdk 37.

## CI

All workflows are green on main, and Dependabot runs in all seven repositories. Pull requests to Bonk need quality (Linux), CodeQL (Rust) and zizmor. QEMU boots run on 34 jobs for each release: Windows, Linux in BIOS, UEFI and Secure Boot, and the vault.

## Known limits

Window: no file drop under Wayland until Iced moves to winit 0.31.

Android: an image written from an address must fit in the free space of the application cache; the refusal gives the size needed.

Vault: an i686 ISO of a known family is taken for x86_64 (package 40).

Links under packages.bonk-os.app/download/ are HTML redirect pages: a browser follows them, curl -L receives the page.

winget: the installation validation of the 0.1.10 pull request reported a Windows Defender detection without naming a file. A scan of the twelve Windows files of the release on x86_64 and ARM64 runners, real-time protection on, finds nothing.
