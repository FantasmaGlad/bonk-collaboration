# Work package 36: archives and virtual machine disks

Status: in progress; zip, vhd, qcow2, vmdk and vhdx done, bzip2 next.
Branches: one per format.
Started: 2026-12-07.

## Goal

An image delivered inside an archive or a virtual machine disk is written without converting it first.

## Done when

Each format is read and written back identical to a reference tool's output. An archive with several candidate images is written with --entry, or refused with their names. An encrypted archive or an unknown method is refused and says so. Every reader has a fuzz target. An image taken from each format boots under QEMU.

## Out of scope

rar, differencing disks, writing to these formats.

## Design

One module per format in bonk-core codec, recognized by its signature and never by its extension. Every reader works by position on the source, without a temporary file, and gives the size of the image before the write, so a drive that is too small is refused first. Sizes are bounded before any allocation.

zip is read through its central directory at the end of the file, ZIP64 included, rather than through local headers as a stream: a local header may leave its sizes to a descriptor after the data, the central directory always carries them. The entry is the one --entry names, else the only file, else the only one with an image extension; size and CRC-32 are checked while reading.

vhd is recognized by the footer that ends the file, since a fixed disk starts with the image itself. A dynamic disk is read through its block table, absent blocks as zeros; the sector bitmap of a block is not read, as in QEMU.

qcow2 versions 2 and 3 are read through the L1 and L2 tables, with deflate and zstd clusters; snapshots are ignored, the active table is read. Refused: encrypted, backed by another disk, marked corrupt, external data file, subclusters, unknown compression.

vmdk: a sparse extent in one file, monolithicSparse or streamOptimized, read through its grain directory and tables, compressed grains included; the directory is taken from the footer when the header points there. Refused: a text descriptor alone, several extents, a parent disk.

vhdx, fixed or dynamic: the current header is the valid copy with the highest sequence number, a damaged copy of a header or of the region table is skipped (CRC-32C); the block table is read with its sector bitmap entries skipped, absent blocks as zeros. Refused: a disk that was not closed, whose log waits to be replayed; a differencing disk; a required region or metadata item that is not known.

Refusals carry E3002. --entry on an image that is not an archive is a usage error.

## Steps

1. zip (Bonk 450). Done, P2.
2. vhd, fixed and dynamic (Bonk 451). Done, P2.
3. qcow2 (Bonk 452). Done, P2.
4. vmdk (Bonk 454). Done, P2.
5. vhdx (Bonk 455). Done, P2.
6. bzip2.
7. 7z, LZMA and LZMA2 only.

## Progress

2026-12-07: steps 1 to 4 merged, each with a fuzz target (P1). Outputs compared by SHA-256: zip archives from Python zipfile (deflate, stored, forced ZIP64) and Info-ZIP (with data descriptor; encrypted, refused) against the image put in; four vhd, ten qcow2 and three vmdk files from qemu-img 11.0.3 against qemu-img convert -O raw. 1037 tests. The fuzz job shares 40 minutes between its targets instead of five minutes each.

2026-12-07: step 5 merged with its fuzz target. Six vhdx files from qemu-img (dynamic and fixed, blocks of 1, 8 and 32 MiB, 512-byte sectors) against qemu-img convert -O raw. 1043 tests. A block address that overflowed is now an error, with its test.

Not done: an archive above 4 GiB; a vhdx with 4 KiB logical sectors; files made by Windows, macOS, Hyper-V, Azure, VirtualBox or VMware; the vmdk layout was checked on qemu-img files, not against VMware's specification; a QEMU boot of an output (P3). The window and Android have no entry choice.
