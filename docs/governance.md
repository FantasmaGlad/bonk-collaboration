# Governance

## Roles

| Role | Held by | Duties |
| :--- | :--- | :--- |
| Owner | FantasmaGlad | decides; reviews and merges pull requests; publishes releases; administers the repositories, the domain and the signing keys; answers vulnerability reports; enforces the code of conduct |
| Second maintainer | one person, not named here | replaces the owner when the owner cannot act ([Continuity](#continuity)) |
| Author of a change | anyone | opens a pull request from a fork, under [COLLABORATION.md](COLLABORATION.md); has no write access |
| Reporter | anyone | reports a bug in an issue, and a vulnerability as [SECURITY.md](SECURITY.md) describes |
| Automation | dependabot[bot], github-actions[bot] | opens dependency updates; builds, signs and publishes from main and from release tags |

On 2027-01-02, the owner's account is the only one with write access to the [repositories](repositories.md).

## Decisions

1. A decision is proposed in an issue labeled `decision`.
2. The owner decides, and closes the issue.
3. The decision is recorded in [decisions.md](decisions.md): the rule, then its reason.

A decision overrides [COLLABORATION.md](COLLABORATION.md). The [invariants](overview.md#invariants) and the stable contracts (error codes, exit codes, JSON schemas, service protocol) change only by a decision.

## Changes

Every change goes through a pull request. Each main branch is protected, administrators included, and requires its checks to pass. On homebrew-bonk and bonk-overlay, a bot pushes the formulas and the ebuilds.

## Continuity

If the owner cannot act, the second maintainer handles issues, merges changes and publishes a release within one week. The second maintainer knows the code and has, or can open without the owner:

| Item | Scope |
| :--- | :--- |
| Accounts | GitHub, GitLab, domain and DNS |
| Keys and passphrases | release, catalog, package repositories, Android |
| Instructions | [release procedure](procedures/release.md), and the location of each item above |

The repositories are under the MIT license and mirrored on [GitLab](procedures/gitlab-mirror.md).

## Conduct

[Contributor Covenant 2.1](https://github.com/FantasmaGlad/Bonk/blob/main/docs/CODE_OF_CONDUCT.md). Reports: security@bonk-os.app.
