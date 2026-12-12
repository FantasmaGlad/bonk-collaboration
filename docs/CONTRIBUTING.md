# Contributing

A small fix goes straight to a pull request to main. Anything beyond it, such as a new feature, a behavior change or a new dependency, starts as an issue, and its pull request is accepted once the issue has agreed on the change. Every change follows [COLLABORATION.md](COLLABORATION.md).

One subject per pull request, on a branch named type/short-topic.

Commit messages read type(scope): what changed, with the type that fits the change. The scope is the file or folder: status, decisions, procedures, reference.

Writing follows [COLLABORATION.md](COLLABORATION.md#language-and-writing). One fact lives in one file; the others link to it, and the [documentation map](./) says which file holds what.

A new page gets its line in `site/pages.txt`, or the site build fails. Link to a folder, not to its README.md.

A decision is one paragraph in [decisions.md](decisions.md), under its category: the rule, then its reason. The discussion stays in its issue. Who decides is on [governance.md](governance.md).

No secret, password, token, local path or personal data enters this repository. See [SECURITY.md](SECURITY.md). Conduct follows the [code of conduct](CODE_OF_CONDUCT.md).

The site [docs.bonk-os.app](https://docs.bonk-os.app) is built by mdBook from main after each merge. To preview it, with [mdBook](https://github.com/rust-lang/mdBook) installed:

```bash
site/build.sh /tmp/bonk-docs
```

Code changes go to the repository that holds the code. Its own CONTRIBUTING file says how, for example [Bonk](https://github.com/FantasmaGlad/Bonk/blob/main/docs/CONTRIBUTING.md).
