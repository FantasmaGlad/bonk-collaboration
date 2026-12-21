# Decisions

Decisions in force, by subject. A replaced decision leaves this page. Discussion happens in an issue labeled decision.

## Working rules

Bonk is under the MIT license, held by FantasmaGlad. The license lets any distribution, store or company package and redistribute Bonk.

The main branch of Bonk is protected, administrators included: a pull request is required, force push and deletion are blocked, and the checks ci result, CodeQL (Rust), zizmor and actionlint must pass. No change reaches the branch that releases are tagged from without these checks. The other repositories: [repositories.md](repositories.md).

A RustSec advisory that has no effect on Bonk gets an exception in .cargo/deny.toml and osv-scanner.toml, with its reason and the criterion that removes it. The exception stays visible and ends with its cause.

Commit co-authors are limited to dependabot[bot], github-actions[bot] and the FantasmaGlad account that GitHub adds when it squashes a Dependabot pull request completed by hand. A co-author line names an account that took part in the change.

Bonk uses as few libraries, host tools and third-party binaries as possible, even if it means rewriting them. Each dependency is code to audit and a supply chain to trust.

CI runs Linux and FreeBSD, in a virtual machine, on every pull request that changes the code or its build, Windows and macOS when system code changes, the full matrix every Monday and on demand, and builds the binaries at each tag and every Monday: [procedures/ci.md](procedures/ci.md#when-workflows-run). A macOS minute costs ten Linux minutes, and the Linux job already lints Windows and macOS by cross-compiling.

The Rust compiler is pinned in rust-toolchain.toml and raised by Dependabot 7 days after each stable release. A release is built with the compiler its CI used.

Each pull request states the highest proof level it reached, from P0, unit tests, to P4, real hardware, and anything that writes a boot sector, a partition table or a signature needs P3, a QEMU boot, before merge and P4 before it is announced: [COLLABORATION.md](COLLABORATION.md#pull-requests). A write that passes on a simulated disk can still fail to boot.

A release is named Bonk X.Y.Z (YYYY-MM-DD), with the UTC day of its publication, and the date never enters a version number: [procedures/release.md](procedures/release.md). Tags and package versions stay plain version numbers that package managers compare.

Project documentation is public, in this repository, under the MIT license and in English. The rules and facts the code follows can be read and checked by anyone.

Every public text is reference documentation: what the software does, guarantees and refuses, and how to check it. Each statement names the command, file, test, standard or version that proves it, so a reader can check it without trusting its author.

## Safety and writing

Every image has a proved route to a drive, or a refusal that names the alternative. An image that does not boot from a key is listed, and refused by the automatic mode (E3006), unless a route is proved under QEMU. A hybrid write happens only when the catalog says so, after a proved boot; an ISO made for DVD only reaches a key through the vault. A catalog image outside its route is copied as it is only on an explicit request (bonk write --anyway, bonk burn --anyway, Write anyway or Burn anyway in the window), after its signed hash is checked and with a warning that the target may not start ([reference/write.md](reference/write.md#write-anyway)). A drive that does not boot would have been erased for nothing.

The window never offers --no-verify for a write to a drive. The read back after a write proves that the drive holds the image; only an explicit command-line option skips it. A burn offers it in the window, with the warning that the disc is then neither read back nor compared with the image.

The catalog offers only what Bonk writes: a Windows installation whose install.esd holds solid resources over 4 GiB leaves the catalog. Bonk refuses such a file (E3002), since FAT32 caps a file at 4 GiB and a solid resource cannot be split into .swm parts; Microsoft's ISO of the same Windows is the alternative.

## Images and vault

The vault boots with Secure Boot disabled, without a third-party shim. Its GRUB is built from GNU source and is not signed by Microsoft; a shim would make the vault depend on another project's keys.

The aarch64 vault boot is checked with boot-qemu.py --arch aarch64 before each release that touches the vault, outside CI, since the hosted runners offer no arm64 machine with KVM.

The riscv64 GRUB image is published after a boot under qemu-system-riscv64 -M virt with the edk2 firmware, outside CI, since the hosted runners offer no RISC-V machine.

A vault family that needs a change to Bonk's code is served by the catalog only after the release that carries that code. A published Bonk could not boot it otherwise.

Two boot benches run without overlap. Bonk's bench tests the code before each release; the weekly bench of bonk-catalog proves the published binary on images of the signed catalog and feeds the catalog's boot fields. One answers whether the code boots, the other whether the published Bonk boots a given image.

Virtual machine and container images never enter the catalog: they are made for a hypervisor and boot badly on a real PC, while the publisher almost always serves a raw image for hardware ([reference/catalog-rules.md](reference/catalog-rules.md#refused)).

Bonk reads an image inside a compressed stream, an archive or a virtual machine disk in place, without a temporary file: [reference/write.md](reference/write.md#sources). A conversion step would need free space the size of the image and a second copy to check.

## Platforms and distribution

Bonk runs on every system it writes drives for; the hosts, their architectures and their floors are on [reference/platforms.md](reference/platforms.md#hosts). One binary is built per architecture and libc, never per distribution, and the command line is the common base of every host. A drive can be made from whatever system is at hand, and a package only wraps the same tested binary.

The Android application is built with minSdk 26, targetSdk 36 and compileSdk 37.2, and writes to USB drives without root. A phone writes a drive with the same rules as a computer, without changes to its system.

No paid certificate is used, neither Authenticode nor Developer ID. Provenance rests on Sigstore attestations, SHA-256 sums and a SHA256SUMS file signed by the release key, which anyone can check without an account.

Termux installs Bonk with pkg from the package repository. An address packages.bonk-os.app/download/ followed by a file name without version leads to the file of the latest release, and each release carries the PKGBUILD files bonkos-bin and bonkos-cli-bin. A script or a page points at Bonk without knowing its version.

On macOS, the .dmg carries only the graphical application; the bonk command comes from Homebrew or the install script, and no .pkg installer is made. A disk image installs an application by dragging it, while a command in the PATH needs an installer, which Homebrew and the script already are.

Every repository and every Bonk release is copied to gitlab.com, and each GitLab release carries SHA256SUMS signed by the release key; GitHub stays the source ([procedures/gitlab-mirror.md](procedures/gitlab-mirror.md)). A download can be checked without GitHub.

Downloads are counted without telemetry, as one total: [reference/downloads.md](reference/downloads.md). Tags are never deleted, and every GitHub release from 0.1.7 stays published, since GitHub drops the download count of a deleted release.

Signing keys are read only in environments limited to main or to release tags. The catalog key, the release key, the Android keystore and the package keys are read in jobs that run no code of their repository; the package repositories are signed by the sign job of bonk-packages, in the packages environment, without a checkout. The data branches proofs and counters are protected by a ruleset. A change proposed to a repository never reaches a private key, nor rewrites a published proof or count.

## Interfaces

The command line and its errors are in English; the window, the Android application and the website are translated. Scripts and reports read the same text on every system, while the screens follow the user's language.

A bonk://install/ID link carries an identifier of the signed catalog, never a write: the window opens with that image chosen, and nothing is written. A web page cannot start a write.

## Catalog, network and sites

Consumer Windows is listed with its official page only, never through a relay. Bonk takes an image from its publisher, or from a mirror the publisher names.

The catalog is open to any bootable system, with a non-affiliation notice for a third-party build; a system whose image is served only behind an account gets its official page only ([reference/catalog-rules.md](reference/catalog-rules.md#admission)).

A source that fails keeps its last entry for 30 days, then leaves the catalog. An outage at a publisher does not empty the catalog, and a dead link does not stay.

End-of-life and development releases are admitted, with their channel and a note saying so; only a technical or source block keeps a system out. An old or a test release stays available with its status stated.

Only the official logo is used, its source recorded in icon_source, and a system whose publisher gives no release date stays out of the catalog ([reference/catalog-rules.md](reference/catalog-rules.md#admission)). Everything the catalog shows traces back to its publisher.

Boot proofs are written by the weekly bench of bonk-catalog on its proofs data branch, and read by publishing. Publishing, every six hours, boots nothing itself.

Bonk never installs Tor. Incognito uses a Tor client already present on the device, and an unreachable Tor or proxy never leads to a direct connection ([reference/network.md](reference/network.md#tor)). A route chosen for privacy that fell back to direct would expose the user without a warning.

bonk-net alone owns the network route. socks5:// and socks:// are refused, since they resolve names on the machine, and socks4:// and socks4a://, since SOCKS4 carries no password; HTTPS_PROXY and ALL_PROXY are ignored, and only --proxy, BONK_PROXY or Bonk's proxy setting decides; the proxy password is masked in every output ([reference/network.md](reference/network.md#proxy)). One owner keeps one rule for every interface, and a test fails when code connects outside it.

Certificates are checked against the system's trusted roots without any network request, and no online revocation check is made, since those requests left outside the proxy and Tor ([reference/network.md](reference/network.md#certificates)). Integrity rests on the catalog signature and on the hash of each image.
