#!/usr/bin/env bash
# Builds store/ (the Play Store copy) from the personal copy in the repo root.
# The personal copy has everything open. The store copy has the 3-day trial and the Full version unlock.
# Run after every change, then commit both. (The GitHub Action in .github/workflows does this automatically.)
set -e
cd "$(dirname "$0")"
mkdir -p store
sed 's/^var STORE_BUILD=false;/var STORE_BUILD=true;/' index.html > store/index.html
grep -q '^var STORE_BUILD=true;' store/index.html || { echo "STORE_BUILD flag not found"; exit 1; }
sed "s/'harmonica-tabs'/'harmonica-store'/; s/'harmonica-tabs-'/'harmonica-store-'/; s/startsWith('harmonica-tabs')/startsWith('harmonica-store')/" sw.js > store/sw.js
cp version.json icon-192.png icon-512.png store/
sed 's/"name": "Harmonica Coach"/"name": "Harmonica Coach"/; s/"short_name": "Harmonica"/"short_name": "Harmonica"/' manifest.webmanifest > store/manifest.webmanifest
cp privacy.html store/privacy.html
echo "store/ built"
