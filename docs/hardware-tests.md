# Hardware tests

The checks below run on real machines, with a dedicated test key only. CI checks each change on image files, loop devices and virtual disks, and QEMU boot tests run before each release. Each result records what is shown, the boot mode, the exit code and the log. The validation of each host is on [status.md](status.md).

## Write and verify

Write, read-back and verify of an image on a real key, from the window and from the command line, on each host. The window never offers the system disk and offers the key.

bonk format to FAT32, exFAT and NTFS; the key is readable afterwards by each host tried, and on Windows the format goes through UAC.

Cancel during a write or a format: the command stops within a second with exit code 5, and the key can be formatted again.

A key unplugged during a write: failure E4001, no crash.

## Real boot

A key written by Bonk boots in UEFI, in BIOS (CSM) and with Secure Boot on a real PC.

Secure Boot on: Debian boots through shim; an unsigned ISO is refused by the PC, as bonk info announces.

A hybrid key boots in UEFI. A Windows 11 key written in automatic mode, with its default MBR table, reaches Windows Setup in UEFI with Secure Boot and in legacy BIOS.

Vault, with a Debian live ISO among others: the GRUB menu is shown and each system boots up to its prompt, in UEFI and in BIOS.

Raspberry Pi OS written to an SD card boots on a Raspberry Pi.

## Optical disc

bonk burn burns an image to a blank disc in a real drive, on Linux, and the read-back matches the image.

Before the release that publishes them, these checks run as well: a disc is burned from the window and with bonk burn on Linux, and through a USB drive from the Android application and with bonk burn under Termux, and the read-back matches the image; bonk verify compares the burned disc with its image file and with the signed hash of its catalog image; bonk backup copies the disc to a file whose SHA-256 is that of the image; --erase burns a rewritable disc that holds data, --test leaves the disc blank, --speed and --copies burn at the speed and in the number asked, and --anyway burns a catalog image that is not a disc image.

## FreeBSD

On FreeBSD a key is written as root, read back, then booted; the window opens under X11 and under Wayland. CI runs the same write and boot in FreeBSD x86_64 and i686 virtual machines.

## Android

Write and read-back from the APK of the release; the key is then checked on a PC with bonk verify.

A vault made from the application boots on a PC.

Network routes: direct, proxy relay, and Tor through Orbot with no direct connection; Wi-Fi cut during a download ends with E3008 within a minute.

Offline mode: no system menu, bonk:// ignored, vault without GRUB update.

Every screen in light and dark themes; the notification shown during a write reopens Bonk.

## Network and installers

Catalog and image downloads through the three routes: direct, proxy, Tor.

Installers run from a public address other than the one that publishes, as a new user runs them: install.sh with signature and provenance, install.ps1, Homebrew, and the package repositories. This covers GitHub's limits on requests without an account and the counted download redirects.

## Desktop integration

--notify: one notification replaced until the end of a write, one at the end of the other long commands.

Linux from a package: Bonk's icon in the dock while the window is open, under X11 and Wayland.
