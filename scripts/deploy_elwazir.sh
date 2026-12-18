#!/usr/bin/env bash
# Deploy the static site to https://world-time.elwazir.org (self-hosted Caddy).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG="world-time"
HOST="admin@ssh.elwazir.org"
DEST="/mnt/ZFS/elwazir-apps/www/${SLUG}"
SSH_CMD='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT

# Plain static site: copy only runtime files.
cp index.html styles.css manifest.json sw.js "$OUT"/
cp -R js icons "$OUT"/

chmod -R u=rwX,go=rX "$OUT"
[ -f "$OUT/index.html" ] || { echo "index.html missing; refusing to deploy" >&2; exit 1; }

eval "$SSH_CMD" "$HOST" "mkdir -p '$DEST'"
rsync -az --delete --exclude='.*' -e "$SSH_CMD" "$OUT"/ "$HOST:$DEST/"
echo "Deployed to https://${SLUG}.elwazir.org/"
