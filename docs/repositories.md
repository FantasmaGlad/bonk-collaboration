# Repositories

Nine public repositories on GitHub, each copied to GitLab by its mirror workflow, BonkDiscord excepted. GitHub is the source; the GitLab copies have no issues nor merge requests, and a push made there is overwritten.

Every main branch is protected, administrators included: force push and deletion are blocked, and a pull request is required except on homebrew-bonk and bonk-overlay, where a bot pushes the formulas and the ebuilds. Each repository runs zizmor and actionlint on its workflows, reported by every pull request, and Dependabot every Monday with a seven-day cooldown.

## Bonk

The application: window, command line, Android application, boot code, vault.

[github.com/FantasmaGlad/Bonk](https://github.com/FantasmaGlad/Bonk), MIT. Required checks: ci result, CodeQL (Rust), zizmor and actionlint. Other workflows: native and cross builds, fuzzing, QEMU boot tests, BIOS boot code, dependencies (cargo deny), line coverage, repeatable build, Android, binaries and release, packages, SBOM, distribution, and a Windows Defender scan.

QEMU boot tests run before each release: Windows, Linux in BIOS, UEFI and Secure Boot, and the vault. Windows Defender scans the Windows files of each published release on x86_64 and ARM64 and runs the programs under real-time protection; a detection fails the run.

## BonkWeb

The website [bonk-os.app](https://bonk-os.app): downloads, the catalog of systems, install guides, commands.

[github.com/FantasmaGlad/BonkWeb](https://github.com/FantasmaGlad/BonkWeb), view-only license. Built with React, TypeScript, Vite and pnpm; static files on GitHub Pages behind Cloudflare. Required checks: check (lint, tests and build of the site), actionlint and zizmor.

## bonk-catalog

The signed catalog of the system images Bonk writes, [catalog.bonk-os.app](https://catalog.bonk-os.app). No image is hosted.

[github.com/FantasmaGlad/bonk-catalog](https://github.com/FantasmaGlad/bonk-catalog), view-only license. Python standard library only; signed and published every six hours, as static files on GitHub Pages behind Cloudflare, without cache or challenge. Required checks: check (tests of the generator, sources read, catalog read by the published Bonk), actionlint, CodeQL (Python) and zizmor. A weekly bench boots images under QEMU and writes its results to the proofs data branch.

## bonk-packages

Signed APT, DNF, Zypper, pacman and FreeBSD pkg repositories, Scoop manifests, a signed Termux repository and install scripts, [packages.bonk-os.app](https://packages.bonk-os.app).

[github.com/FantasmaGlad/bonk-packages](https://github.com/FantasmaGlad/bonk-packages), view-only license. No binary is versioned: everything is rebuilt from the latest releases of Bonk. Required checks: publish result (the decide, site, pkg tool, build, sign, check, script and verification jobs of the publish workflow), actionlint and zizmor. The publish workflow installs the packages for real in Linux images and on Windows, and the FreeBSD packages from the built tree before it is published. A daily job counts downloads on a data branch.

## homebrew-bonk

The Homebrew tap: `brew install fantasmaglad/bonk/bonk`.

[github.com/FantasmaGlad/homebrew-bonk](https://github.com/FantasmaGlad/homebrew-bonk), view-only license. Formulas are taken from the latest release every hour.

## bonk-overlay

The Gentoo overlay: `emerge --autounmask sys-apps/bonk-bin`.

[github.com/FantasmaGlad/bonk-overlay](https://github.com/FantasmaGlad/bonk-overlay), view-only license. The ebuilds of bonk-bin and bonk-cli-bin are taken from the latest release every hour and installed in a Gentoo container before they are published; the live ebuild builds the main branch.

## bonk-security

The security contact page [security.bonk-os.app](https://security.bonk-os.app): policy, public key, signed security.txt.

[github.com/FantasmaGlad/bonk-security](https://github.com/FantasmaGlad/bonk-security), view-only license. Static files on GitHub Pages behind Cloudflare. Required checks: site result (key fingerprint, security.txt signature, site build) and workflow-security result (actionlint and zizmor).

## BonkDiscord

The Discord bot [discord.bonk-os.app](https://discord.bonk-os.app): commands of Bonk played on simulated machines, search of the signed catalog, error codes, and the status site of the bot.

[github.com/FantasmaGlad/BonkDiscord](https://github.com/FantasmaGlad/BonkDiscord), MIT. Written in Rust, packaged for Debian on x86_64 and ARM64. Required checks: ci result (format, lint, tests, load, package installed for real), actionlint and zizmor. Its host installs a release after it checks the signature and rehearses it.

## bonk-collaboration

This repository: project documentation, published at [docs.bonk-os.app](https://docs.bonk-os.app).

[github.com/FantasmaGlad/bonk-collaboration](https://github.com/FantasmaGlad/bonk-collaboration), MIT. Built by mdBook on every pull request and deployed from main to GitHub Pages, behind Cloudflare. Required checks: docs result (site build, which also fails when a page is missing from site/pages.txt, and links between pages) and workflow-security result (actionlint and zizmor).

## GitLab copies

[gitlab.com/FantasmaGlad](https://gitlab.com/FantasmaGlad) holds a copy of these repositories, refreshed on every push and every six hours. Each Bonk release is copied there too, with SHA256SUMS signed by the release key, so a download can be checked without GitHub. See [procedures/gitlab-mirror.md](procedures/gitlab-mirror.md).
