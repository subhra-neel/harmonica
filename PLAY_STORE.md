# Releasing Harmonica Coach on Google Play

Analogy: the website on GitHub Pages is the shop's kitchen. The Play Store app is a shop-front window (a Trusted Web Activity) that shows that kitchen full screen, with Google Play's cash counter attached.

## Model
- Free to download. 3 days with everything open.
- After 3 days, free: Beginner and Elementary lessons (Play, Play & wait, Perform), Free play, Settings.
- Locked behind one in-app purchase (`full_version`): Intermediate/Advanced/Master lessons, song import (MIDI, MusicXML, chord sheets, recordings), save/print/download/copy, note fixing, key matching and suggestion, Focus mode, replay and report, bend practice, tanpura.
- Code: search `PRO_SKU` in index.html.

## Hands-on steps
1. **Play Console**: create the app as **Free** (not Paid). Add a payments profile (Setup > Payments profile).
2. **In-app product**: Monetize > Products > In-app products > Create. Product ID: `full_version` (must match `PRO_SKU`). Set the price, activate it.
3. **Build the Android wrapper** on your laptop (needs Node.js and JDK 17):
   ```
   npm i -g @bubblewrap/cli
   bubblewrap init --manifest https://subhra-neel.github.io/harmonica/store/manifest.webmanifest
   ```
   - Package name e.g. `io.github.subhraneel.harmonica`.
   - When asked, enable **Play Billing** (adds the `PlayBilling` feature to twa-manifest.json).
   - Then `bubblewrap build` produces `app-release-bundle.aab`. Back up the keystore and passwords.
4. **Digital Asset Links** (removes the browser address bar): `bubblewrap fingerprint` or copy the SHA-256 from Play Console > Setup > App signing, and publish `/.well-known/assetlinks.json`. GitHub Pages project sites cannot serve `/.well-known` at the domain root, so either use a `subhra-neel.github.io` user-site repo for that file or a custom domain.
5. **Store listing**: privacy policy URL `https://subhra-neel.github.io/harmonica/privacy.html`; Data safety: no data collected; microphone used on device only.
6. **Closed test**: 12+ testers for 14 days (new personal accounts). Add testers as license testers (Setup > License testing) so they can try the purchase without being charged.
7. Promote to Production.

## Notes
- Purchases must be acknowledged within 3 days or Google refunds them. Test this in the closed test; if refunds appear, add server-side acknowledgement with the Google Play Developer API.
- Trial start and unlock are stored on the device. "Restore purchase" (Settings) re-checks Google Play after a reinstall.
- Two copies: the repo root is the personal copy (everything open, no trial, no paywall, no passphrase). store/ is the Play Store copy, built by make-store.sh (or the GitHub Action) with the trial and Full version unlock. Point Bubblewrap at https://subhra-neel.github.io/harmonica/store/manifest.webmanifest and use https://subhra-neel.github.io/harmonica/store/privacy.html as the privacy policy URL.
