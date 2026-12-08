#!/usr/bin/env bash
# _personal/ is the source and your private copy (everything open). It is deployed privately on Vercel.
# This script builds the public Play Store copy into the repo root (served by GitHub Pages),
# with the 3-day trial and Full version unlock. GitHub Pages (Jekyll) never publishes folders starting with "_".
set -e
cd "$(dirname "$0")"
S=_personal
sed 's/^var STORE_BUILD=false;/var STORE_BUILD=true;/' $S/index.html > index.html
grep -q '^var STORE_BUILD=true;' index.html || { echo "STORE_BUILD flag not found"; exit 1; }
sed "s/'harmonica-tabs-'/'harmonica-store-'/; s/startsWith('harmonica-tabs')/startsWith('harmonica-store')/" $S/sw.js > sw.js
cp $S/version.json $S/icon-192.png $S/icon-512.png $S/manifest.webmanifest $S/privacy.html .
echo "store copy built in repo root"
