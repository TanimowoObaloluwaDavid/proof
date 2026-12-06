<div align="center">

<img src="docs/assets/brand-mark.png" width="76" height="76" alt="Proof brand mark">

# Proof

### Good bread, remembered.

A sourdough journal for people who bake by feel.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/state-Riverpod%203-2F5D63?style=flat-square)](https://riverpod.dev)
[![go_router](https://img.shields.io/badge/navigation-go__router%2018-1E1C18?style=flat-square)](https://pub.dev/packages/go_router)
[![Status](https://img.shields.io/badge/status-interactive%20prototype-E8B85C?style=flat-square&labelColor=1E1C18)](#status)
[![License](https://img.shields.io/badge/license-MIT-A4512F?style=flat-square)](LICENSE)

[Live prototype](https://tanimowoobaloluwadavid.github.io/proof/) · [Product PRD](docs/Proof_PRD.md) · [Design system](docs/DESIGN_SYSTEM.md) · [Flutter app](app/)

</div>

<p align="center">
  <img src="docs/screenshots/showcase.png" alt="Proof screens: today, starter, formula, and journal" width="100%">
</p>

<p align="center"><sub>Today · Starter · Formula · Journal</sub></p>

## The short version

Most baking apps ask, **“What should I bake?”**  
Proof asks, **“What happened last time, and what should I change?”**

Proof is a sourdough journal for home bakers who already bake by feel. It keeps the starter, the formula, the schedule, and the small lessons from every loaf in one quiet place. It is built around one belief:

> **Bread is a record of a day.**

There is no recipe feed, no social graph, and no productivity guilt. One starter. One loaf at a time. A notebook that happens to be very good at math.

## Why it is different

| Conventional baking app | Proof |
|---|---|
| Starts with a recipe | Starts with the starter and the day |
| Treats timers as commands | Treats the schedule as a guide |
| Scores bread as a badge | Keeps scores as memory |
| Fills the screen with a content feed | Offers five short, practical field notes |
| Uses generic food photography | Draws every loaf, crumb, and starter jar |
| Wants an account before it is useful | Opens straight into the day |

The product is designed for the actual rhythm of sourdough: feeding a living starter, mixing by feel, waiting longer than planned, and trying to remember why Tuesday’s loaf was better than Sunday’s.

## What is in the prototype

| | |
|---|---|
| **Starter log** | Health, hydration, kitchen temperature, feed history, and a one-tap feed action. |
| **Formula calculator** | Live baker’s percentages for hydration, whole grain, salt, and levain. |
| **Bake timeline** | An eight-step schedule with done, active, and upcoming states. |
| **Live bake mode** | A countdown ring, pause/resume, quick stats, and the next instruction. |
| **Bake journal** | Ratings for crumb, crust, and flavour, plus what worked and what to change. |
| **Recap** | The score, the numbers, the note, and the shape of the day. |
| **Field notes** | Short pieces on starter, shaping, crust, slow dough, and the quiet bake. |
| **Pantry** | Flour inventory, protein levels, remaining bags, and a checkable shopping list. |
| **Baker profile** | A personal ledger, kitchen preferences, and an editable baking signature. |

The twelve-screen flow is fully interactive. Formula sliders recompute real weights, timeline steps can be advanced, the live timer pauses and resumes, logging a bake adds it to the journal and opens its recap, and pantry items can be checked off.

## The twelve-screen journey

| # | Screen | Route | What it does |
|---:|---|---|---|
| 01 | Welcome | `/` | Sets the tone and introduces the starter, formula, and journal. |
| 02 | Today | `/today` | Shows starter status, today’s plan, the active bake, and one good read. |
| 03 | Starter | `/starter` | Makes the living starter legible: health, feed history, and next feed. |
| 04 | Formula | `/formula` | Turns a bread idea into a live ingredient list and baker’s percentages. |
| 05 | Timeline | `/timeline` | Lays out the bake day in eight flexible steps. |
| 06 | Live bake | `/bake` | Gives one step, one timer, and the next useful instruction. |
| 07 | Log | `/log` | Captures the result while it is still on the bench. |
| 08 | Journal | `/journal` | Keeps every loaf, filterable and scored. |
| 09 | Recap | `/recap` | Turns a bake into a lesson for the next one. |
| 10 | Learn | `/learn` | Holds five short field notes for the curious baker. |
| 11 | Pantry | `/pantry` | Tracks flour, supplies, and the next shopping list. |
| 12 | You | `/you` | Holds the baker’s ledger, preferences, and signature. |

## Design direction

**Bakery ledger.** Flour-white paper, ink, crust terracotta, proof teal, butter, and sage. The interface borrows from a baker’s paper notebook and a small-press food magazine, then keeps the controls as clear as a well-made kitchen tool.

| Token | Value | Role |
|---|---|---|
| Flour | `#F2EBDD` | App background and paper warmth |
| Paper | `#FFFDF7` | Cards, sheets, and primary surfaces |
| Ink | `#1E1C18` | Type, dark buttons, line art |
| Crust | `#A4512F` | Primary accent, scores, active states |
| Proof | `#2F5D63` | Starter health, trust, secondary action |
| Butter | `#E8B85C` | Warm highlight and icon background |
| Sage | `#7A8B63` | Flour and ingredient accents |

| Typeface | Role |
|---|---|
| **Newsreader** | Display: headlines, scores, quotes, baker’s notes |
| **DM Sans** | UI and body: labels, descriptions, controls |
| **DM Mono** | Data: dates, weights, percentages, times |

Every object portrait, starter jar, crumb slice, article glyph, and grain texture is a custom Flutter painter. There is no stock photography and no runtime font fetching.

The full palette, type scale, spacing, components, motion, and accessibility intentions are documented in [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md).

## Screens

| Welcome | Today | Starter |
|---|---|---|
| ![Welcome](docs/screenshots/welcome.png) | ![Today](docs/screenshots/today.png) | ![Starter](docs/screenshots/starter.png) |

| Formula | Timeline | Live bake |
|---|---|---|
| ![Formula](docs/screenshots/formula.png) | ![Timeline](docs/screenshots/timeline.png) | ![Live bake](docs/screenshots/bake.png) |

| Log | Journal | Recap |
|---|---|---|
| ![Log](docs/screenshots/log.png) | ![Journal](docs/screenshots/journal.png) | ![Recap](docs/screenshots/recap.png) |

| Learn | Pantry | You |
|---|---|---|
| ![Learn](docs/screenshots/learn.png) | ![Pantry](docs/screenshots/pantry.png) | ![You](docs/screenshots/you.png) |

## Product context

- **Category:** Home baking journal and sourdough companion.
- **Audience:** People who bake one or two loaves a week and already have a starter.
- **Core loop:** Notice the starter → shape a formula → follow the day → log the loaf → remember what changed.
- **Product stance:** No ads, no social feed, no account required for the core notebook.
- **Prototype scope:** Twelve screens, local fixtures, in-memory state, and custom illustrations.
- **Open question:** Whether the product should stay a private notebook or add optional sharing and export.

The full product definition — research framing, personas, jobs to be done, screen specs, formula math, data model, metrics, risks, and roadmap — lives in [docs/Proof_PRD.md](docs/Proof_PRD.md).

## Repository map

```text
proof/
├── app/                     Flutter application
│   ├── lib/
│   │   ├── data/            Models and demo fixtures
│   │   ├── router/          go_router routes and transitions
│   │   ├── screens/         Twelve product screens
│   │   ├── state/           Riverpod providers and formula math
│   │   ├── theme/           Palette, type scale, Material theme
│   │   └── widgets/         Frame, cards, navigation, custom painters
│   ├── assets/fonts/        Newsreader, DM Sans, DM Mono
│   ├── qa/screens/          Generated 430 × 932 captures
│   ├── test/                Widget and formula tests
│   └── tools/               Screenshot, icon, and showcase scripts
├── docs/
│   ├── Proof_PRD.md         Product source of truth
│   ├── DESIGN_SYSTEM.md     Visual system and component rules
│   ├── assets/              Brand mark and app icon
│   └── screenshots/         README-ready captures and showcase
├── LICENSE
└── README.md
```

## Run it

```bash
cd app
flutter pub get
flutter run -d chrome
```

Build the release web artifact:

```bash
cd app
flutter build web --release --base-href /proof/
```

Run the checks:

```bash
cd app
flutter analyze
flutter test
```

The build writes to `app/build/web`. The live site is published from the `gh-pages` branch and opens at [tanimowoobaloluwadavid.github.io/proof](https://tanimowoobaloluwadavid.github.io/proof/).

## Regenerate the QA captures

Start a local server for the built web app:

```bash
cd app
python -m http.server 8061 --directory build/serve
```

In a second terminal:

```bash
cd app/tools
npm install
node screenshot.js
```

The script uses a local Chrome install and captures at `430 × 932`, device scale factor `2`. Set `CHROME_PATH` if Chrome lives somewhere other than the default Windows path.

## Quality gates

```bash
cd app
flutter analyze
flutter test
flutter build web --release --base-href /proof/
```

`flutter analyze` passes with no issues. The test suite covers the app shell and the formula math. The web release build completes successfully.

## Status

**Working prototype, not a production service.**

The Flutter app uses local fixtures, in-memory state, and custom painters. The following are intentionally not wired:

- accounts, sync, or a backend;
- persistence between sessions;
- push or local notifications;
- camera capture and photo storage;
- shareable image or PDF export;
- localization;
- a formal accessibility audit;
- real-device QA on iOS and Android.

The prototype exists to test the product thesis and the feel of the daily loop, not to pretend a service exists.

## Production direction

The intended next stack is Flutter + Riverpod + go_router on the client, with local persistence added through Drift or SQLite. The next milestones are feed and bake reminders, camera capture, an exportable bake card, and an accessibility pass with screen-reader labels, larger-text support, and reduced-motion handling. Optional encrypted sync would come later, only if the private-notebook promise can be preserved.

The core notebook should remain useful without an account. If Proof ever adds a paid layer, it should be for export, sync, or shared household notebooks — never for the safety or clarity of the next step.

## Documentation

- [Product Requirements Document](docs/Proof_PRD.md)
- [Visual Design System](docs/DESIGN_SYSTEM.md)
- [Flutter app notes](app/README.md)
- [Showcase image](docs/screenshots/showcase.png)

## License

MIT. The bundled fonts retain their own licenses: Newsreader, DM Sans, and DM Mono are open-source typefaces under the SIL Open Font License.

---

<p align="center"><em>Good bread, remembered.</em></p>
