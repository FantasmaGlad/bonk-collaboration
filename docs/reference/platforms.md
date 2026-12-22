# Platforms

A host is the system Bonk runs on, and needs a binary. A target is the system Bonk writes to a drive, and needs a bootable image and the right write mode, not a binary.

## Build principle

One binary per architecture and libc, never per distribution. The package is only a wrapper: the same aarch64 glibc binary works in a deb, an rpm or an archive on any distribution with an equal or newer glibc.

glibc is only forward compatible: the floor is fixed at build time and checked.

A build without default features leaves out the gui feature, and with it the window: that build is the bonk-cli product. A static musl binary runs on any libc and is always built without the window.

No build uses target-cpu=native nor AVX2.

## Hosts

| Host | Builds | Floor |
| :--- | :--- | :--- |
| Linux | x86_64, aarch64, i686, riscv64 (glibc), musl | glibc 2.17; 2.27 on riscv64; SSE2 on i686 |
| Windows | x86_64, ARM64, x86 | Windows 10 |
| macOS | ARM64, Intel (x86_64), universal; one .dmg each | macOS 12; Intel Macs up to macOS 26, their last |
| Android | one APK per CPU, ARM64 and x86_64; Termux | Android 8 |
| ChromeOS | Android application; Linux build in Crostini | the Android and Linux floors above |
| FreeBSD | x86_64, aarch64, i686, riscv64 | FreeBSD 14; i686 on FreeBSD 14 only |

Linux riscv64 is published since 0.1.11, FreeBSD since 0.1.14. Burning is published since 0.1.14 on the Linux command line, since 0.1.16 in the window and on Android.

The command line is the common base on every host; the window is added where it is possible. A host counts as covered when list, write and verify work there. The validation of each host is on [status.md](../status.md).

A CD, DVD or BD is burned on Linux, from the window and the command line, and on Android, by the application and by bonk burn under Termux, through a USB drive ([write.md](write.md#optical-disc)).

--notify shows each step and the end of a long command in the system's notifications, on Linux and Windows.

## Sleep

On Linux, Bonk keeps the system awake as [write.md](write.md#sleep) describes. The Android application holds a partial wake lock while it writes, burns, changes a vault or downloads. Under Termux, Bonk holds no lock, and bonk burn advises running termux-wake-lock before the operation. On Windows, macOS and FreeBSD, Bonk does not keep the system awake.

## Targets

x86_64 drives boot in BIOS and UEFI; Secure Boot depends on the image's loader. RISC-V has no Windows and no BIOS. The vault boots in BIOS and UEFI on x86_64 and in UEFI on ARM64 and RISC-V ([vault.md](vault.md)).

An architecture is offered for a system only if its publisher ships an official image for it.
