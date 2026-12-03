# Release

Name: Bonk X.Y.Z (YYYY-MM-DD), UTC day of the release. The tag is vX.Y.Z and every package version is X.Y.Z; the date never enters a version number.

Release notes: English, for the people who use Bonk. What changes for them, in short direct sentences; an instruction when they have something to do. No internal detail (CI, refactoring, tooling). Then the verification block added by the binaries workflow.

## Steps

1. Raise the version in the workspace Cargo.toml, Cargo.lock and fuzz/Cargo.lock; pull request; CI green; merge.
2. Run the QEMU boot workflow on main by hand: it does not run on every merge.
3. With the maintainer's agreement, push the tag vX.Y.Z on the merged commit. The binaries workflow checks the tagged commit first (format, lint, tests, CodeQL); a failure stops everything. It then builds every target, the packages and the SBOM, and creates a draft release with SHA256SUMS.
4. Check the draft: same file list as the previous release apart from the version; attestations with gh attestation verify.
5. Write the release notes from the pull requests merged since the previous tag. Never a generic text.
6. Publishing is the maintainer's decision. It starts the distribution workflow: Scoop, Homebrew, AUR and winget manifests attached, then the signed copy on GitLab.
7. Package repositories, the tap and the site follow within the hour.
8. Check online: packages.bonk-os.app/version.txt, the tap formulas, the site's version and links, the GitLab release and its signature.

GitHub releases and tags are never deleted: they tie each version to its source, attestations and download counts.

## Hardware checklist

Done by the maintainer before publishing. A failure blocks the release or becomes a limit written in the release notes.

| Check | Expected |
| :--- | :--- |
| Debian netinst written by bonk write | boots in UEFI, UEFI with Secure Boot, BIOS |
| Windows 11 key, automatic mode, MBR | installer reached in UEFI with Secure Boot and in BIOS |
| Vault with a Debian live ISO | GRUB menu, Debian live boots |
| Window: list, write, cancel on Linux and Windows | no system disk, key offered, clean cancel |
| Android application writes an image | read back identical on a PC with bonk verify |
| bonk format FAT32 and exFAT | readable by each host tried |
| Key unplugged during a write | clear failure E4001, no crash |
