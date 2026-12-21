# CI

## Add a workflow

A workflow has an ASCII English name, minimal permissions, a concurrency group and timeout-minutes. Its actions are pinned by commit SHA, with the tag in a comment. actionlint and zizmor report nothing on it.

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

Read the log before running again.

## When workflows run

Linux and FreeBSD, in a virtual machine, run on every pull request that changes the code or its build; Windows and macOS when system code changes; the full matrix on Monday and on demand; binaries at tags and on Monday.

The QEMU boot tests run on Wednesday, at tags, and when the vault or their scripts change; the Android build on Wednesday and when the application or a crate it uses changes; the fuzz targets on Saturday and when bonk-core or a target changes; the license and advisory check on Monday and when a dependency file changes.

Two workflows of Bonk run on Monday and when their own file changes. Coverage runs the workspace tests under cargo llvm-cov, writes the line, function and region rates to the run summary, and fails below 80 % of lines. The repeatable build builds the linux-x86_64 release executable twice from a clean tree and fails when the two SHA-256 differ.

## Packages

The Linux packages a Bonk job installs are listed in .github/linux-packages.txt, including those the runner image already has. A tool missing in CI fails the job, never skips a check.
