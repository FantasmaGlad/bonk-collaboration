# Platforms

Two questions not to mix. A host is the system Bonk runs on: it needs a binary. A target is the image Bonk writes: it needs a bootable image and the right write mode, no binary.

## Build principle

One binary per architecture and libc, never per distribution. The package is only a wrapper: the same aarch64 glibc binary works in a deb, an rpm or an archive on any distribution with an equal or newer glibc.

glibc is only forward compatible: the floor is fixed at build time and checked.

A static musl binary runs on any libc but has no window: it is built without the gui feature.

No build uses target-cpu=native nor AVX2.

## Hosts

| Host | Builds | Floor |
| :--- | :--- | :--- |
| Linux | x86_64, aarch64, i686, riscv64 (glibc), musl | glibc 2.17; 2.27 on riscv64; SSE2 on i686 |
| Windows | x86_64, ARM64, x86 | Windows 10 |
| macOS | ARM64, Intel (x86_64), universal; one .dmg each | macOS 12; Intel Macs up to macOS 26, their last |
| Android | ARM64, x86_64 APK; Termux | Android 8 |
| ChromeOS | Android application; Linux build in Crostini | current ChromeOS |

The command line is the common base on every host; the window is added where it is possible. A host counts as covered when list, write and verify work there, and as published once it is validated on real hardware ([status.md](../status.md)).

## Targets

x86_64 drives boot in BIOS and UEFI; Secure Boot depends on the image's loader. The vault boots in BIOS and UEFI, ARM64 in UEFI, and RISC-V 64 in UEFI once the catalog publishes its GRUB. RISC-V has no Windows and no BIOS.

An architecture is offered for a system only if its publisher ships an official image for it.
