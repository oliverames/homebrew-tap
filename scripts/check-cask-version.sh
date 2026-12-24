#!/usr/bin/env bash
# check-cask-version.sh — fail if a cask lags its app's latest GitHub release.
#
# Usage: scripts/check-cask-version.sh [CASK...]   (default: every cask in the tap)
#
# Read-only: compares each cask's version and sha256 with the latest published
# release of the repository in its url, using the digest GitHub reports.
# Exit 0 = every cask matches, 1 = a cask is behind or its checksum is wrong,
# 2 = tooling failure (gh missing/failed, no release, cask unparseable).
set -uo pipefail

CASKS="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/Casks"
command -v gh >/dev/null 2>&1 || {
  echo "ERROR (tooling): gh not found in PATH." >&2; exit 2
}

if [[ $# -eq 0 ]]
then
  for file in "${CASKS}"/*.rb; do set -- "$@" "$(basename "${file}" .rb)"; done
fi

status=0
for cask in "$@"
do
  file="${CASKS}/${cask}.rb"
  version="$(sed -nE 's/^  version "([^"]+)"$/\1/p' "${file}" 2>/dev/null)"
  sha="$(sed -nE 's/^  sha256 "([0-9a-f]{64})"$/\1/p' "${file}" 2>/dev/null)"
  url="$(sed -nE 's/^  url "([^"]+)"$/\1/p' "${file}" 2>/dev/null | head -1)"
  repo="$(printf '%s' "${url}" | sed -nE 's|^https://github.com/([^/]+/[^/]+)/releases/download/.*|\1|p')"
  if [[ -z "${version}" ]] || [[ -z "${sha}" ]] || [[ -z "${repo}" ]]
  then
    echo "ERROR (tooling): could not read version, sha256 and url from ${file}" >&2
    exit 2
  fi
  asset="$(basename "${url}")"
  asset="${asset//\#\{version\}/${version}}"

  # Without a tag, gh answers with the latest published release.
  if ! release="$(gh release view --repo "${repo}" --json tagName,assets \
    --jq "[.tagName, (.assets[] | select(.name == \"${asset}\") | .digest)] | join(\" \")")"
  then
    echo "ERROR (tooling): 'gh release view --repo ${repo}' failed." >&2
    exit 2
  fi
  tag="${release%% *}"
  digest="${release#"${tag}"}"
  digest="${digest# }"

  if [[ "${version}" != "${tag#v}" ]]
  then
    echo "MISMATCH: ${cask} is at ${version}, but the latest ${repo} release is ${tag}." >&2
    status=1
  elif [[ "${digest}" != "sha256:${sha}" ]]
  then
    echo "MISMATCH: ${cask} ${version} has sha256 ${sha}, but GitHub reports ${digest:-no digest} for ${asset}." >&2
    status=1
  else
    echo "OK: ${cask} ${version} matches the latest ${repo} release."
  fi
done
exit "${status}"
