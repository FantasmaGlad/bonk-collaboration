# Contributing

Changes go through pull requests to main; a change of substance is proposed in an issue first. Every change follows [COLLABORATION.md](COLLABORATION.md).

One subject per pull request, on a branch named type/short-topic.

Commit messages read type(scope): what changed, with the type that fits the change. The scope is the file or folder: status, roadmap, decisions, log, procedures, reference, work.

Write plain English in short sentences and short sections, with no bold in running text and no decoration.

One fact lives in one file; the others link to it. The [documentation map](./) says which file holds what.

A new page gets its line in [SUMMARY.md](../SUMMARY.md), or the site build fails. Link to a folder, not to its README.md.

A decision gets one line in [decisions.md](decisions.md): its number, the rule, the reason and the date. The discussion stays in its issue.

Never add a secret, password, token, local path or personal data. See [SECURITY.md](SECURITY.md).

The site [docs.bonk-os.app](https://docs.bonk-os.app) is built by mdBook from main after each merge. To preview it, with [mdBook](https://github.com/rust-lang/mdBook) installed:

```bash
site/build.sh /tmp/bonk-docs
```

Code changes go to the repository that holds the code. Its own CONTRIBUTING file says how, for example [Bonk](https://github.com/FantasmaGlad/Bonk/blob/main/docs/CONTRIBUTING.md).
