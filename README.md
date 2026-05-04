# AI Phone Stylist

Flutter prototype for an iPhone-first, cross-platform app that generates and guides users through home screen and lock screen styling.

## What is included

- Native Flutter onboarding
- Home discovery screen
- Local AI-generator prototype flow
- Swipe preference learning flow
- Build Mode step-by-step guide
- Community marketplace mock
- Profile, saved packs, and premium CTAs
- iPhone-style phone preview mockups

The current generator uses local sample data. The Base44 React code was treated as the product prototype and ported into Flutter UI/state instead of being copied directly.

## Run locally

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

For iPhone testing:

```bash
flutter run -d ios
```

You will need macOS + Xcode for the iOS simulator or iPhone deployment.

## Next engineering steps

1. Run `flutter create .` in this folder if platform folders are missing.
2. Connect real auth and persistence.
3. Replace local generator data with an AI backend.
4. Implement asset export/download for wallpapers and icon packs.
5. Add real sharing, premium purchases, and community feed backend.
