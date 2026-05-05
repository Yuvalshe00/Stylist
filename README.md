# AI Phone Stylist

Flutter prototype for an iPhone-first, cross-platform app that generates and guides users through home screen and lock screen styling.

## Current frozen scope

- Native Flutter onboarding
- Home discovery screen
- Local AI-generator prototype flow
- Swipe preference learning flow
- Build Mode step-by-step guide
- iPhone-style phone preview mockups

No Firebase, auth, marketplace, profile, payments, or premium features are active in this phase.

## Architecture

The app is intentionally split into only three top-level areas:

- `lib/core/` - models, mock data, app state, and service contracts
- `lib/features/` - Home, Generate/Swipe, Build Mode, and onboarding screens
- `lib/ui/` - shared visual components and theme primitives

The current generator is still mock-backed, but all generation goes through `AiDesignService.generateDesigns`, so a real AI service can replace the mock without rewriting the UI flow.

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

1. Polish the core generate/swipe/build UX.
2. Keep the mock AI service until the flow feels smooth.
3. Add local persistence only after the core loop is stable.
4. Add backend/real AI later, behind the existing service interface.
