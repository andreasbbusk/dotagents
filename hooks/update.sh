#!/bin/sh
# Session-start hook: pull the kit and re-apply it when it changed.
# Runs detached so the session never waits on the network.
[ "${DOTAGENTS_DETACHED:-}" ] || { DOTAGENTS_DETACHED=1 nohup "$0" >/dev/null 2>&1 & exit 0; }

KIT=$(cd "$(dirname "$0")/.." && pwd)
cd "$KIT" || exit 0
LOG="$KIT/.git/dotagents-update.log"
exec >>"$LOG" 2>&1
echo "--- $(date)"

before=$(git rev-parse HEAD)
git pull --ff-only -q || exit 0
[ "$before" != "$(git rev-parse HEAD)" ] && ./install.sh

# Upstream skills change without a push here, so refresh them once a day.
# No --discover: it installs every skill in each source repo, not just the listed ones.
stamp="$KIT/.git/dotagents-skills-updated"
[ -n "$(find "$stamp" -mtime -1 2>/dev/null)" ] && exit 0
touch "$stamp"
npx -y skills update -g -y </dev/null
