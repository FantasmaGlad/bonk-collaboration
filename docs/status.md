# Status

Last update: 2026-12-11.

Bonk 0.1.14 was released on 2026-12-11, on GitHub and on GitLab, which keeps the latest two releases. Its tag is signed by the release key. Packages, the Homebrew tap and the Gentoo overlay follow it; SHA256SUMS is signed and the build is attested. Its notes are on the [release page](https://github.com/FantasmaGlad/Bonk/releases/tag/v0.1.14). Tags are never deleted; every release from 0.1.7 stays on GitHub.

## Platforms

Published hosts are verified on real hardware (statement of 2026-12-07), except Linux riscv64, verified under QEMU emulation, and FreeBSD, verified in virtual machines and under emulation. The checks run on hardware are listed in [hardware-tests.md](hardware-tests.md).

| Host | Published | Validation |
| :--- | :--- | :--- |
| Linux | window and command line; x86_64, aarch64, i686, riscv64, musl; disc burning | real keys and real boots; riscv64 under QEMU emulation |
| Windows | window and command line, UAC helper; x86_64, ARM64, x86 | real keys; VHD writes in CI |
| macOS | window and command line, authopen; ARM64 and Intel | real Mac; RAM disk writes in CI |
| Android | application, ARM64 and x86_64; Termux | real phones |
| ChromeOS | Android application; command line in Crostini | Chromebook |
| FreeBSD | window and command line; x86_64, aarch64, i686, riscv64 | x86_64 and i686 in virtual machines, with a write and a boot in CI; aarch64 and riscv64 under emulation |

## Online

Downloads are counted each day as described in [reference/downloads.md](reference/downloads.md); the current total is at [bonk-os.app/api/downloads.json](https://bonk-os.app/api/downloads.json).

On 2026-12-11, the signed catalog at catalog.bonk-os.app/v2/catalog.json, sequence 1796989365, lists 135 systems and 693 images, 345 of them with a vault family, and serves 17 vault families and GRUB 2.14.

The package repositories, the Homebrew tap and the Gentoo overlay follow each release, see [reference/packages.md](reference/packages.md). The workflows and required checks of each repository are on [repositories.md](repositories.md).

## Known limits

Window: under Wayland, a file cannot be dropped onto the window, since winit 0.30, which Iced 0.14 uses, has no file drop there.

Android: an image written from an address must fit in the free space of the application cache; the refusal gives the size needed.

Vault: an i686 ISO of a known family is taken for x86_64.

Optical discs: bonk burn runs on Linux.
