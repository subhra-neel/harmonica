#!/usr/bin/env bash
# _personal/ is the source and your private copy (everything open), deployed privately on Vercel.
# This script builds the public Play Store copy into store/ (deployed publicly on Vercel),
# with the 3-day trial and Full version unlock.
# Run after every change (the GitHub Action does it automatically on push).
set -e
cd "$(dirname "$0")"
S=_personal
mkdir -p store/.well-known
sed 's/^var STORE_BUILD=false;/var STORE_BUILD=true;/' $S/index.html > store/index.html
grep -q '^var STORE_BUILD=true;' store/index.html || { echo "STORE_BUILD flag not found"; exit 1; }
sed "s/'harmonica-tabs-'/'harmonica-store-'/; s/startsWith('harmonica-tabs')/startsWith('harmonica-store')/" $S/sw.js > store/sw.js
cp $S/version.json $S/icon-192.png $S/icon-512.png $S/manifest.webmanifest $S/privacy.html store/
# Digital Asset Links for the Play app (put the SHA-256 from Play Console > Setup > App signing into store-assetlinks.json)
cp store-assetlinks.json store/.well-known/assetlinks.json
echo "store copy built in store/"
