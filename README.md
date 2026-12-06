# Proof

**Good bread, remembered.**

Proof is a sourdough journal for people who bake by feel. It keeps the starter, the formula, the schedule, and the small lessons from every loaf in one quiet place.

[**Open the live prototype →**](https://tanimowoobaloluwadavid.github.io/proof/)

![Proof showcase](docs/screenshots/showcase.png)

---

## Why Proof exists

Most baking apps are recipe boxes. Sourdough is not a recipe; it is a relationship with a living starter, a room temperature, a flour, and a day that keeps moving.

Proof is built around the actual rhythm of a bake:

- **Notice** what the starter is doing before you commit to a loaf.
- **Shape** a formula around the flour you have and the bread you want.
- **Follow** a timeline that bends with the dough instead of shouting at you.
- **Remember** what worked, what did not, and how the next loaf should change.

The product is intentionally small. One starter. One loaf at a time. No social feed, no gamified streaks, no account required.

## What is inside

| Screen | What it does |
| --- | --- |
| **Welcome** | Sets the tone: warm, editorial, unhurried. |
| **Today** | Starter status, the day’s plan, the active bake, and one good read. |
| **Starter** | Health, hydration, temperature, feeding history, and a one-tap feed action. |
| **Formula** | A live baker’s-percentage calculator with hydration, whole grain, salt, and levain controls. |
| **Timeline** | An eight-step bake schedule that can be advanced step by step. |
| **Bake** | A live timer, the current instruction, quick stats, and the next step. |
| **Log** | Crumb, crust, and flavour ratings, baker’s notes, and a “bake again” flag. |
| **Journal** | A filterable ledger of every loaf with scores, hydration, and notes. |
| **Recap** | The full story of a bake: score, crumb, timeline, and the note for next time. |
| **Learn** | Five short field notes on starter, shaping, crust, slow dough, and the quiet bake. |
| **Pantry** | Flour inventory, protein levels, remaining bags, and a shopping list. |
| **You** | The baker’s ledger, kitchen preferences, and a personal baking signature. |

### A few details worth noticing

- **The starter jar** is drawn with a custom painter, including the dome, bubbles, cloth lid, and a handwritten label.
- **Every loaf** has its own illustrated crumb and scoring pattern, seeded from its journal entry.
- **The formula is real.** Moving a slider recomputes the ingredient list, including the water inside the levain.
- **The timeline is interactive.** Steps can be tapped or advanced, and the live bake screen follows the same state.
- **The journal is writable.** Logging a bake adds it to the ledger and opens its recap.
- **The shelf is interactive.** Shopping-list items can be checked off.

## Design direction

Proof uses a **bakery ledger** visual system: flour-white paper, ink, crust terracotta, proof-teal, butter, and sage. The type pairing is editorial but practical:

- **Newsreader** for the voice: headlines, scores, and the baker’s notes.
- **DM Sans** for the interface: clear, compact, and quiet.
- **DM Mono** for the ledger: times, percentages, weights, and labels.

The layout is mobile-first with a 520px reading frame. On wider screens the app sits inside a dark kitchen context with a vertical field-note label, so the same interface reads as a deliberate object rather than a stretched website.

More detail: [Design system](docs/DESIGN_SYSTEM.md) · [Product brief](docs/Proof_PRD.md)

## Screens

| | | |
| --- | --- | --- |
| ![Today](docs/screenshots/today.png) | ![Starter](docs/screenshots/starter.png) | ![Formula](docs/screenshots/formula.png) |
| **Today** | **Starter** | **Formula** |
| ![Timeline](docs/screenshots/timeline.png) | ![Bake](docs/screenshots/bake.png) | ![Log](docs/screenshots/log.png) |
| **Timeline** | **Live bake** | **Log a bake** |
| ![Journal](docs/screenshots/journal.png) | ![Recap](docs/screenshots/recap.png) | ![Learn](docs/screenshots/learn.png) |
| **Journal** | **Recap** | **Learn** |
| ![Pantry](docs/screenshots/pantry.png) | ![You](docs/screenshots/you.png) | ![Welcome](docs/screenshots/welcome.png) |
| **Pantry** | **You** | **Welcome** |

## Tech

- **Flutter** (Dart 3.13) with Material 3 foundations and a custom visual system.
- **Riverpod** for starter, formula, journal, and pantry state.
- **go_router** for twelve routes with a soft fade/slide transition.
- **Local fonts** — no runtime font fetching, no network dependency for typography.
- **Custom painters** for the starter jar, bread portraits, crumb slices, article glyphs, grain, and progress rings.
- **No backend.** The prototype uses in-memory fixtures so the full product loop can be explored without setup.

### Project layout

```text
proof/
├── app/
│   ├── lib/
│   │   ├── data/          # models and fixtures
│   │   ├── router/        # go_router configuration
│   │   ├── screens/       # twelve screens
│   │   ├── state/         # Riverpod providers and formula math
│   │   ├── theme/         # palette, type scale, Material theme
│   │   ├── widgets/       # frame, cards, nav, illustrations
│   │   └── main.dart
│   ├── assets/fonts/      # Newsreader, DM Sans, DM Mono
│   ├── qa/screens/        # captured screenshots
│   └── tools/             # screenshot, icon, and showcase scripts
├── docs/
│   ├── Proof_PRD.md
│   ├── DESIGN_SYSTEM.md
│   ├── assets/
│   └── screenshots/
└── README.md
```

## Run it

```bash
cd app
flutter pub get
flutter run -d chrome
```

To build the deployed web version:

```bash
flutter build web --release --base-href /proof/
```

## Regenerate screenshots

The screenshot script uses `puppeteer-core` and a local Chrome install.

```bash
# from app/
python -m http.server 8061 --directory build/serve
# in another terminal
cd tools
npm install
node screenshot.js
```

The app should be served at `http://localhost:8061/proof/`. The capture viewport is 430 × 932 at 2× scale.

## Status

This is a **designed, working Flutter prototype**, not a shipped product. The core loop is interactive, but data is not yet persisted between sessions.

The next engineering milestones are:

1. Local persistence with Drift or SQLite.
2. Real feed and bake reminders.
3. Camera capture for the bake log.
4. Exportable recipe cards and journal entries.
5. Accessibility pass with screen-reader labels, larger text support, and reduced-motion handling.
6. Optional sync for people who bake across more than one device.

## Credits

Typefaces are licensed under the SIL Open Font License:

- [Newsreader](https://fonts.google.com/specimen/Newsreader) — Production Type
- [DM Sans](https://fonts.google.com/specimen/DM+Sans) — Colophon Foundry
- [DM Mono](https://fonts.google.com/specimen/DM+Mono) — Colophon Foundry

The illustrations, app icon, and interface are original work for this project.

## License

MIT. See [LICENSE](LICENSE).
