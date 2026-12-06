# Log

What was done and learned, newest first. One dated entry per working day, with the checks run. A lasting fact moves to reference/, a decision to decisions.md, the state to status.md; old entries are removed once they no longer help.

## 2026-12-06

Bonk 0.1.10 released: 42 files, SHA256SUMS and Sigstore attestation checked, QEMU boots green (34 jobs), GitLab copy signed, tap and winget pull request at 0.1.10. The package repository refused to publish: the Arch database kept 0.1.9 because packages were added in name order; fixed in bonk-packages 70. Release targets now come from one table (Bonk 420), and the i686 musl target is checked by cargo-deny (Bonk 419). See [releases/0.1.10.md](releases/0.1.10.md).

Maintenance pass over the seven repositories, merged with green CI. Fixes, each with a test that failed before: the FAT reader refused punctuation in short names, so GRUB-X.CFG written without a long name was not found (Bonk 424); a write could start while a vault action held the drive, and the Android write button stayed enabled (Bonk 425). Android now suggests Orbot instead of Tor Browser (Bonk 422). The website detected an Android tablet in desktop mode as Linux x86_64; a touch-only screen now marks it as Android (BonkWeb 141). Rules written in several places now live in one: Bonk 426 to 431 and 433 to 435, BonkWeb 143, bonk-packages 68 and 69, bonk-security 36. The Arch Linux row of the README gives glibc 2.17+ (Bonk 432). Every finding of the bulk review was checked against the code before it was applied.

Bonk 0.1.9 released: 42 files, SHA256SUMS signature and Sigstore attestation checked, QEMU boots green (34 jobs), GitLab copy signed, packages, tap and winget pull request at 0.1.9. See [releases/0.1.9.md](releases/0.1.9.md). Hardware checklist passed on real hardware.

Android slice D merged (Bonk 409): images downloaded by Rust into a descriptor opened by the application, checked against the signed hash; tested on an emulator directly, through a SOCKS5 relay, with the relay cut and with a cancel. Not tested on a real phone.

Maintenance pass: the download transfer loop moved to its own module (Bonk 411); gitleaks over the seven histories found only public key fingerprints and a test key; lychee: 518 of 527 links answer, the one failure was the mailto link of bonk-os.app rewritten by Cloudflare email obfuscation, which needs JavaScript; the obfuscation is now off for the zone, since the address is public in security.txt and SECURITY.md.

## 2026-12-05

Hardware checklist of 0.1.8 passed on real hardware.

Maintenance pass over the seven repositories, merged with green CI: Bonk 389 to 398 (command line, Android JNI and core split by domain, English names), BonkWeb 130 (data modules and tests split by domain), bonk-security 32, bonk-packages 63 (one script per package manager, Termux index always signed), bonk-catalog 177 (pinned keys under keys/publishers, source resolvers split). Every finding of the bulk review was checked again before it was applied.

Finding: downloads have no read timeout on the body; two QEMU jobs hung for 45 minutes on a stalled mirror. Logged in [status.md](status.md) as a known defect.

## 2026-12-04

Bonk 0.1.8 released: 53 files, SHA256SUMS and Sigstore attestation checked, QEMU boots green (34 jobs), GitLab copy signed, catalog at 692 images. See [releases/0.1.8.md](releases/0.1.8.md).

Real drive tests through the three routes (direct, paid proxy, Tor Browser): write, read-back, verify and exFAT format pass. The write progress measured the system cache; fixed in 0.1.8.

Installers seen from another address through a proxy: install.sh (signature and provenance), install.ps1 in a PowerShell container, Homebrew. Not done: Scoop, the cosign path of both scripts.
