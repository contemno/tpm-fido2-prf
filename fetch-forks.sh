#!/usr/bin/env bash
# fetch-forks.sh
# Fetches each upstream fork and creates a local branch for it.
# Usage: bash fetch-forks.sh

set -euo pipefail

fetch_fork() {
  local owner="$1"
  local repo="$2"
  local branch="$3"
  local url="https://github.com/${owner}/${repo}.git"
  local local_branch="fork/${owner}"

  echo -n "Fetching ${owner}/${repo} (${branch})... "
  if git fetch "${url}" "${branch}" 2>/dev/null; then
    git branch -f "${local_branch}" FETCH_HEAD
    echo "-> ${local_branch}"
  else
    echo "FAILED"
  fi
}

fetch_fork "bellyfat"               "tpm-fido"    "main"
fetch_fork "guiand888"              "tpm-fido-ng" "main"
fetch_fork "ashlcx"                 "tpm-fido"    "main"
fetch_fork "57r31"                  "tpm-fido"    "main"
fetch_fork "Interested-Deving-1896" "tpm-fido"    "main"
fetch_fork "wxx9248"                "tpm-fido"    "main"
fetch_fork "jtgans"                 "tpm-fido"    "main"
fetch_fork "egormanga"              "tpm-fido"    "feat/multiseat-support"
fetch_fork "matejsmycka"            "tpm-fido"    "main"
fetch_fork "linux4life798"          "tpm-fido"    "main"
fetch_fork "Cosby5"                 "tpm-fido"    "main"
fetch_fork "abbra"                  "tpm-fido"    "main"
fetch_fork "manuelcoppotelli"       "tpm-fido"    "main"
fetch_fork "thekoma"                "tpm-fido"    "main"
fetch_fork "bagel897"               "tpm-fido"    "main"
fetch_fork "edv1n"                  "tpm-fido"    "main"
fetch_fork "xdanos"                 "tpm-fido"    "main"
fetch_fork "MatthewCash"            "tpm-fido"    "main"
fetch_fork "NESS-Network"           "tpm-fido"    "main"
fetch_fork "aylen384"               "tpm-fido"    "main"
fetch_fork "isgasho"                "tpm-fido"    "main"
fetch_fork "iCodeIN"                "tpm-fido"    "main"
fetch_fork "socialsky-io"           "tpm-fido1"   "main"
fetch_fork "mcarbonneaux"           "tpm-fido"    "main"
fetch_fork "Tedyst"                 "tpm-fido"    "main"
# Note: komaing/tpm-fido appears to be private or deleted — skipped.

echo ""
echo "Done. Fork branches available:"
git branch | grep "^  fork/" | sort
