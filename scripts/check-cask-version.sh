#!/usr/bin/env bash
# check-cask-version.sh — fail if the cask version lags the latest GitHub release.
#
# Read-only: parses Casks/ping-warden.rb and queries
# `gh release view --repo oliverames/ping-warden --json tagName --jq '.tagName'`.
# Exit 0 = cask matches latest release, 1 = mismatch (bump cask+sha),
# 2 = tooling failure (gh missing/failed, no release, cask unparseable).
# Deps: bash, gh. Override the cask path with CASK_FILE (for tests).
set -u

REPO="oliverames/ping-warden"

if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR (tooling): gh not found in PATH; install/authenticate GitHub CLI and retry." >&2
  exit 2
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)" || {
  echo "ERROR (tooling): could not resolve script directory." >&2
  exit 2
}
REPO_ROOT="$(dirname -- "$SCRIPT_DIR")"
CASK_FILE="${CASK_FILE:-$REPO_ROOT/Casks/ping-warden.rb}"

if [ ! -r "$CASK_FILE" ]; then
  echo "ERROR (tooling): cask file not found/readable: $CASK_FILE" >&2
  exit 2
fi

cask_version=""
while IFS= read -r line || [ -n "$line" ]; do
  trimmed="${line#"${line%%[![:space:]]*}"}"
  case "$trimmed" in
    version\ \"*\"*)
      rest="${trimmed#version \"}"
      cask_version="${rest%%\"*}"
      break
      ;;
  esac
done < "$CASK_FILE"

if [ -z "$cask_version" ]; then
  echo "ERROR (tooling): could not parse version \"...\" from $CASK_FILE" >&2
  exit 2
fi

gh_stderr="$(mktemp)" || {
  echo "ERROR (tooling): could not create temporary file." >&2
  exit 2
}
trap 'rm -f "$gh_stderr"' EXIT

if ! release_tag="$(gh release view --repo "$REPO" --json tagName --jq '.tagName' 2>"$gh_stderr")"; then
  echo "ERROR (tooling): 'gh release view --repo $REPO' failed (missing/unauthenticated gh?):" >&2
  cat "$gh_stderr" >&2
  exit 2
fi

if [ -z "$release_tag" ] || [ "$release_tag" = "null" ]; then
  echo "ERROR (tooling): no release found for $REPO (gh returned: '${release_tag:-empty}')." >&2
  if [ -s "$gh_stderr" ]; then
    cat "$gh_stderr" >&2
  fi
  exit 2
fi

release_version="${release_tag#v}"

if [ "$cask_version" = "$release_version" ]; then
  echo "OK: cask $cask_version matches latest $REPO release $release_tag."
  exit 0
fi

echo "MISMATCH: cask $cask_version vs latest $REPO release $release_tag ($release_version) — bump cask+sha in Casks/ping-warden.rb (version and sha256) to $release_version." >&2
exit 1
