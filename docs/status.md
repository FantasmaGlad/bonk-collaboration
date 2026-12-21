# Status

Last update: 2026-12-22.

Bonk 0.1.14 was released on 2026-12-11, on GitHub and on GitLab, which keeps the latest two releases. Its tag is signed by the release key. Packages, the Homebrew tap and the Gentoo overlay follow it; SHA256SUMS is signed and the build is attested. Its notes are on the [release page](https://github.com/FantasmaGlad/Bonk/releases/tag/v0.1.14). Tags are never deleted; every release from 0.1.7 stays on GitHub.

## Platforms

Every published host is verified on real hardware, FreeBSD included. The checks run on hardware are listed in [hardware-tests.md](hardware-tests.md).

| Host | Published | Validation |
| :--- | :--- | :--- |
| Linux | window and command line; x86_64, aarch64, i686, riscv64, musl; disc burning | real keys and real boots |
| Windows | window and command line, UAC helper; x86_64, ARM64, x86 | real keys; VHD writes in CI |
| macOS | window and command line, authopen; ARM64 and Intel | real Mac; RAM disk writes in CI |
| Android | application, ARM64 and x86_64; Termux | real phones |
| ChromeOS | Android application; Linux build in Crostini | Chromebook |
| FreeBSD | window and command line; x86_64, aarch64, i686, riscv64 | real machine; CI writes and boots a key in x86_64 and i686 virtual machines |

## Online

Downloads are counted each day as described in [reference/downloads.md](reference/downloads.md); the current total is at [bonk-os.app/api/downloads.json](https://bonk-os.app/api/downloads.json).

The signed catalog is at catalog.bonk-os.app/v2/catalog.json; its number of systems and images, their status and their vault families are on [catalog.bonk-os.app](https://catalog.bonk-os.app).

The package repositories, the Homebrew tap and the Gentoo overlay follow each release, see [reference/packages.md](reference/packages.md). The workflows and required checks of each repository are on [repositories.md](repositories.md).

## Known limits

Window: under Wayland, a file cannot be dropped onto the window, since winit 0.30, which Iced 0.14 uses, has no file drop there.

Android: an image written from an address must fit in the free space of the application cache; the refusal gives the size needed.

Vault: an i686 ISO of a known family is taken for x86_64.

Optical discs: Bonk 0.1.14 burns on Linux, from the command line, an image given as a file.

## On main, after 0.1.14

The pages under [reference/](reference/) describe the main branch of Bonk. It holds these changes, which 0.1.14 does not have:

| Subject | Change |
| :--- | :--- |
| Burning | from the window on Linux; from the Android application and under Termux, through a USB drive ([write.md](reference/write.md#optical-disc)) |
| bonk burn | --image, --erase, --test, --speed, --copies and --anyway |
| Discs | bonk verify and bonk backup read the disc in a drive; bonk serve offers disc.verify and disc.backup; bonk list gives its volume name |
| Sources | bzip2 streams and 7z archives ([write.md](reference/write.md#sources)) |
| Catalog | bonk catalog list --for, and the same filter in the window and the Android application; bonk write --anyway |
| Sleep | on Linux, a write to a drive and a vault add keep the system awake |
