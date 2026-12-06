# Proof — Design System

**Direction:** Bakery ledger  
**Feeling:** warm, precise, unhurried, a little tactile  
**Avoid:** cute mascots, generic wellness gradients, recipe-app clutter, productivity guilt

---

## 1. The idea

Proof should feel like a notebook that happens to be very good at math.

The interface borrows from three places:

1. **A baker’s paper ledger** — mono labels, ruled lines, dates, weights, and a slightly floury background.
2. **A small-press food magazine** — large serif headlines, generous margins, italic asides, and editorial pacing.
3. **A well-made kitchen tool** — clear controls, honest states, and no decoration that gets in the way of the next step.

The result is a product that feels calm at 6 a.m. and legible at 11 p.m.

## 2. Color

| Token | Hex | Use |
| --- | --- | --- |
| `flour` | `#F2EBDD` | App background, paper warmth |
| `flourDeep` | `#E8DECC` | Inset panels, image wells, tracks |
| `paper` | `#FFFDF7` | Cards, sheets, primary surfaces |
| `ink` | `#1E1C18` | Primary text, dark buttons |
| `inkSoft` | `#423D34` | Body copy |
| `muted` | `#7B7162` | Secondary copy, labels |
| `line` | `#DED2BF` | Borders, dividers |
| `lineStrong` | `#C8B89F` | Empty states, disabled marks |
| `crust` | `#A4512F` | Primary accent, scores, active states |
| `crustDeep` | `#7D3B23` | Dark accent text, notes |
| `crustSoft` | `#F1D9CB` | Accent surfaces |
| `proof` | `#2F5D63` | Secondary accent, starter, success |
| `proofDeep` | `#1F4146` | Dark editorial panels |
| `proofSoft` | `#DDEBEA` | Starter surfaces |
| `butter` | `#E8B85C` | Warm highlight, icon background |
| `butterSoft` | `#F7EBCF` | Warm inset surfaces |
| `sage` | `#7A8B63` | Flour/ingredient accent |
| `sageSoft` | `#E4E9DA` | Sage surfaces |
| `night` | `#1F2729` | Desktop context, backdrop |

### Rules

- The page is **flour**, not white. Cards are **paper**, not pure white.
- Use **crust** for the thing you should notice. Use **proof** for the thing that is alive and healthy.
- Never use both accents at the same visual weight in one card. Pick a lead.
- Borders are warm and low-contrast. Shadows are tinted with ink, never gray-blue.
- Do not place body text in `muted` at small sizes on `flour` without checking contrast.

## 3. Typography

### Families

| Family | Role | Notes |
| --- | --- | --- |
| **Newsreader** | Display and editorial | Variable serif. Headlines, scores, quotes, numbers with personality. |
| **DM Sans** | Interface and body | Variable sans. Buttons, labels, descriptions, controls. |
| **DM Mono** | Ledger and metadata | Dates, weights, percentages, eyebrow labels, small caps. |

All three are bundled locally. No runtime font download.

### Scale

| Role | Size | Weight | Notes |
| --- | --- | --- | --- |
| Welcome display | 52 | 400–500 | Tight leading, -2 tracking, italic accent line |
| Screen title | 38 | 500 | Tight leading, -0.9 tracking |
| Section title | 29–32 | 500 | Editorial moment |
| Card title | 20–25 | 500 | Keep to two lines max |
| Body | 13–15 | 400 | 1.45–1.5 line height |
| Small body | 10.5–12 | 400 | Secondary detail |
| Eyebrow | 8–10 | 500 mono | Uppercase, 1.1–1.6 tracking |
| Stat | 27–66 | 400–500 | Newsreader, tight leading |

### Rules

- Headlines may be large; body copy must stay readable.
- Use italic Newsreader for a point of view: a baker’s note, a signature, a quote.
- Use mono for anything that behaves like data: times, grams, percentages, issue numbers.
- Avoid all-caps in Newsreader. All-caps belongs to mono labels.
- Do not use more than three type sizes in a single card.

## 4. Spacing

Use a 4-point base with a practical rhythm:

| Token | Value | Use |
| --- | --- | --- |
| `xs` | 4 | Icon-to-label |
| `sm` | 8 | Tight stacks |
| `md` | 12 | Card internals |
| `lg` | 16 | Standard card padding |
| `xl` | 20–24 | Screen gutters |
| `2xl` | 28–32 | Section separation |
| `3xl` | 40–48 | Editorial breathing room |

Screen horizontal padding is **20–24px**. Cards use **16–18px**. The frame max width is **520px**.

## 5. Shape and elevation

- Cards: **22px** radius.
- Buttons: **17–18px** radius.
- Small tiles: **12–15px** radius.
- Pills: fully rounded.
- Borders: 1px, warm line color.
- Shadow: `ink` at 4.5% alpha, 18px blur, 8px y-offset.
- Avoid heavy drop shadows. The design should feel pressed, not floating.

## 6. Components

### Proof card

The primary container. Paper surface, 1px warm border, 22px radius, subtle ink shadow.

Use cards for:
- grouped information;
- a single interactive destination;
- editorial modules;
- forms.

Do not nest cards more than one level deep.

### Section label

Mono, uppercase, wide tracking, with an optional right-aligned action in crust. This is the main way to divide a long screen without heavy rules.

### Pill

Small mono capsule for state, category, or a single fact. Use sparingly. A pill should answer a question, not decorate.

### Primary button

Full-width, 54px tall, ink or proof background, paper text, arrow icon. One primary action per screen region.

### Ghost button

Outlined, 52px tall, used for secondary navigation or the alternate path.

### Icon square

40–44px rounded square with a line icon. Used for back, add, share, settings. It should feel like a physical key, not a floating circle.

### Stat block

A large serif value over a mono label. Always left, center, or right aligned as a group; never mixed within one row.

### Progress ring

Used for bake progress and starter health. 5–11px stroke, rounded caps, warm track. The center is for a number or a short label, never a paragraph.

### Rating dots

Five 30px circles. Filled with crust and a check when selected. Tap target is the whole circle. Used for crumb, crust, and flavour.

### Timeline step

A dot-and-line column with a content block. Done steps are proof-teal. The active step gets a paper card and crust border. Upcoming steps are quiet.

## 7. Illustration

All illustrations are drawn with Flutter `CustomPainter`; there are no stock images.

### Starter jar

- Glass body with a soft paper-to-teal gradient.
- Warm starter fill with a domed top.
- Bubbles seeded deterministically.
- Paper label with the starter name and hydration.
- Cloth lid and crust band.
- A single highlight line to suggest glass.

### Bread portrait

- A boule silhouette with a crust gradient.
- Three flour scores.
- Optional seed marks.
- Optional cut-face crumb.
- Deterministic variation by `seed`, so each journal entry looks like its own loaf.

### Crumb slice

- Butter crumb interior.
- Crust ring.
- 24 irregular holes, seeded per bake.
- Used for the score panel and recap.

### Article glyph

- Abstract editorial mark in the article’s accent color.
- Three variants: arc and line, a rising curve, and a row of marks.
- Never use a literal icon when a glyph can carry the section’s mood.

### Grain

A very low-opacity dot and fibre texture over the page. It should be felt, not seen. Never place it above interactive content without `IgnorePointer`.

## 8. Motion

- Route transitions: 260ms fade + 12px slide, ease-out cubic.
- Component state: 160–180ms.
- Welcome jar: 700ms scale-in from 0.94 to 1, ease-out back.
- No looping animation in the default experience.
- The live timer updates once per second; everything else stays still.

Motion should make the interface feel responsive, not busy.

## 9. Voice

### Sounds like

- “The kitchen is cool, the starter is awake, and there is bread to be made.”
- “A loose schedule for a cool kitchen. Let the dough tell you when.”
- “The loaf is already a fact. The notes are how the next one gets better.”
- “Wait. The crumb is still setting.”

### Does not sound like

- “Crush your baking goals!”
- “You’re on a 12-day streak!”
- “Unlock the secret to perfect bread.”
- “Oops! Something went wrong.”

### Rules

- Prefer verbs and specifics over encouragement.
- Use “baker” and “loaf”, not “user” and “item”.
- A warning should say what to do next.
- Humor is dry and rare. Warmth is constant.

## 10. Accessibility

The prototype is designed with accessibility in mind but has not had a formal audit.

Current intentions:

- Text contrast: body text uses ink-soft on paper/flour; muted is reserved for secondary metadata.
- Tap targets: primary controls are at least 44px; rating dots are 30px with generous row spacing.
- Color is never the only signal: done steps use a check, active steps use a play icon and a card border.
- Type scale is large enough for a phone at arm’s length.
- The live timer is textual, not purely graphical.

Next steps:

- Add semantic labels to custom-painted illustrations.
- Test with iOS and Android screen readers.
- Support text scaling to 1.3× without clipping.
- Respect `MediaQuery.disableAnimations`.
- Increase contrast on `muted` metadata where it falls below WCAG AA.
- Add a reduced-motion route transition.

## 11. Do and don’t

### Do

- Let one idea own each screen.
- Use a serif headline and a mono label together.
- Give the starter and the loaf room to breathe.
- Keep numbers precise and labels quiet.
- Use a single accent per card.
- Write like a baker, not a marketer.

### Don’t

- Add a dashboard of eight equal cards.
- Use pure white behind a serif headline.
- Put a gradient on every surface.
- Use an icon where a custom glyph would be better.
- Add a streak, badge, or confetti.
- Use a second accent to “balance” the first.
- Let the schedule imply that the dough is late.

## 12. File map

| Concern | File |
| --- | --- |
| Palette, type helpers, Material theme | `app/lib/theme/app_theme.dart` |
| Frame, page, header, cards, buttons, nav | `app/lib/widgets/ui.dart` |
| Starter jar, bread, crumb, glyph, grain | `app/lib/widgets/illustrations.dart` |
| Brand mark | `app/lib/widgets/brand_mark.dart` |
| Fixtures and copy | `app/lib/data/fixtures.dart` |
| State and formula math | `app/lib/state/app_state.dart` |
| App icon and showcase generation | `app/tools/` |
