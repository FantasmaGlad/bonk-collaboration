# Catalog rules

The catalog format is defined by the reader in Bonk (crates/bonk-catalog/src/manifest) and the writer in bonk-catalog (scripts/generate.py). The systems admitted are those of bonk-catalog/sources.

## Admission

1. Any bootable system: a distribution, a modified build of another system, a rescue compilation, a paid system. A third-party build carries a non-affiliation notice, the not_affiliated_with field, shown by the window, the Android application and the website.
2. Source of the author: a file served by its author or by a mirror the author names. Published checksum, or one computed once and stated as such. No third-party relay. An image behind an account or a payment gets its official page only, never written.
3. Bootable from a key: otherwise listed, and written only through a route proved under QEMU (vault, hybrid), or as [routes](#routes) says. The media field of an image names what it is made for: usb, sd or optical.
4. Logo: always the official logo, its source recorded in icon_source, a 96 px square PNG. Without a square logo, the icon of the official installer. Never invented.
5. Release date read from the publisher: a system whose publisher gives none stays out.
6. Desktop confirmed at the source or left empty, never guessed; minimum memory only when the publisher states it.
7. A page behind an anti-robot check is not crossed: the source is read from an address the publisher gives elsewhere, or the system is not admitted.
8. End of life included: an old, abandoned or development release enters with the channel that says so and a note. Only a technical or source block keeps a system out.

## Routes

Where a catalog image goes is decided once, in crates/bonk-catalog/src/search, and read by bonk write, bonk vault add, the window and the Android application. An image starts from a drive when the catalog says usb_boot or hybrid; from a vault when it starts from a drive or the catalog says vault; from a disc when its media is optical or its file is an ISO image.

bonk catalog list --for TARGET, and the for parameter of catalog.list in bonk serve, keep the images a target takes. A disk keeps those that start from a drive or from a vault. An optical drive keeps the disc images that fit on its disc, counting what an erasure frees on a rewritable one; when the disc cannot be measured, the room is the largest capacity of its kind, if that kind is known and not pressed, otherwise of the largest kind the drive records; an image or a disc of unknown size is kept. A target that is neither a disk nor an optical drive is refused with E1003. The window and the Android application apply the same filter to the drive or burner chosen, and Whole list shows every image. An image outside its route is written only with --anyway ([write.md](write.md#write-anyway)).

## Refused

| Reason | Examples |
| :--- | :--- |
| tools, not systems | Rufus, Ventoy, Easy2Boot, netboot.xyz, image builders |
| phone systems, not written to a key for a PC | LineageOS, GrapheneOS, postmarketOS |
| stopped, or the SD card of a single device | Android-x86, Bliss OS, RetroPie |
| virtual machine and container images | qcow2, vhd, vmdk, ova, wsl, OCI; the raw image of the same publisher is admitted |

## Not admitted

| System | Reason |
| :--- | :--- |
| Parabola | its server closes the connection |
| Rocky Linux 10 riscv64 (ISO), AlmaLinux live aarch64 | no partition table, and no vault route proved under QEMU |
| deepin riscv64 | no correct checksum file from the publisher |
| Trisquel 11 | no published end-of-maintenance date |

## Signature

Image links reach Bonk only through the catalog manifest, signed with Ed25519, never through an API. A manifest expires 14 days after its publication, and publishing runs every six hours. Bonk refuses an expired manifest, and one it cannot date because the system clock cannot be read.

The public keys Bonk trusts are in crates/bonk-catalog/src/manifest/trusted-keys.txt, built into the binary; the website reads the same file from Bonk's main branch when it is built.

The catalog publishes its taxonomy, the uses and the bases systems are sorted by, with their labels. Bonk keeps a copy in crates/bonk-ui/src/terms.rs, used by the window and the Android application when a catalog carries no taxonomy.
