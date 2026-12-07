# Work package 17: version 1 features

Status: in progress; bonk hash and bonk backup done, bonk clone to scope.
Branches: one per feature.
Started: 2026-12-07.

## Goal

The features expected of version 1, one pull request each: bonk hash, bonk backup and bonk clone, bonk dos, a bad block and fake capacity check, several keys at once, usbfs transport tested in CI, disk eject on every host, a persistent operation log, faster writes measured against dd.

## bonk hash

SHA-256, SHA-512, SHA-1 and MD5 of a file in one read, as text or JSON (Bonk 443). MD5 and SHA-1 are written in bonk-core from RFC 1321 and RFC 3174, without a library, and are never used to verify. The file is hashed as it is: a compressed image gives the digests of the compressed file.

## bonk backup

bonk backup DISK FILE copies a whole drive to a raw image file, which bonk write writes back (Bonk 448). The drive is opened read only and never unmounted, under the same safety filter as verify. The file is never overwritten, is read back against the SHA-256 of the bytes read, and is removed after a failure or a cancel. A destination on a mounted volume of the saved drive is refused. A failed read of the drive has its own code, E4006. A drive that is mounted and being written gives an inconsistent image; the result warns about it.

Out of scope: compressed or sparse output, saving one partition, the window and Android.

## bonk clone

To scope before coding: two drives open at once against the rule of one disk process at a time, two system authorization requests, a target larger than the source (GPT repair as in write, or refusal), a smaller target (refusal), and whether the source gets the same safety filter as the target. See [status.md](../status.md).

## Progress

2026-12-07: bonk hash merged; on a 791 MB ISO its SHA-256 equals sha256sum. Throughput of a release build not measured.

2026-12-07: bonk backup merged, green on Linux, Windows and macOS. 1002 tests; in simulation the copy is identical and its SHA-256 equals sha256sum. Not done: a real drive; the destination check under Windows.
