# GitLab mirror

Every repository is copied to [gitlab.com/FantasmaGlad](https://gitlab.com/FantasmaGlad) by its mirror workflow: a fresh clone of GitHub, then a push of every branch and tag with prune, on each push and every six hours. Pushes made with the workflow token (bench proofs, formulas) start no workflow and are caught by the next scheduled run. GitLab issues and merge requests are disabled; work stays on GitHub.

## Releases

After a release is published, the distribution workflow downloads it, checks SHA256SUMS and each file's attestation, signs the sums with the release key, and creates the same release on GitLab. If that job fails, run it again for the tag:

```bash
gh workflow run distribution \
  --repo FantasmaGlad/Bonk -f tag=vX.Y.Z
```

## Check a download without GitHub

Release key fingerprint: `9F67 B758 03CE 7526 0FB0  D895 2F20 472E 7865 EDF1`.

```bash
gpg --import bonk-release-key.asc
gpg --verify SHA256SUMS.asc SHA256SUMS
sha256sum --check --ignore-missing SHA256SUMS
```

The key and the signature are attached to each GitLab release, and to the GitHub release.
