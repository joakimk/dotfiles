#!/usr/bin/env bash
# Run by the devbox when it sets up a new server, so it gets the work variant.
set -euo pipefail

cd "$(dirname "$0")"

# gitconfig.auctionet pages git output through delta.
if ! command -v delta >/dev/null; then
  sudo apt-get install --yes git-delta
fi

# Commits and PRs are mine, whichever tools helped, so Claude Code shouldn't add itself to them.
# Merged in rather than linked, since Claude Code writes to this file too.
settings=~/.claude/settings.json
mkdir -p ~/.claude
[ -s "$settings" ] || echo '{}' > "$settings"
merged=$(jq '.attribution = {commit: "", pr: ""}' "$settings")
printf '%s\n' "$merged" > "$settings"

exec make auctionet
