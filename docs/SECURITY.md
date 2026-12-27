# Security

Bonk writes to entire disks: a flaw can destroy data. This policy covers every Bonk repository and service. What Bonk guarantees and how is on the [security model](reference/security-model.md).

## Report a vulnerability

Report it privately, never in a public issue, a pull request or a discussion: through a GitHub private report on the affected repository, for example [Bonk](https://github.com/FantasmaGlad/Bonk/security/advisories/new), or by encrypted email to security@bonk-os.app.

Fetch the key and check its fingerprint before encrypting:

```bash
gpg --locate-keys security@bonk-os.app
gpg --fingerprint security@bonk-os.app
```

`A782 AC57 321A 862C 2ED8  F0FB 34F1 5332 E2A0 7A30`

The same key is published at [security.bonk-os.app](https://security.bonk-os.app) and named by its signed [security.txt](https://security.bonk-os.app/.well-known/security.txt) (RFC 9116).

## What to include

The version of Bonk, the system and its version, the steps to reproduce, the effect, and what you expected instead. The output of `bonk diagnose` helps: it masks serial numbers and the user name by default. Never send a disk image that holds personal data.

## What happens next

The goals are an acknowledgment within 7 days, a first assessment within 30 days, and disclosure with the fix within 90 days. They are goals, not commitments. You are told when the fix is released and credited in the advisory unless you ask not to be.

## Scope

The latest release of Bonk (window, command line, Android application), the image catalog and its signature at catalog.bonk-os.app, the package repositories and install scripts at packages.bonk-os.app, the websites bonk-os.app, docs.bonk-os.app and security.bonk-os.app, the Discord bot with its site discord.bonk-os.app, the Homebrew tap, the Gentoo overlay, the GitLab copies at gitlab.com/FantasmaGlad, and the workflows of every repository with their secrets.

Out of scope: older releases, systems Bonk writes (report those to their publishers), denial of service against the hosting providers, social engineering, and findings from automated scanners with no demonstrated effect.

## Good faith

Good-faith research is welcome. Test only on images, virtual machines and drives you own, never on someone else's data or devices. Do not access, change or delete data that is not yours, and stop at the first proof of a flaw. Research that follows these rules will not be pursued.

## This repository

This repository is public documentation. It never holds a secret, a password, a token, a private key, a local machine path or personal data. If you find one, report it privately as above: it is revoked first, then removed from the history.
