# Packages

## Where each piece lives

| Repository | Content | Served at |
| :--- | :--- | :--- |
| Bonk | binaries, packages and manifests attached to each release | GitHub releases, GitLab copy |
| bonk-packages | stateless scripts, rebuilt from the two latest releases | packages.bonk-os.app |
| bonk-catalog | image sources, logos, generator, public keys | catalog.bonk-os.app |
| homebrew-bonk | formulas for bonk and bonk-cli | tap fantasmaglad/bonk |
| bonk-overlay | ebuilds bonk-bin, bonk-cli-bin and the live bonk | Portage repository bonk |

## Channels

Each name links to its install command, on bonk-os.app for winget and on packages.bonk-os.app for the others.

| Channel | Products | Architectures |
| :--- | :--- | :--- |
| [APT](https://packages.bonk-os.app/#apt) (Debian, Ubuntu, Mint) | bonk, bonk-cli | x86, x86_64, ARM64, RISC-V |
| [DNF](https://packages.bonk-os.app/#dnf) (Fedora, RHEL, Rocky, Alma) | bonk, bonk-cli | x86_64, ARM64, RISC-V |
| [Zypper](https://packages.bonk-os.app/#zypper) (openSUSE, SLES) | bonk, bonk-cli | x86, x86_64, ARM64, RISC-V |
| [pacman](https://packages.bonk-os.app/#pacman) (Arch, Manjaro) | bonk, bonk-cli | x86 (Arch Linux 32), x86_64, ARM64, RISC-V |
| [pkg](https://packages.bonk-os.app/#freebsd) (FreeBSD 14+) | bonk, bonk-cli | x86 (FreeBSD 14), x86_64, ARM64, RISC-V |
| [Portage](https://packages.bonk-os.app/#portage) (Gentoo, overlay bonk) | bonk-bin, bonk-cli-bin, live bonk | x86 (SSE2), x86_64, ARM64, RISC-V |
| [Homebrew](https://packages.bonk-os.app/#homebrew) (macOS 12+, Linux) | bonk, bonk-cli | x86_64, ARM64 |
| [Scoop](https://packages.bonk-os.app/#scoop) (Windows 10+) | bonk, bonk-cli | x86, x86_64, ARM64 |
| [Termux](https://packages.bonk-os.app/#termux) (Android) | bonk, command line only | x86_64, ARM64 |
| [winget](https://bonk-os.app/install/#winget) (Windows 10+) | bonk | x86, x86_64, ARM64 |
| [install.sh, install.ps1](https://packages.bonk-os.app/#scripts) | bonk-cli; bonk through pkg under Termux and on FreeBSD | see [downloads.md](downloads.md) |

The winget package FantasmaGlad.Bonk is the Windows .zip archive of the release, installed as a portable program under the command bonk. winget serves a version once Microsoft has merged its manifests into [winget-pkgs](https://github.com/microsoft/winget-pkgs/tree/master/manifests/f/FantasmaGlad/Bonk).

Archives, the macOS .dmg, the Windows installer and the Android APK are attached to each release: [downloads.md](downloads.md).

## Published tree

| Path | For |
| :--- | :--- |
| debian/ | APT, amd64, arm64, i386 and riscv64, signed InRelease |
| rpm/ and rpm/bonk.repo | DNF and Zypper, x86_64, aarch64, riscv64; i386 (32-bit x86) for Zypper |
| arch/x86_64, arch/aarch64, arch/pentium4, arch/riscv64 | pacman |
| termux/ | pkg under Termux, aarch64 and x86_64 |
| freebsd/amd64, freebsd/aarch64, freebsd/i386, freebsd/riscv64 | pkg on FreeBSD |
| scoop/bonk.json, scoop/bonk-cli.json | Scoop |
| media/ | icons of the application listing |
| download/ | stable address of each file of the latest release, see [downloads.md](downloads.md#paths) |
| install.sh, install.ps1 | command line without a window, checksum and signature checked |
| bonk.gpg, bonk.asc | public package key |
| bonk-pkg.pub | public key of the FreeBSD repositories |

## Application listing

The bonk packages for deb, rpm, pacman and Gentoo carry /usr/share/metainfo/app.bonk_os.bonk.metainfo.xml: name, summary and description in English and French, screenshots, links and releases, in the AppStream format that GNOME Software, KDE Discover and Ubuntu App Center read. bonk-cli has none, since it has no window.

The APT repository serves the same data as a DEP-11 catalog listed in the signed Release file, and the RPM repositories as appstream and appdata records of the signed repomd.xml, so the listing shows before the installation. The icons named by address are under media/. pacman has no field for such a catalog.

The releases of that file give the Debian changelog and the dates of the packages. The packages workflow fails on an error or a warning of lintian or rpmlint, and on a metainfo or a desktop entry that its validator refuses.

## Two products

bonk carries the window and the command line; bonk-cli carries the command line only. Both install the same command and conflict with each other.

## Keys

| Key | Signs | Fingerprint |
| :--- | :--- | :--- |
| package, RSA 4096 | APT, DNF, pacman, Termux | 8DE680FFBE475B663E8B019A757866E34D67014B |
| release, ed25519 | SHA256SUMS and the tag of a release | 9F67B75803CE75260FB0D8952F20472E7865EDF1 |
| report, ed25519 | security.txt, reports | A782AC57321A862C2ED8F0FB34F15332E2A07A30 |
| catalog, Ed25519 | catalog.json | trusted-keys.txt in Bonk |

The FreeBSD repositories are signed by an RSA 4096 key of their own; the SHA-256 of bonk-pkg.pub is b89dbd59658bdd42cb3adb6e526527d0b32651e592966712dc12b9425582f792, and install.sh carries it.

Private keys live only in protected CI environments or offline. A new package key would make every user import it again, so the package key is extended rather than replaced.

Expiry dates: package key 2031-10-30, release key 2028-11-26, report key 2028-10-30; security.txt expires on 2027-10-31.

## Install script

install.sh checks the signature of SHA256SUMS with gpg, and the provenance of the file with gh, signed in, or with cosign and jq. When a tool is missing, it warns and names what was not checked; with none of them, it stops unless BONK_INSECURE=1 is set. Under Termux, and as root on FreeBSD, it adds Bonk's signed repository to pkg and installs from it.
