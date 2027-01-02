# Governance

Bonk is held by one account, FantasmaGlad, owner of the repositories listed on [repositories.md](repositories.md) and holder of the license. This page says who decides, how a decision is made, and what each role may and must do.

## Decisions

The owner decides. A decision is proposed in an issue labeled decision, on the repository it concerns, where anyone may argue for or against it. Once taken, it is written as one paragraph in [decisions.md](decisions.md), the rule then its reason, and the issue is closed. A replaced decision leaves that page; its history stays in git.

A decision in force wins over [COLLABORATION.md](COLLABORATION.md). The invariants on [overview.md](overview.md#invariants) and the stable contracts (error codes, exit codes, JSON schemas, service protocol) change only by a decision.

A change that needs no decision follows the path of [CONTRIBUTING.md](CONTRIBUTING.md): a pull request carries it, after an issue has agreed on it when it goes beyond a small fix. No one, the owner included, commits to a main branch directly: each main branch is protected, administrators included, and takes only pull requests whose required checks pass, except on homebrew-bonk and bonk-overlay, where a bot pushes the formulas and the ebuilds ([repositories.md](repositories.md)).

## Roles

| Role | Held by | Rights and duties |
| :--- | :--- | :--- |
| Owner | FantasmaGlad | administers the repositories, the bonk-os.app domain and the signing keys; takes decisions; reviews and merges pull requests; publishes releases as described in [procedures/release.md](procedures/release.md); answers vulnerability reports within the goals of [SECURITY.md](SECURITY.md); enforces the code of conduct |
| Successor | a second person, known to the owner | holds the means to replace the owner, as described in [Continuity](#continuity); uses them only when the owner can no longer act |
| Author of a change | anyone | opens a pull request from a fork, after an issue for anything beyond a small fix; follows [COLLABORATION.md](COLLABORATION.md); states what was checked and what was not; holds no write access |
| Reporter | anyone | reports a bug in an issue, and a vulnerability privately as [SECURITY.md](SECURITY.md) describes |
| Automation | dependabot[bot], github-actions[bot] | opens dependency updates every Monday; builds, signs and publishes from main and from release tags, with keys limited to those jobs |

Write access to a repository is given by the owner. On 2027-01-02, the owner's account is the only one with write access to them.

## Continuity

The project goes on when its owner can no longer act. A second person holds written instructions and the means to do, within a week of the confirmed loss of the owner, what the owner does:

| Task | Means held |
| :--- | :--- |
| Create and close issues, accept a pull request | the administration of the repositories on GitHub, and of their copies on GitLab |
| Release a version | the release key and its passphrase, the keys of the catalog, of the package repositories and of the Android application, and [procedures/release.md](procedures/release.md) |
| Keep the websites, the catalog and the addresses | the bonk-os.app domain and its DNS |

The license of every repository is MIT, so the code can be used, changed and published by anyone. The source, its history and its tags are also on [GitLab](procedures/gitlab-mirror.md).

The name of this person is not published. A change of successor, or of a key, updates the means held.

## Conduct

Every space of the project follows the [code of conduct](https://github.com/FantasmaGlad/Bonk/blob/main/docs/CODE_OF_CONDUCT.md), the Contributor Covenant 2.1. A report goes to security@bonk-os.app and is handled by the owner.

## Changes to this page

This page changes by a pull request to this repository, after a decision.
