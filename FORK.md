# NuvioTT

NuvioTT is an unofficial, modified version of [NuvioTV](https://github.com/NuvioMedia/NuvioTV),
first changed on 31 December 2026. It is not made or supported by the Nuvio team.
It stays under the [GNU General Public License v3.0](./LICENSE): anyone who gets an
APK built from it must also be able to get this source.

## Getting updates from the original

`main` is NuvioTV's `main` plus this fork's own changes.

Every day, [Fork upstream sync](.github/workflows/fork-upstream-sync.yml) looks for new
commits in the original. When there are some, it merges them into a temporary copy of
this fork, builds the app, runs the unit tests, and opens or updates one pull request.
It never merges anything itself.

1. Open the pull request. The latest commit needs a green **Upstream validation** check.
2. To try it on a device, install the debug APK attached to the run. It installs next to
   the official app.
3. Merge it with **Create a merge commit**. A squash or rebase drops the shared history,
   and later updates then conflict.

Don't use GitHub's **Sync fork** button. It skips the checks.

To check right away, run the workflow from the Actions tab, or run
`./.github/scripts/fork-check-upstream.sh` locally.

### When an update conflicts

```bash
git remote add upstream https://github.com/NuvioMedia/NuvioTV.git   # once
git fetch upstream main
git switch -c update-from-original origin/main
git merge upstream/main      # fix the listed files, then: git commit
git push -u origin update-from-original
```

Open a pull request from that branch. [Fork validation](.github/workflows/fork-validate.yml)
checks it like any other change.

## Keeping updates easy

- Put new code in new files, and keep edits to the original's files to a line or two.
- Start the names of the fork's own workflows and scripts in `.github/` with `fork-`.
- Keep keys and passwords in `local.properties` or GitHub secrets. This repository is public.
