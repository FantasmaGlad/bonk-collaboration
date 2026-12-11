# Write

What Bonk reads, and what it writes to a drive. The order of the steps is on [architecture.md](architecture.md#path-of-a-write).

## Sources

Bonk detects the format of an image by its first bytes, not by its name (crates/bonk-core/src/codec): a raw image, gzip, xz, zstd, a zip archive, or a virtual machine disk in vhd, vhdx, qcow2 or vmdk. Compressed streams are read in sequence; zip archives and virtual machine disks are read by position, through their own tables. No format needs a temporary file. A zip archive that holds several images needs --entry to name one.

A bzip2 file is recognized and refused with E3002, which asks for the file to be decompressed first. An encrypted, differencing or split virtual machine disk is refused with E3002. rar archives are not read. A virtual machine disk is only a source: Bonk never writes one.

Bytes after a compressed stream that do not start another frame of it make the read fail.

## Downloads

An image given by its address needs its checksum, with --sha256 or --sha256-file. The target and the confirmation are checked before the download starts. Downloads resume, and the cache is keyed by the checksum; bonk cache lists the cached images and cleans them.

An image taken from the catalog with its signed checksum is downloaded no further than its signed size, by the command line, the window and the Android application: beyond it, the partial file is emptied and the download fails with E3008. An address given by hand has no signed size.

## Raw write

The image is written in blocks of 4 MiB, and a cancel stops between two blocks. MBR, GPT, FAT32 and exFAT are written by Bonk's own code over the BlockDevice trait, so every host writes the same bytes.

After the write, GPT repair puts the backup table at the end of the drive and rewrites a damaged or missing header, at the address the image gave its primary table. The verify that follows leaves out the ranges the repair rewrote. An ISO, hybrid or not, keeps its tables as published, since the media check of Fedora or RHEL hashes its first sectors too.

## Windows key

A Windows ISO is not copied raw: Bonk writes its own partition table and a FAT32 partition labeled BONK-WIN, copies the files of the ISO, and the key boots through the Windows loader. install.wim is split into .swm parts, each under the FAT32 limit of 4 GiB, with all its metadata in the first part; a solid resource cannot be split and is refused.

The default table is MBR, which boots in UEFI, and in BIOS with 512-byte sectors and an x86 boot manager. GPT is written on request and boots in UEFI only. An MBR table cannot address a drive beyond 2 TiB, and asking for one there is an error.

## Optical disc

bonk burn writes an image to a blank CD, DVD or BD, then reads the disc back, on Linux. bonk list gives the stable identifier of the drive. --yes confirms the burn, --dry-run describes it without writing, --sha256 checks the file first, and --no-verify leaves out the read-back. A drive without a disc, a pressed disc and a disc already written are refused with E2006. The MMC commands are sent by Bonk's own code (crates/bonk-optical) through SG_IO, with no host tool.

## Format

bonk format returns a drive to storage use. The default table is GPT; the filesystem is FAT32 up to 32 GiB and exFAT above. FAT32 and exFAT are written by Bonk, and are the only filesystems written to an image file. NTFS and ext4 go through the host's own tools; when a tool is missing, the format fails with E7002, and bonk capabilities says what the host allows.

## BIOS boot code

The BIOS boot code is written by Bonk under the MIT license, in assembly that the Rust toolchain builds: rustc, rust-lld and rust-objcopy, run by crates/bonk-core/boot/assemble.sh.
