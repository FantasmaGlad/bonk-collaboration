# Vault

A vault is a drive that carries several ISO images and boots them from a GRUB menu. bonk vault prepares it, lists, adds and removes images, and updates it.

## Layout

The data partition comes first, in exFAT written by Bonk and labeled BonkVault; the EFI partition, labeled BonkEFI, sits at the end. The default table is MBR, which boots in BIOS and in UEFI up to 2 TiB; --table gpt writes a GPT instead. bonk vault update rewrites only the EFI partition. On an internal disk, init, add, remove and update need --force.

## GRUB

The vault boots GRUB 2.14, released on 2026-01-14. bonk-catalog builds it from the GNU source archive, after checking its signature with gpgv, and serves it in the signed catalog with the source and its signature. A weekly job watches for a new GRUB release. The catalog serves GRUB for UEFI on x86_64, aarch64 and riscv64, and for BIOS.

The menu lists first the ISOs made for the architecture GRUB runs on (grub_cpu). It lists the files named `*.iso` and `*.ISO`, at the root of the vault and one folder down: bonk vault add refuses a name that does not end in .iso, in any case, with E7004, writes another case of the extension, such as .Iso, as .iso, and writes spaces as underscores.

In BIOS, Bonk writes boot.img in the MBR and core.img in the free sectors after the partition table, and links them as grub-bios-setup does. The vault partition is marked active. BIOS boot needs 512-byte sectors.

## Families

A family tells GRUB how to boot the ISOs of one system: the files that recognize it, the label prefix, the kernel, the initrd, the options and where they live. Families are data, in crates/bonk-core/src/vault/families.json; the catalog serves that file as it is at the tag of the latest Bonk release. When the served families cannot be read, Bonk uses its own copy.

A value that would escape a menu string or the kernel line is refused. A path may hold one wildcard (*) in its file name, for a kernel named by its version; it must match exactly one file. --families replaces the served families with a local file, checked by the same rules, so a family is proved before the catalog serves it.

Each catalog image carries a vault_family field when a family boots it. bonk info on an image address reads only the parts it needs, by range requests, and reports the family.

Ubuntu's casper initrd cannot read exFAT: Bonk adds to it its own iso-scan script, in place of casper's.
