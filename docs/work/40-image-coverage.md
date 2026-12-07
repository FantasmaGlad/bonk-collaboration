# Work package 40: every image covered

Status: in progress, steps 6 and 7.
Branches: one per step.
Started: 2026-11-21. Decisions: D-117 to D-120, D-122, D-124 to D-128, D-131.

## Goal

One bonk write writes any image by the route that boots it, proved and explained, or refuses it and names the alternative.

## Adding a vault family

The family goes into bonk-core vault families.json, is proved in CI with --families (QEMU, login prompt on the serial console, P3), and is served by the catalog only after the release that carries its initrd code, if any (D-128). Read the family's initramfs by range requests before coding: iso-scan, exFAT, losetup, udev. Seventeen families on Bonk main; the catalog serves the sixteen of the latest release.

## Left

Step 6, i686 ISOs of a known family: they are taken for x86_64 and offered to the 64-bit UEFI GRUB, which cannot boot a 32-bit kernel. To design before coding: read the CPU from the ISO, widen IsoArch, limit the menu entry to the firmware that boots it, refuse otherwise; one rule in the core.

Step 6, families not covered yet. In the Debian installer, Kali and Devuan, the CD initrd has neither iso-scan nor losetup, and the hd-media initrd is published outside the ISO. Alpine's initramfs has no exFAT, no udev and no ISO option, so it needs Bonk code in the initramfs. openSUSE DVD and NET (linuxrc), Mageia DVD and netinstall (drakx) and the Q4OS CD installer are not covered either. Ubuntu riscv64 has its family, ubuntu_vmlinux (Bonk 447); its images enter the catalog with package 11.

Step 7: DVD-only ISOs booted in BIOS from the vault, by family (P3), then on real hardware (P4).
