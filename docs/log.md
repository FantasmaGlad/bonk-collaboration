# Log

What was done and learned, newest first. One dated entry per working day, with the checks run. A lasting fact moves to reference/, a decision to decisions.md, the state to status.md; old entries are removed once they no longer help.

## 2026-12-06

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
