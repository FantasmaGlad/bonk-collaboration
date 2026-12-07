# Hardware tests

Every published platform is tested and validated on real hardware: Linux, Windows, macOS, Android and ChromeOS. CI proves each change on image files, loop devices, virtual disks and QEMU; this checklist is then run on real machines for each release, with a dedicated test key only. Each result records what is shown, the boot mode, the exit code and the log, and the release page states the outcome.

## Write and verify

Write, read-back and verify of an image on a real key, from the window and from the command line, on each host.

bonk format to FAT32, exFAT and NTFS; on Windows through UAC, with the key readable in Explorer afterwards.

Cancel during a write or a format: the command stops within a second with exit code 5, and the key can be formatted again.

A key unplugged during a write: clear failure, no crash.

## Real boot

A key written by Bonk boots in UEFI, in BIOS (CSM) and with Secure Boot on a real PC.

Secure Boot on: Debian boots through shim; an unsigned ISO is refused by the PC, as bonk info announces.

A hybrid key boots in UEFI. A Windows 11 key reaches Windows Setup in UEFI and in legacy BIOS.

Vault: the menu is shown and each system boots up to its prompt, in UEFI and in BIOS.

Raspberry Pi OS written to an SD card boots on a Raspberry Pi.

## Android

Write and read-back from the APK of the release; the key is then checked on a PC with bonk verify.

A vault made from the application boots on a PC.

Network routes: direct, proxy relay, and Tor through Orbot with no direct connection; Wi-Fi cut during a download ends with E3008 within a minute.

Offline mode: no system menu, bonk:// ignored, vault without GRUB update.

Every screen in light and dark themes; the notification shown during a write reopens Bonk.

## Network and installers

Catalog and image downloads through the three routes: direct, proxy, Tor.

Installers seen from another address: install.sh with signature and provenance, install.ps1, Homebrew, and the package repositories.

## Desktop integration

--notify: one notification replaced until the end of a write, one at the end of the other long commands.

Linux from a package: Bonk's icon in the dock while the window is open, under X11 and Wayland.
