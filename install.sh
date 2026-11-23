#!/usr/bin/env bash
# Run by the devbox when it sets up a new server, so it gets the work variant.
set -euo pipefail

cd "$(dirname "$0")"

# gitconfig.auctionet pages git output through delta.
if ! command -v delta >/dev/null; then
  sudo apt-get install --yes git-delta
fi

exec make auctionet
