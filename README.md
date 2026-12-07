# SAMIX & ILYA MOD

A visual-only iOS overlay demo for LiveContainer testing.

## Scope
- Floating UIKit panel with a purple/black theme.
- Home, Display, Layout, Settings and Presets sections.
- Toggles and sliders only change their own displayed state.
- No game interaction, memory access, aim assistance, automation, or gameplay modifications.

## Build
GitHub Actions builds an arm64 iOS dynamic library and uploads it as an artifact.
Open **Actions → Build visual demo dylib → Run workflow**.

The output is a development artifact for testing the visual overlay. It is not an App Store app.
