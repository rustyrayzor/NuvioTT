#!/usr/bin/env bash
# Reports what the original NuvioTV has that the current branch does not, and
# whether it would merge cleanly. Changes no branch and no file.
#   ./.github/scripts/fork-check-upstream.sh
set -euo pipefail

repo="${UPSTREAM_REPO:-NuvioMedia/NuvioTV}"
branch="${UPSTREAM_BRANCH:-main}"

git fetch --quiet --no-tags "https://github.com/${repo}.git" "${branch}"
upstream="$(git rev-parse FETCH_HEAD)"
base="$(git rev-parse HEAD)"
pending="$(git rev-list --count "${base}..${upstream}")"
version="$(git show "${upstream}:app/build.gradle.kts" \
  | sed -nE 's/^[[:space:]]*versionName = "([^"]+)".*/\1/p' | sed -n 1p)"

conflicts=""
if (( pending > 0 )); then
  merge_status=0
  # First line is the merged tree, the rest are the conflicting files.
  merged="$(git merge-tree --write-tree --name-only --no-messages "${base}" "${upstream}")" || merge_status=$?
  if (( merge_status > 1 )); then
    echo "Could not test the merge." >&2
    exit "${merge_status}"
  fi
  conflicts="$(sed 1d <<< "${merged}")"
fi

echo "Original:    ${repo}@${branch} ${upstream:0:9} (version ${version:-unknown})"
echo "New commits: ${pending}"
if [[ -n "${conflicts}" ]]; then
  printf 'Conflicts:\n%s\n' "${conflicts}"
else
  echo "Conflicts:   none"
fi

if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
  {
    echo "upstream=${upstream}"
    echo "base=${base}"
    echo "pending=${pending}"
    echo "version=${version}"
    echo "conflicts<<END_OF_CONFLICTS"
    echo "${conflicts}"
    echo "END_OF_CONFLICTS"
  } >> "${GITHUB_OUTPUT}"
fi
