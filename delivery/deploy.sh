#!/usr/bin/env bash
# Pages publishes on merge. Never initiate a second build.
set -euo pipefail
[[ $# == 1 && $1 =~ ^[0-9a-f]{40}$ ]] || exit 64
repo=repos/asterism-amelio/asterism-amelio.github.io
[[ $(gh api "$repo/pages/builds/latest" --jq '[.commit,.status]|join(" ")') == "$1 built" ]]
for file in index.html privacy.html; do
  curl --fail --silent --show-error --max-time 20 "https://asterism-amelio.github.io/$file" | cmp - "$file"
  sha256sum "$file"
done
