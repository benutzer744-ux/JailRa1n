# JailRa1n 3.0 — UI & Diagnostics Beta

SwiftUI app for device diagnostics and a future jailbreak-engine interface.
This project does **not** include an exploit, an integrated jailbreak engine, or a bootstrap installer. The jailbreak action remains disabled.

## Preserved from JailRa1n 2.3
- Languages: German, English, Spanish (persistent selection)
- Accent colors: neon green (default), blue, purple, red, pink (persistent selection)
- Black background, animated live terminal, device checks, settings and diagnostics
- iPhone X model identifiers and iOS 16.7.15 / 16.7.16 target-profile detection

## Build
GitHub Actions workflow `.github/workflows/build.yml` builds an unsigned iOS app and packages `JailRa1n.ipa`. The IPA is **not guaranteed installable** through TrollStore without appropriate signing and entitlement validation. A successful build does not prove device compatibility or jailbreak functionality.

## Status
This beta updates the UI version to 3.0 while preserving existing behavior. The Dopamine build workflow produces separate upstream Dopamine packages; it does not integrate Dopamine into JailRa1n. Engine integration and device testing remain pending.
