# Proof — Product Brief

**Version:** 0.1  
**Status:** Working Flutter prototype  
**Owner:** Tanimowo Obaloluwa David  
**Last updated:** December 2026

---

## 1. Product summary

Proof is a sourdough journal for home bakers who already bake by feel and want a quieter way to remember what happened. It combines a starter log, a live formula calculator, a flexible bake timeline, a bake journal, short field notes, and a pantry shelf.

The product is deliberately not a recipe marketplace or a social network. It is a personal notebook with a point of view: bread is a record of a day, not a content asset.

**One-line promise:** Good bread, remembered.

## 2. The problem

Sourdough bakers juggle four kinds of information that rarely live together:

1. **The starter.** When it was fed, how it rose, how warm the kitchen was, how it smelled.
2. **The formula.** Hydration, whole grain, salt, levain, and the actual weights for today’s flour.
3. **The schedule.** Feeding, autolyse, bulk, folds, shaping, cold proof, bake, cool.
4. **The result.** Crumb, crust, flavour, what changed, and whether to repeat it.

Most tools optimize one slice of this. Recipes are static. Notes apps have no formula math. Timers do not remember the bake. Spreadsheets work, but they feel like work.

The result is a familiar failure mode: the loaf is excellent, and nobody knows exactly why.

## 3. Who it is for

### Primary: the regular home baker

- Bakes one or two loaves a week.
- Has a starter with a name.
- Uses a scale and a Dutch oven.
- Keeps mental notes and occasionally writes them down.
- Wants to improve without turning baking into a second job.

### Secondary: the curious beginner

- Has made a few loaves and wants to understand the variables.
- Needs the formula and schedule to be legible, not overwhelming.
- Benefits from short, practical field notes rather than a 4,000-word guide.

### Not the target

- Commercial bakeries with production planning needs.
- People looking for a recipe feed or a social audience.
- Anyone who wants a fully automated bread machine workflow.

## 4. Jobs to be done

| Job | Proof’s answer |
| --- | --- |
| “Is my starter ready?” | Starter health card with last feed, temperature, and a plain-language read. |
| “What are the weights for this loaf?” | Live baker’s-percentage formula with white/whole-grain split. |
| “What do I do next?” | A timeline that shows done, current, and upcoming steps. |
| “How long has this been fermenting?” | A live bake timer tied to the current step. |
| “Was this loaf any good?” | Ratings for crumb, crust, and flavour plus a written note. |
| “What should I repeat?” | A journal and recap view with a “would bake again” flag. |
| “What do I need from the shop?” | Pantry inventory and a checkable shopping list. |
| “How do I get better?” | Five short field notes on the variables that matter. |

## 5. Product principles

1. **The dough is the source of truth.** Time is a guide, not a command. Every schedule is described as flexible.
2. **One loaf at a time.** The interface should never make a single bake feel like a backlog.
3. **Show the signal, hide the spreadsheet.** Numbers are present, but the first read is always human.
4. **Warm, not cute.** The voice is calm and specific. No mascots, no exclamation marks, no productivity guilt.
5. **Remembering is the feature.** Every screen should make the next bake a little more informed.

## 6. Scope of the prototype

### Included

- Twelve screens: Welcome, Today, Starter, Formula, Timeline, Live Bake, Log, Journal, Recap, Learn, Pantry, You.
- Working in-memory state for:
  - active bake step and timeline advancement;
  - formula sliders and ingredient math;
  - starter feed action and feed count;
  - journal entries and filters;
  - bake logging with ratings and notes;
  - shopping-list checkboxes;
  - kitchen preference toggles.
- Custom illustration system: starter jar, bread portraits, crumb slices, article glyphs, grain texture.
- Responsive frame for mobile and desktop web.
- Lightweight transitions between routes.

### Not included

- Accounts, sync, or a backend.
- Persistent local storage across reloads.
- Push or local notifications.
- Camera or photo storage.
- Real weather, temperature, or smart-oven integrations.
- Shareable image export.
- Localization.

## 7. Core flows

### Flow A — Start the day

1. Land on **Today**.
2. See the starter card and next feed.
3. Open **Starter** to read health and feed history.
4. Tap **Feed** to log a feed.
5. Return to Today and open the active bake.

### Flow B — Build a formula

1. Open **Formula** from Today, Starter, or Recap.
2. Choose Country, Rye, or Olive.
3. Adjust hydration, whole grain, salt, and levain.
4. Watch the ingredient list update.
5. Tap **Use this formula** to open the timeline.

### Flow C — Follow a bake

1. Open **Timeline**.
2. See completed, active, and upcoming steps.
3. Tap **Start next step** or tap any step.
4. Open **Bake** for the live timer.
5. Pause, resume, add a note, or finish the step.
6. Advance through the bake.

### Flow D — Log the result

1. Open **Log** from the timeline, journal, or header action.
2. Rate crumb, crust, and flavour.
3. Add what worked and what to change.
4. Toggle “bake this again”.
5. Save to the journal.
6. Land on the new **Recap**.

### Flow E — Learn and restock

1. Open **Learn** and read a field note in the bottom sheet.
2. Open **Pantry** from You.
3. Review flour levels and check off shopping items.
4. Return to Today for the next bake.

## 8. Screen specifications

### 8.1 Welcome

**Purpose:** Set the product’s tone and get out of the way.

- Brand mark, wordmark, and issue number.
- Large editorial headline: “Good bread, remembered.”
- Subtitle explaining the starter / formula / loaf promise.
- Hero starter jar with floating facts: starter age, hydration, kitchen temperature.
- Primary CTA: Open today’s bake.
- Secondary CTA: Read the method.
- Footer: “No accounts · No streaks · Just bread.”

### 8.2 Today

**Purpose:** A single calm answer to “what is happening today?”

- Date and greeting.
- Starter card: name, ready state, last peak, temperature, health bar.
- Today’s plan: feed, mix, bake with done/active/upcoming states.
- Active bake card: bread portrait, progress ring, current phase, next fold.
- Ledger stats: bakes, average score, personal best.
- One good read.

### 8.3 Starter

**Purpose:** Make the living starter legible.

- Health score and plain-language read.
- Hydration, kitchen temperature, last fed.
- Next feed card with ratio and one-tap feed.
- Feed history with relative date, time, ratio, temperature, and note.
- Today’s note card.
- Shortcut to the formula.

### 8.4 Formula

**Purpose:** Turn a bread idea into weights.

- Total dough weight and hydration summary.
- Loaf style presets: Country, Rye, Olive.
- Sliders: hydration, whole grain, salt, levain.
- Ingredient list with white flour, whole wheat, water, levain, salt.
- Baker’s percentages and gram weights.
- Note that hydration includes levain water.

**Formula model**

Given dough weight `W`, hydration `H`, levain percentage `L`, salt percentage `S`, and a 100%-hydration levain:

```text
totalFlour = W / (1 + H + S)
levain = totalFlour × L
levainFlour = levain / 2
addedFlour = totalFlour − levainFlour
addedWater = totalFlour × H − levain / 2
wholeGrainFlour = totalFlour × G
whiteFlour = addedFlour − wholeGrainFlour
salt = totalFlour × S
```

`H` is total hydration: all of the water in the dough divided by all of the flour, including the flour and water inside the levain. `G` is the whole-grain percentage of total flour. The ingredient list shows the added flour and added water, so the bowl weights add up to `W` without double-counting the levain.

### 8.5 Timeline

**Purpose:** Make the day feel navigable.

- Progress ring with step count.
- Current step summary with time, duration, and instruction.
- Vertical timeline with done, active, and upcoming states.
- Tap any step to make it current.
- Primary action advances the step.
- Secondary action opens the live timer.

### 8.6 Live Bake

**Purpose:** One step, one timer, no noise.

- Large countdown ring.
- Running/paused state.
- Pause/resume and add-note actions.
- Current step card with quick stats.
- Next-up card.
- Finish-step action.
- Final step routes to the log.

### 8.7 Log

**Purpose:** Capture the result while it is fresh.

- Bread portrait with an add-photo affordance.
- Score badge in the header.
- Crumb, crust, and flavour ratings.
- What worked / what to change fields.
- “Bake this again?” toggle.
- Save to journal.

### 8.8 Journal

**Purpose:** The searchable memory of every loaf.

- Stats: bakes, average, best, to repeat.
- Filters: All, Country, Rye, Seeded.
- Loaf cards with portrait, date, score, hydration, and grain.
- Log action in the header and at the list end.
- Empty state for filters with no matches.

### 8.9 Recap

**Purpose:** Turn a bake into a lesson.

- Score with crumb illustration.
- Crumb, crust, and flavour bars.
- Baker’s note in editorial type.
- Six-step day summary.
- Bake-again and back-to-journal actions.

### 8.10 Learn

**Purpose:** Short, practical reading.

- Featured editor’s pick.
- Category filters: All, Starter, Shaping, Bake, Method.
- Article cards with glyph, category, reading time, and title.
- Reading sheet with full note and a save affordance.
- Reading-list prompt.

### 8.11 Pantry

**Purpose:** Know what is on the shelf.

- Total flour and estimated loaves.
- Shopping-list count.
- Flour cards with mill, protein, remaining amount, and notes.
- Checkable shopping list.
- Add-to-list affordance.

### 8.12 You

**Purpose:** A quiet home for preferences and identity.

- Baker profile and start date.
- Ledger stats.
- Editable baking signature.
- Kitchen preferences: feed reminders, bake mode, grams.
- Pantry shortcut.
- Version and product note.

## 9. Data model

```text
Bake
  id, title, subtitle, date
  hydration, wholeGrain, salt, starter
  score, crumb, crust, flavor
  notes, status, seed, duration, wouldRepeat
  steps[]

BakeStep
  label, time, duration, detail, kind

StarterFeed
  relative, time, ratio, note, temp

Flour
  name, mill, protein, remaining, total, color, note

Article
  id, title, category, minutes, excerpt, body[], accent, accentSoft

ShoppingItem
  name, amount, done
```

## 10. Success metrics

For a future shipped version:

- **Activation:** percentage of new users who log a starter feed or a bake in the first session.
- **Core loop:** percentage of logged bakes that include a rating and a note.
- **Retention:** bakers who return within seven days to log another feed or bake.
- **Learning:** article open rate and save rate.
- **Quality:** percentage of bakes marked “would bake again”.
- **Trust:** crash-free sessions and data-loss reports (target: zero).

For the prototype, success is qualitative: a baker can explain the product after thirty seconds and can complete the formula → timeline → log → recap loop without instruction.

## 11. Risks and open questions

| Risk | Mitigation |
| --- | --- |
| The app feels like a spreadsheet with a serif font. | Lead with human language and illustrations; keep numbers secondary. |
| The schedule becomes prescriptive. | Use flexible language and let users advance steps manually. |
| Too many screens for a simple job. | Each screen has one job; secondary actions are always one tap away. |
| The warm palette becomes low-contrast. | Validate text contrast; avoid muted body copy below accessible contrast. |
| Prototype data disappears. | State this clearly in the README and roadmap; add persistence next. |
| The name “Proof” is crowded. | Use the descriptor “Sourdough Field Notes” consistently. |

### Open questions

1. Should the starter and bake journal share a single timeline, or stay separate?
2. Is “score out of 100” the right abstraction, or should it be a simpler 5-point feel?
3. How much of the schedule should be automatic based on kitchen temperature?
4. Should the first-run experience ask for the starter’s name and age?
5. Does the product need a share card, or does sharing undermine the private-notebook promise?

## 12. Roadmap

### Next

- Persist state locally.
- Add a real “new bake” flow from Today.
- Add feed and bake reminders.
- Add photo capture and a local photo strip.
- Add accessible semantics and larger-text layouts.

### Later

- Export a bake card as an image or PDF.
- Import a formula from a URL or text.
- Support multiple starters.
- Add a temperature-aware schedule.
- Optional encrypted sync.

## 13. Launch checklist for the prototype

- [x] Twelve screens implemented.
- [x] Formula math verified.
- [x] Timeline and live timer share state.
- [x] Journal logging adds a new entry and opens its recap.
- [x] Pantry checklist works.
- [x] App icon and web manifest.
- [x] Screenshots captured at 430 × 932.
- [x] Flutter analyze clean.
- [x] Widget smoke test passing.
- [x] Web build deployed.
- [ ] Persistence.
- [ ] Accessibility audit.
- [ ] Real device QA on iOS and Android.
