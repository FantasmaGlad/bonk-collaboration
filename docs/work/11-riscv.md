# Work package 11: RISC-V

Status: in progress; builds, packages, website and vault code merged, release and catalog GRUB left.
Branches: one per step and repository.
Started: 2026-12-06.

## Goal

bonk, with the window in software rendering, and bonk-cli are published for Linux riscv64, installed through APT, RPM, an archive and install.sh, and offered by the website and the READMEs. The vault boots a RISC-V ISO through GRUB riscv64-efi. Adding an architecture needs only lines of data.

## Done when

Release targets come from one table. The riscv64 archives (glibc 2.27, and static musl for bonk-cli) are in a release, in the signed SHA256SUMS, with attestation. riscv64 is cross-linted and listed for cargo-deny. The binaries start in debian:13, ubuntu:24.04 and alpine:3 riscv64 containers under QEMU. deb and rpm packages exist, and the repositories derive their architectures from the packages. The website offers RISC-V once a release carries the files. The catalog publishes GRUB riscv64-efi, the vault recognizes a riscv64 ISO and its menu is reached under qemu-system-riscv64.

## Out of scope

Windows and BIOS on RISC-V. Android riscv64, whose Rust target is not distributed by rustup. pacman, Homebrew, Scoop and winget for riscv64.

## Steps

1. Release targets as data: one table read by the build, package and compatibility jobs (Bonk 420). Done.
2. riscv64 binaries, cross lint, cargo-deny targets, containers under QEMU (Bonk 441). Done, emulated.
3. deb and rpm packages (Bonk 444); APT and RPM repositories that read architectures from the packages, install.sh that names the target from uname and lets SHA256SUMS decide (bonk-packages 72). Done.
4. Website: RISC-V detected and offered once a release carries the file (BonkWeb 145). Done.
5. A release that carries the files, then the README columns and the pages of this documentation.
6. Vault: one table of EFI loaders and riscv64 ISOs recognized (Bonk 442), the ubuntu_vmlinux family (Bonk 447). Done on the Bonk side. Left: GRUB riscv64-efi published by the catalog (bonk-catalog 182, draft, pending decision in [status.md](../status.md)), the QEMU bench for riscv64, Ubuntu riscv64 images in the catalog.

## Progress

2026-12-07: steps 2 to 4 merged. The pinned zig builds for glibc 2.27 on riscv64; the binary is 22.3 MB with the window and 7.8 MB static. Three defects found while packaging: cargo generate-rpm named the architecture riscv64gc, which RPM does not know; an rpm built for another processor gets no automatic library dependency, so glibc is named; the package script looked for the archive by the Rust triple.

2026-12-07: step 6, emulated proof. Ubuntu 26.04.1 live server riscv64 booted from a vault prepared by Bonk, through GRUB 2.14 riscv64-efi built by the catalog's script, to its installer on the serial console (qemu-system-riscv64 10.2.1, -M virt -cpu rva23s64). Ubuntu riscv64 names its kernel casper/vmlinux, hence its own family. QEMU 8.2 is not enough: Ubuntu 26.04 needs the RVA23 profile.

No runner and no hardware: every RISC-V test is emulated and never counts as a test on a real machine. ring has no riscv64 assembly and falls back to generic C.
