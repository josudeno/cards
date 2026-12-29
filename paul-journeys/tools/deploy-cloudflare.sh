#!/usr/bin/env bash
# Deploy the game to Cloudflare Pages.
#   CLOUDFLARE_API_TOKEN=… [CLOUDFLARE_ACCOUNT_ID=…] tools/deploy-cloudflare.sh [project-name] [branch]
# Copies only the files the game serves into a clean folder, then uploads them with wrangler.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
project="${1:-paul-journeys}"; branch="${2:-main}"
out="$(mktemp -d)"
cp -r "$here/index.html" "$here/style.css" "$here/js" "$here/vendor" "$out/"
mkdir -p "$out/assets" && cp "$here"/assets/*.glb "$here/assets/CREDITS.md" "$out/assets/"
cat > "$out/_headers" <<'H'
/assets/*
  Cache-Control: public, max-age=604800
/vendor/*
  Cache-Control: public, max-age=604800
/*.glb
  Content-Type: model/gltf-binary
H
npx --yes wrangler@4 pages project list >/dev/null 2>&1 || true
npx --yes wrangler@4 pages project create "$project" --production-branch main >/dev/null 2>&1 || true   # no-op if it exists
npx --yes wrangler@4 pages deploy "$out" --project-name "$project" --branch "$branch" --commit-dirty=true
