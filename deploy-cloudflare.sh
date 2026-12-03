#!/bin/sh
# Builds the site and deploys it to the Cloudflare Worker "stlukesmedilab".
#
# OpenNext bakes every .env* file into the Worker bundle, so .env.local is set
# aside during the build to keep secrets (OpenRouter, Cloudinary) out of it.
# Public build-time values are exported below instead; runtime secrets live in
# the Worker: npx wrangler secret put OPENROUTER_API_KEY
set -e
cd "$(dirname "$0")"
if [ -f .env.local ]; then
  NEXT_PUBLIC_CLOUDINARY_CLOUD_NAME=$(grep '^NEXT_PUBLIC_CLOUDINARY_CLOUD_NAME=' .env.local | cut -d= -f2- | tr -d '"')
  NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=$(grep '^NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=' .env.local | cut -d= -f2- | tr -d '"')
  export NEXT_PUBLIC_CLOUDINARY_CLOUD_NAME NEXT_PUBLIC_GOOGLE_MAPS_API_KEY
  mv .env.local .env.local.cf-hold
  trap 'mv .env.local.cf-hold .env.local' EXIT
fi
npx opennextjs-cloudflare build
npx opennextjs-cloudflare deploy
