# Packages

## Where each piece lives

| Repository | Content | Served at |
| :--- | :--- | :--- |
| Bonk | binaries, packages and manifests attached to each release | GitHub releases, GitLab copy |
| bonk-packages | stateless scripts, rebuilt from the two latest releases | packages.bonk-os.app |
| bonk-catalog | image sources, logos, generator, public keys | catalog.bonk-os.app |
| homebrew-bonk | formulas for bonk and bonk-cli | tap fantasmaglad/bonk |

## Published tree

| Path | For |
| :--- | :--- |
| debian/ | APT, amd64 and arm64, signed InRelease |
| rpm/ and rpm/bonk.repo | DNF and zypper, x86_64 and aarch64 |
| arch/x86_64 | pacman |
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
| package key, RSA 4096 | APT, DNF, pacman and Termux repositories | 8DE680FFBE475B663E8B019A757866E34D67014B |
| release key, ed25519 | SHA256SUMS of each release | 9F67B75803CE75260FB0D8952F20472E7865EDF1 |
| report key, ed25519 | security.txt; encrypted reports | A782AC57321A862C2ED8F0FB34F15332E2A07A30 |
| catalog keys, Ed25519 | catalog.json; listed in trusted-keys.txt in Bonk | see Bonk's source |

Private keys live only in protected CI environments or offline with the maintainer. Changing the package key forces every user to import it again: never renew it without a reason.

## Not automated yet

AUR (bonkos-bin and bonkos-cli-bin, ready, registration closed) and winget (pull request waiting for a moderator). See [maintainer.md](../maintainer.md).
