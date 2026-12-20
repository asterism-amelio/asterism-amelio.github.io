#!/usr/bin/env bash
set -euo pipefail
for attempt in {1..18}; do
  if bash delivery/deploy.sh "$GITHUB_SHA"; then exit 0; fi
  sleep 15
done
echo 'Published version not confirmed' >&2
exit 1
