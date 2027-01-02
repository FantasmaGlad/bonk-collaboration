# Release

Name: Bonk X.Y.Z (YYYY-MM-DD), UTC day of the release. The tag is vX.Y.Z and every package version is X.Y.Z; the date never enters a version number.

Release notes: English, for the people who use Bonk. What changes for them, in short direct sentences; an instruction when they have something to do. No internal detail (CI, refactoring, tooling). Then the verification block added by the binaries workflow.

## Steps

1. Raise the version in the workspace Cargo.toml, Cargo.lock and fuzz/Cargo.lock, and open the releases of crates/bonk/assets/app.bonk_os.bonk.metainfo.xml with the new version, its date and one paragraph for each change, in English and in French; a test fails without it. Pull request; CI green; merge.
2. Dispatch the QEMU boot workflow on main: it does not run on every merge.
3. Create the tag vX.Y.Z on the merged commit, signed by the release key (git tag -s; fingerprint on [../reference/packages.md](../reference/packages.md#keys)), check it with git tag -v and .github/scripts/package-docs.py check-tag, then push it. The release tag job of the binaries workflow runs before every other job (.github/scripts/release-tag.sh): the tag must be annotated and signed by the release key at the fingerprint the script pins, with the key imported from main, and its commit must be on main. The workflow then checks the tagged commit (format, lint, tests, CodeQL); a failure stops everything. It then builds every target, the packages and the SBOM, and creates a draft release with SHA256SUMS.
4. Check the draft: same file list as the previous release apart from the version; attestations with gh attestation verify. Build the package repositories from the files of the draft with a throwaway key and install from them: a metainfo the repositories refuse would stop their publication.
5. Write the release notes from the pull requests merged since the previous tag, one note for each change a user sees.
6. Publishing starts the distribution workflow: Scoop, Homebrew, AUR, Gentoo and winget manifests attached; SHA256SUMS-distribution, which holds the sums of those manifests, attached with the signatures of SHA256SUMS and of SHA256SUMS-distribution; then the signed copy on GitLab.
7. Package repositories, the tap, the Gentoo overlay and the site follow within the hour. The winget manifests attached to the release go to microsoft/winget-pkgs in a pull request; winget serves the version once Microsoft has merged it.
8. Check online: packages.bonk-os.app/version.txt, the tap formulas, the overlay ebuilds, the version folder under manifests/f/FantasmaGlad/Bonk in winget-pkgs, the site's version and links, the GitLab release and its signature.

Tags are never deleted; every release from 0.1.7 stays on GitHub. They tie each version to its source, attestations and download counts.

## Hardware checks

The checks run on real hardware are listed in [hardware-tests.md](../hardware-tests.md). A failure blocks the release or becomes a limit written in the release notes.
