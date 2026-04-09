# Rules

> **Single source of truth for all coding rules and conventions.**
> Every AI agent working on this project must follow these rules.
<!-- > Reference data (design tokens, file locations) lives in `copilot-instructions.md`. -->

---

## Environment

- Flutter **3.4o web, no desktop.
- State management: **flutter_bloc / C1.0**, Dart **^3.11.0**, Java JDK **17**.
- Target platforms: **Android + iOS only** — nubit**.
- Navigation: **auto_route**.
- No dev/staging environment — one Firebase config, prod only.


## Architecture

- **Layering:** `Page/Control → Cubit → Service → Repository

## Cubit Rules

- Every cubit: `@injectable`, extends `BaseCubit`.
- **Before creating a new cubit**, check whether an existing cubit already manages that domain. Reuse the existing cubit if it covers the same data/feature — do not duplicate cubit responsibilities.
- **`BaseCubit` default state is `const InitialState()`**, not a parameterized substate.
- **Mutation methods** (Firestore writes, auth actions) **must use `guardedAction()`** from `BaseCubit`.
  - `guardedAction()` checks `state is PendingState` → returns immediately if true (no-op), otherwise emits `PendingState` and runs the callback.
  - This guarantees that rapid duplicate taps, UI lag, or overlapping requests cannot produce duplicate Firestore documents or conflicting backend calls.
  - The callback handles its own try/catch and emits the final state (success or error).
- **Load / stream / subscription methods do NOT use `guardedAction()`** — they manage their own subscriptions.
- **`StatsCubit` exception:** uses its own token-based guard system with `_activeYearToken` and `StatsLoadStatus` checks. Do not refactor to `guardedAction()`.
- **`SomethingWentWrongState` is the uniform catch-all** — all `catch (_)` blocks emit it. Specific typed exceptions are mapped to specific states before the catch-all.
- **Never use `late` or `late final` in app code.** Prefer eagerly initialized `final` fields, nullable fields with explicit guards, or cubit-emitted state values read in `BlocBuilder`.
- **`@factory` (not `@singleton`)** — each page gets its own fresh cubit instance.

---

## State Management

- **Bloc/Cubit is the single source of truth** for application state.
- **Correct pattern:** `Cubit → BlocBuilder → UI`.
- **Incorrect pattern:** `Cubit → BlocConsumer listener → ValueNotifier → UI`.

### When to use `setState`

`setState` is acceptable **only** for trivial, self-contained visual state that:

- Has **no data / backend involvement** — purely cosmetic.
- Lives and dies inside a single widget — nothing else needs to know about it.
- Does not result from a user action that triggers a side effect (API call, Firestore write, navigation).

**Acceptable examples:** toggling an expand/collapse arrow, running a local animation, showing/hiding a tooltip.

### When NOT to use `setState`

If any of these are true, the state **must** go through a cubit (emit state → `BlocBuilder`/`BlocConsumer`):

- The action calls a service or writes to Firestore.
- The action changes data that another widget, page, or test might need.
- The user taps a button that has a meaningful outcome (submit, delete, toggle attendance, log supplement, etc.).
- You need loading / success / error feedback in the UI.
- The state should survive widget rebuilds or be testable.

**Rule of thumb:** if you hesitate, use a cubit. It's always safer and more testable.


