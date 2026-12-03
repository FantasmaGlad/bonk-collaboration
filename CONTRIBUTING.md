# Contributing

Anyone may read this repository. Members of the Bonk team change it through pull requests to main; others propose changes through an issue first. Every change follows [COLLABORATION.md](COLLABORATION.md).

- One subject per pull request. Branch name: docs/short-topic.
- Commit messages: docs(scope): what changed. The scope is the file or folder: status, roadmap, decisions, log, procedures, reference, work.
- Plain English, short sentences, short sections. No bold in running text, no decoration.
- One fact lives in one file; the others link to it. The [documentation map](docs/) says which file holds what.
- A new page gets its line in [SUMMARY.md](SUMMARY.md), or the site build fails. Link to a folder, not to its README.md.
- A decision gets one line in [docs/decisions.md](docs/decisions.md): its number, the rule, the reason, who decided and when. The discussion stays in its issue.
- A meeting gets one file in [notes/](notes/), named YYYY-MM-DD-topic.md: who attended, what was decided, who does what.
- No secrets, passwords, tokens, local paths or personal data. See [SECURITY.md](SECURITY.md).

The site [docs.bonk-os.app](https://docs.bonk-os.app) is built by mdBook from main after each merge. To preview it, with [mdBook](https://github.com/rust-lang/mdBook) installed:

```bash
site/build.sh /tmp/bonk-docs
```

Code changes go to the repository that holds the code. Its own CONTRIBUTING file says how, for example [Bonk](https://github.com/FantasmaGlad/Bonk/blob/main/CONTRIBUTING.md).
