# Log

What was done and learned, newest first. One dated entry per working day, with the checks run. A lasting fact moves to reference/, a decision to decisions.md, the state to status.md; old entries are removed once they no longer help.

## 2026-12-03

- The documentation is published at docs.bonk-os.app: mdBook 0.5.4 pinned by checksum, built on every pull request, deployed from main. The site build is a required check.
- No scrollbar on bonk-os.app and docs.bonk-os.app; scrolling is unchanged.
- Every README and the footer of bonk-os.app link the team documentation.
- bonk-collaboration created: public team documentation, MIT, mirrored to GitLab.
- Download counter on the site lagged behind the README badge: the daily rebuild ran only when a scheduled run fell at 05:00 UTC, and GitHub started 14 of about 110 scheduled runs since November 29. The site now rebuilds whenever the counted date changes (BonkWeb 121).
- Dependabot: cargo-deny 0.22 limits unmaintained checks to the workspace by default, which left two Iced exceptions unused and failed CI; fixed by unmaintained = "all" (Bonk 353). Compose BOM 2026.11.01 needs compileSdk 37.1; moved to 37.2 (Bonk 354).
- Repository descriptions cut to one sentence, on GitHub and GitLab.
- Work package 42 opened: the survey holds 2,707 links over 108 families, all already in the catalog; no address already served; no checksum. The catalog format has no beta channel and reading is strict. Decisions D-142 to D-144.
- Package 42, step 1: survey sorted, 1,251 images kept in 482 draft sources; 45 archives to read first. Correction: Bonk recognizes bzip2 and zip but does not read them.
- Package 42, step 2: variants (bonk-catalog 150), one read per list and checksum file per run (151), per-host limits and a budget of computed checksums (152).
- Package 42, step 4: Fedora 45, Ubuntu, Debian, Rocky, AlmaLinux, CentOS, Ultramarine, OpenMandriva, Mageia, openEuler, Devuan, Kali, Linux Mint, xubuntu minimal, KDE neon, Proxmox, Clonezilla, Raspberry Pi Desktop and Zorin merged (bonk-catalog 153 to 171). Each ISO header is read: an image without a partition table waits for a vault proof.
- Pages deployments: each published repository now keeps three deployments per environment (prune job).
- English renames: bonk-catalog modules, scripts, workflows and the proofs data branch (169); mirror and workflow-security in every repository; Bonk QEMU tooling (357).

## 2026-11-29

- Hardware checklist of 0.1.7 passed on the maintainer's hardware; Termux and a real Mac validated.
- Deleting the v0.1.6 release removed 1,046 downloads from GitHub's counter. The daily count keeps the highest count per file; releases are never deleted any more.
- Catalog key delegation designed and decided (D-141).
- bonk catalog check added to Bonk (348); bonk-catalog reads its trusted keys from Bonk's release tag (147).
- Catalog publishing blocked after 0.1.7: a vault family path with a wildcard was refused by the Python copy of Bonk's rules. Fixed (bonk-catalog 146); checking with the published Bonk will remove that copy.
- Bonk 0.1.7 released.
