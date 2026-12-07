# CI

## Add a workflow

A workflow has an ASCII English name, minimal permissions, a concurrency group and timeout-minutes. Its actions are pinned by commit SHA, with the tag in a comment. actionlint and zizmor report nothing on it. The repository's list of workflows gets a line saying why it exists.

## Update a pinned action

Dependabot proposes it every Monday after a seven-day cooldown. To find the tag and its commit directly:

```bash
gh api repos/OWNER/REPO/releases/latest --jq .tag_name
gh api repos/OWNER/REPO/commits/TAG --jq .sha
```

## Read a failure

```bash
gh pr checks NUMBER
gh run view RUN_ID --log-failed
```

Read the log before running again. A flaky outside service (package mirror, Gradle portal) is named in the pull request when a rerun is used.

## Economy

Linux runs on every pull request; Windows and macOS when system code changes; the full matrix on Monday and on demand; binaries at tags and on Monday.
