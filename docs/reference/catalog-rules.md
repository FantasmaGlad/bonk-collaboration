# Catalog rules

The catalog format is defined by the reader in Bonk (crates/bonk-catalog/src/manifest) and the writer in bonk-catalog (scripts/generate.py). The systems admitted are those of bonk-catalog/sources.

## Admission

1. Any bootable system: a distribution, a modified build of another system, a rescue compilation, a paid system. A third-party build carries a non-affiliation notice shown by Bonk, the site and the application.
2. Source of the author: a file served by its author or by a mirror the author names. Published checksum, or one computed once and stated as such. No third-party relay. An image behind an account or a payment gets its official page only, never written.
3. Bootable from a key: otherwise listed, never written, unless a route is proved under QEMU (vault, hybrid).
4. Logo: always the official logo, its source recorded, a 96 px square PNG. Without a square logo, the icon of the official installer. Never invented.
5. Desktop confirmed at the source or left empty, never guessed; minimum memory only when the publisher states it.
6. A page behind an anti-robot check is not crossed: the source is read from an address the publisher gives elsewhere, or the system waits.
7. End of life included: an old, abandoned or development release enters with the channel that says so and a note. Only a technical or source block keeps a system out.

## Refused

| Reason | Examples |
| :--- | :--- |
| tools, not systems | Rufus, Ventoy, Easy2Boot, netboot.xyz, image builders |
| phone systems, not written to a key for a PC | LineageOS, GrapheneOS, postmarketOS |
| stopped, or the SD card of a single device | Android-x86, Bliss OS, RetroPie |
| virtual machine and container images | qcow2, vhd, vmdk, ova, wsl, OCI; the raw image of the same publisher is admitted |

## Waiting

| System | What is missing |
| :--- | :--- |
| Parabola | its server closes the connection |
| Rocky Linux 10 riscv64, AlmaLinux live aarch64 | no partition table; vault to prove under QEMU |
| deepin riscv64 | a correct checksum file from the publisher |
| Trisquel 11 | a published end-of-maintenance date |
