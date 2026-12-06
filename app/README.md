# Proof — Flutter app

The Flutter implementation of [Proof](../README.md), a sourdough journal.

```bash
flutter pub get
flutter run -d chrome
```

Build the deployed web version from this directory:

```bash
flutter build web --release --base-href /proof/
```

Project structure:

- `lib/data/` — models and demo content
- `lib/router/` — go_router routes and transitions
- `lib/screens/` — twelve screens
- `lib/state/` — Riverpod state and formula math
- `lib/theme/` — palette, type, Material theme
- `lib/widgets/` — frame, cards, nav, illustrations
- `assets/fonts/` — Newsreader, DM Sans, DM Mono
- `qa/screens/` — captured 430 × 932 screenshots
- `tools/` — screenshot, icon, and showcase scripts
