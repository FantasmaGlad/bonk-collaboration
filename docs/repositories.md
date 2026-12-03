# Repositories

Seven public repositories on GitHub, each copied to GitLab by its mirror workflow. GitHub is the source; the GitLab copies have no issues nor merge requests, and a push made there is overwritten.

Every main branch is protected, administrators included: force push and deletion are blocked, and a pull request is required except on homebrew-bonk, where a bot pushes the formulas. Each repository runs zizmor and actionlint on its workflows, and Dependabot every Monday with a seven-day cooldown.

## Bonk

The application: window, command line, Android application, boot code, vault.

- [github.com/FantasmaGlad/Bonk](https://github.com/FantasmaGlad/Bonk), MIT.
- Required checks: Linux quality job, CodeQL, zizmor.
- Other workflows: native and cross builds, fuzzing, QEMU boot tests, BIOS boot code, dependencies (cargo deny), Android, binaries and release, packages, SBOM, distribution.

## BonkWeb

The website [bonk-os.app](https://bonk-os.app): downloads, the catalog of systems, install guides, commands.

- [github.com/FantasmaGlad/BonkWeb](https://github.com/FantasmaGlad/BonkWeb), view-only license.
- React, TypeScript, Vite, pnpm. Static files on GitHub Pages behind Cloudflare.
- Required check: the site build and tests.

## bonk-catalog

The signed catalog of the system images Bonk writes, [catalog.bonk-os.app](https://catalog.bonk-os.app). No image is hosted.

- [github.com/FantasmaGlad/bonk-catalog](https://github.com/FantasmaGlad/bonk-catalog), view-only license.
- Python standard library only. Signed and published every six hours.
- Required check: sources and generator. A weekly bench boots images under QEMU and writes its results to the proofs data branch.

## bonk-packages

Signed APT, DNF, zypper, pacman and Termux repositories, install scripts and the Scoop manifest, [packages.bonk-os.app](https://packages.bonk-os.app).

- [github.com/FantasmaGlad/bonk-packages](https://github.com/FantasmaGlad/bonk-packages), view-only license.
- No binary is versioned: everything is rebuilt from the latest releases of Bonk.
- Required check: the build. The publish workflow installs the packages for real in six Linux images and on Windows. A daily job counts downloads on a data branch.

## homebrew-bonk

The Homebrew tap: `brew install fantasmaglad/bonk/bonk`.

- [github.com/FantasmaGlad/homebrew-bonk](https://github.com/FantasmaGlad/homebrew-bonk), view-only license.
- Formulas taken from the latest release every hour.

## bonk-security

The security contact page [security.bonk-os.app](https://security.bonk-os.app): policy, public key, signed security.txt.

- [github.com/FantasmaGlad/bonk-security](https://github.com/FantasmaGlad/bonk-security), view-only license.
- Required check: key fingerprint and security.txt signature.

## bonk-collaboration

This repository: team documentation and work tracking, published at [docs.bonk-os.app](https://docs.bonk-os.app).

- [github.com/FantasmaGlad/bonk-collaboration](https://github.com/FantasmaGlad/bonk-collaboration), MIT.
- mdBook, built on every pull request and deployed to GitHub Pages from main.
- Required check: the site build, which also fails when a page is missing from SUMMARY.md.

## GitLab copies

[gitlab.com/FantasmaGlad](https://gitlab.com/FantasmaGlad) holds a copy of each repository, refreshed on every push and every six hours. Each Bonk release is copied there too, with SHA256SUMS signed by the release key, so a download can be checked without GitHub. See [procedures/gitlab-mirror.md](procedures/gitlab-mirror.md).
