#!/usr/bin/env bash
# Run by the devbox when it sets up a new server, so it gets the work variant.
set -euo pipefail

cd "$(dirname "$0")"
exec make auctionet
