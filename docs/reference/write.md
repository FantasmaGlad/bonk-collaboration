# Write

What Bonk reads, and what it writes to a drive. The order of the steps is on [architecture.md](architecture.md#path-of-a-write).

## Sources

Bonk detects the format of an image by its first bytes, not by its name (crates/bonk-core/src/codec): a raw image, gzip, xz, zstd, bzip2, a zip or 7z archive, or a virtual machine disk in vhd, vhdx, qcow2 or vmdk. Compressed streams are read in sequence; zip and 7z archives and virtual machine disks are read by position, through their own tables. No format needs a temporary file. A zip or 7z archive that holds several images needs --entry to name one.

A 7z archive is read when its image is packed by LZMA, LZMA2 or copy; an encrypted one, one packed by a chain of methods or by another method, and one whose dictionary exceeds the memory Bonk gives a decoder are refused with E3002. An encrypted, differencing or split virtual machine disk is refused with E3002. rar archives are not read. A virtual machine disk is only a source: Bonk never writes one.

Bytes after a compressed stream that do not start another frame of it make the read fail.

## Downloads

An image given by its address needs its checksum, with --sha256 or --sha256-file. The target and the confirmation are checked before the download starts. Downloads resume, and the cache is keyed by the checksum; bonk cache lists the cached images and cleans them.

An image taken from the catalog with its signed checksum is downloaded no further than its signed size, by the command line, the window and the Android application: beyond it, the partial file is emptied and the download fails with E3008. An address given by hand has no signed size.

## Raw write

The image is written in blocks of 4 MiB, and a cancel stops between two blocks. MBR, GPT, FAT32 and exFAT are written by Bonk's own code over the BlockDevice trait, so every host writes the same bytes.

After the write, GPT repair puts the backup table at the end of the drive and rewrites a damaged or missing header, at the address the image gave its primary table, and the MBR of an image written in hybrid mode replaces its first sector. The verify comes last and compares these sectors too, each with what was written there. An ISO, hybrid or not, keeps its tables as published, since the media check of Fedora or RHEL hashes its first sectors too.

The bytes written are compared with the image that was checked, by size, and by SHA-256 when one was given. For a virtual machine disk, a compressed image, a Windows ISO and a burn, the file is hashed again after the write. An image that changed in between gives E4002.

## Stop

A stop before the drive is opened leaves it unchanged. During the write it leaves the drive incomplete, to be written again in full; during the read-back, written but not checked. The result says which. A burn that has begun is not interrupted: the stop takes effect at its end, or between two discs.

Closing the window during a write, a download or a vault action asks first, then stops the work and waits for its end. After ten seconds without an answer, a second request closes the window while the stop goes on.

## Repair of a GPT

bonk repair-gpt restores a damaged table from the other copy, and writes the primary copy first, so that a power cut leaves one valid table. It refuses when a partition covers a sector it would write, when the first sectors hold anything but the remains of the table the backup describes, and when an ISO 9660 volume reaches the backup table. RAID metadata of version 1.0, at the end of the drive, is not recognized.

## Write anyway

bonk write --anyway takes a catalog image whose route does not reach a drive ([catalog-rules.md](catalog-rules.md#routes)): the image is downloaded, checked against its signed hash, then written in raw mode, and the drive may not start. The window and the Android application offer it as Write anyway, and bonk serve as the anyway parameter of disk.write. bonk burn --anyway, Burn anyway in the window, burns a catalog image that is not a disc image, as a file.

## Windows key

A Windows ISO is not copied raw: Bonk writes its own partition table and a FAT32 partition labeled BONK-WIN, copies the files of the ISO, and the key boots through the Windows loader. install.wim is split into .swm parts, each under the FAT32 limit of 4 GiB, with all its metadata in the first part; a solid resource cannot be split and is refused.

The default table is MBR, which boots in UEFI, and in BIOS with 512-byte sectors and an x86 boot manager. GPT is written on request and boots in UEFI only. An MBR table cannot address a drive beyond 2 TiB, and asking for one there is an error.

## Optical disc

bonk burn writes an image to a CD, DVD or BD, then reads the disc back. It runs on Linux, from the window and the command line, and on Android, in the application and under Termux, through a USB drive ([platforms.md](platforms.md#hosts)). The MMC commands are sent by Bonk's own code (crates/bonk-optical), through SG_IO on Linux and the USB bulk-only transport on Android, with no host tool.

bonk list gives the stable identifier of each drive and the volume name of its disc when it has one, and names the catalog image of the same size when exactly one image published as an ISO file has that size.

The image is a file, or a catalog image named by --image, downloaded into the cache once the drive and its disc are checked; --catalog-url names the catalog and --cache-dir the download directory. --yes confirms the burn, --dry-run describes it without writing, --sha256 checks the file first, and --no-verify leaves out the read-back. --erase erases a CD-RW or DVD-RW that holds data, then burns; a DVD+RW, a DVD-RAM, a BD-RE and a DVD-RW in restricted overwrite mode are written over without it. --test runs the whole burn with the laser off and writes nothing. --speed asks for a multiple of the 1x speed of the disc; by default the drive chooses. --copies N burns N discs: between two discs, once the first is burned and read back, or only burned with --no-verify, the drive ejects it and the burn waits for the next blank disc; a drive that does not eject on command leaves the disc to be swapped by hand.

The window offers the same options: erase, test, speed, copies and burning without the read-back, and shows the matching command. The Android application offers them too.

A drive without a disc, a pressed disc or a kind of disc Bonk does not burn, a disc already written, a CD-RW or sequential DVD-RW that holds data without --erase, --test on a kind of disc that takes no test burn or in a drive that drops the test bit, and a drive that fails a command while its disc is read, before any write, are refused with E2006.

bonk verify compares the disc in a drive with an image file, or with the signed size and SHA-256 of a catalog image given by --image, without downloading it; that image must be published as an ISO file. bonk backup copies the disc to a new file, then reads the file back and compares it. Neither writes to the disc, and both refuse a blank disc with E2006. bonk serve offers disc.burn, disc.verify and disc.backup, with the parameters of these commands.

## Sleep

A write to a drive, a Windows extraction, a vault add and a burn keep the system awake while they run: on Linux, Bonk takes a logind inhibitor lock that blocks sleep and idle (org.freedesktop.login1, Inhibit), and goes on with a warning in the log when logind does not answer. A write to an image file takes no lock. Hosts: [platforms.md](platforms.md#sleep).

## Format

bonk format returns a drive to storage use. The default table is GPT; the filesystem is FAT32 up to 32 GiB and exFAT above. FAT32 and exFAT are written by Bonk, and are the only filesystems written to an image file. NTFS and ext4 go through the host's own tools; when a tool is missing, the format fails with E7002, and bonk capabilities says what the host allows.

## BIOS boot code

The BIOS boot code is written by Bonk under the MIT license, in assembly that the Rust toolchain builds: rustc, rust-lld and rust-objcopy, run by crates/bonk-core/boot/assemble.sh.
