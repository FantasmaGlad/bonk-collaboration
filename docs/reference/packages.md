# Packages

## Where each piece lives

| Repository | Content | Served at |
| :--- | :--- | :--- |
| Bonk | binaries, packages and manifests attached to each release | GitHub releases, GitLab copy |
| bonk-packages | stateless scripts, rebuilt from the two latest releases | packages.bonk-os.app |
| bonk-catalog | image sources, logos, generator, public keys | catalog.bonk-os.app |
| homebrew-bonk | formulas for bonk and bonk-cli | tap fantasmaglad/bonk |
| bonk-overlay | ebuilds bonk-bin, bonk-cli-bin and the live bonk | Portage repository bonk |

## Published tree

| Path | For |
| :--- | :--- |
| debian/ | APT, amd64, arm64, i386 and riscv64, signed InRelease |
| rpm/ and rpm/bonk.repo | DNF and zypper, x86_64, aarch64, riscv64 and i386 (32-bit x86) |
| arch/x86_64, arch/aarch64, arch/pentium4, arch/riscv64 | pacman |
| termux/ | pkg under Termux, aarch64 and x86_64 |
| scoop/bonk.json | Scoop |
| download/ | stable address of each file of the latest release |
| install.sh, install.ps1 | command line without a window, checksum and signature checked |
| bonk.gpg, bonk.asc | public package key |

## Two products

bonk carries the window and the command line; bonk-cli carries the command line only. Both install the same command and conflict with each other.

## Keys

| Key | Signs | Fingerprint |
| :--- | :--- | :--- |
| package, RSA 4096 | APT, DNF, pacman, Termux | 8DE680FFBE475B663E8B019A757866E34D67014B |
| release, ed25519 | SHA256SUMS of a release | 9F67B75803CE75260FB0D8952F20472E7865EDF1 |
| report, ed25519 | security.txt, reports | A782AC57321A862C2ED8F0FB34F15332E2A07A30 |
| catalog, Ed25519 | catalog.json | trusted-keys.txt in Bonk |

Private keys live only in protected CI environments or offline. Changing the package key forces every user to import it again: never renew it without a reason.

Renewal dates: October 2027, security.txt signed again; July 2028, the report key extended; October 2030, the package key extended.
