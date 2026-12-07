# Hardware tests

Checks that need real hardware and have not been run yet. A passed check leaves this page and its result goes to the log. Each result records what is shown, the boot mode, the exit code and the log. Tests use a dedicated test key only.

## Android phone, APK of the latest release

Unplug the key during a write: clear failure, no crash.

Key written by the phone, checked on a PC with bonk verify.

Launcher icon; touching the notification during a write reopens Bonk.

Wi-Fi cut during a download: E3008 within a minute.

Tor through Orbot in incognito mode: without Orbot, Bonk waits and reads nothing; with Orbot, catalog, logos and an image downloaded, written and read back, no direct connection; Orbot stopped, Bonk says Tor does not answer.

Offline mode: no system menu, bonk:// ignored, vault without GRUB update; disabled, everything comes back.

Every screen checked in light and dark themes.

Vault made from the application, then the key booted on a PC.

## Other devices

A tablet and a device on Android 8, the announced minimum: install, write, check.

Chromebook: does the window open in Crostini (software rendering)?

Linux from a package, Wayland session: Bonk's icon in the dock while the window is open.

## Windows

Memory refusal and the helper script run by CI.

bonk format to NTFS then exFAT through UAC: key readable in Explorer.

bonk write --notify: one notification replaced until the end (done on GNOME; Windows and KDE left).

--notify on verify, backup, vault init, vault add and catalog download: one notification at the end, on Windows and on a Linux desktop.

## Real boot

Key written by Bonk: UEFI, BIOS (CSM) and Secure Boot on a real PC.

Secure Boot on: Debian 13 boots through shim; an unsigned ISO is refused by the PC, as bonk info announces.

Hybrid key booted in UEFI.

Vault in BIOS: menu shown, each system up to its prompt.

Windows 11 key in legacy BIOS: Windows Setup reached on a CSM PC and on a PC without UEFI.

## Other

Linux, bonk format to NTFS, Ctrl+C while waiting for the file system: stops within a second, exit code 5, key formattable again.

bonk --fixture with a capture: gui refused with E5005, list works.

Raspberry Pi OS written to an SD card boots on a Raspberry Pi.

bonk backup of a real key: the file equals the key, bonk write writes it back, the key boots.
