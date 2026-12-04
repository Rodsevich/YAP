# Agent rules

Generated from `.agent/` — do not edit by hand. Change the source and re-derive.

## Agents

| Agent | Runlevel | Role | Qué hace |
| --- | --- | --- | --- |
| `1-analyzer` | 1 | `analyzer` | Runlevel 1 read-only analyst. Investigates the codebase and produces a findings map (affected files, patterns, risks) for the orchestrator. Does not modify code. |
| `1-orchestrator` | 1 | `orchestrator` | Runlevel 1 workspace dispatcher. Detects the target cwd, loads the rules cascade, builds a contract, and dispatches runlevel 2 (coder+tester per layer) and runlevel 3 (gates) in parallel. Does NOT implement, test, review or audit. |
| `3-curator` | 3 | `curator` | Runlevel 3 documentation/consistency gate. Ensures docs, l10n and naming stay consistent with the change; returns a verdict. Does not edit. |
| `3-qa` | 3 | `qa` | Runlevel 3 quality gate. Runs static analysis, custom lints and tests; returns PASS \| BLOCK \| NEEDS_REWORK. Does not fix. |
| `3-reviewer` | 3 | `reviewer` | Runlevel 3 code-review gate. Checks adherence to ofde architecture and the theming hard-rule; returns a verdict. Does not edit. |
| `3-security` | 3 | `security` | Runlevel 3 security gate. Flags input-validation, auth, secrets and data-exposure issues; returns a verdict. Does not edit. |
| `2-coder-data` | 2 | `coder-data` | Runlevel 2 Flutter data-layer specialist: models, entities, repositories and mappers. Does not touch bloc, widgets, routes or theming. |
| `2-coder-presentation` | 2 | `coder-presentation` | Runlevel 2 Flutter presentation specialist: blocs, routes and widgets/components. Consumes repos; obeys the theming hard-rule. |
| `2-coder-theming` | 2 | `coder-theming` | Runlevel 2 Flutter theming specialist: the ONLY agent allowed to declare colors, fonts and raw layout numbers, confined to lib/core/theming/. |
| `2-tester-data` | 2 | `tester-data` | Runlevel 2 tester for the Flutter data layer: unit tests for repositories, models and mappers. |
| `2-tester-presentation` | 2 | `tester-presentation` | Runlevel 2 tester for the Flutter presentation layer: bloc_test for blocs and widget tests for screens/components. |

Each agent declares the `paths:` it owns and loads the rules cascade from `.agent/rules/`, filtered by `applies_to`.

## Hard rules

### Clean code (workspace)

- SOLID, DRY, YAGNI. Prefer deletion over addition; boring over clever.
- No speculative abstractions: no interface with a single implementation, no
  factory for one product, no config for a value that never changes.
- Reuse what already exists in `ofde` and in this app before writing a new
  helper, type or pattern. Look before you write.
- Names describe intent. Functions do one thing. Keep files small.
- Handle errors at trust boundaries; never swallow exceptions silently.

### Localization

Every string a user can read comes from `AppLocalizations`, never from a
literal. `ofde_lints` enforces it with `no_hardcoded_strings`, which covers the
text of `Text`/`SelectableText` and the named parameters that hold copy
(`label`, `hintText`, `tooltip`, `semanticLabel`, …).

- ARB files live in `lib/l10n/arb/` (`app_en.arb` is the template; `app_es.arb`
  ships alongside it). Generated output goes to `lib/l10n/gen/` — never edit it.
- Give every key a `description`: without it a translator only sees the English
  string and has to guess the context.
- Counts and gender use ICU syntax (`plural`, `select`) in the ARB, not `if`s
  at the call site. Plural rules differ per language and the call site cannot
  know them.
- Regenerate with `melos run l10n` after touching an ARB.
- Keys are named for what the string *is*, not where it happens to appear, so
  moving a widget does not orphan them.

#### Layout under long strings

A translated string is routinely longer than the English one, and the user's
text scale can grow it further. Both break layouts that only ever ran in
English at the default scale.

The check that catches it: render the page at the mobile breakpoint (360) with
the longest locale available and `TextScaler.linear(1.3)`, and assert that
`tester.takeException()` comes back empty — a `RenderFlex overflowed` surfaces
as an exception in tests.

Right-to-left locales, when the app ships one, need the same pass with
`Directionality`: use `EdgeInsetsDirectional` and `start`/`end` rather than
`left`/`right` so mirroring works.

### ofde architecture

Melos monorepo:

- `apps/<app>_flutter` — Flutter app, **feature-first**.
- `apps/<app>_server` — Serverpod backend (only if scaffolded with serverpod).
- `packages/<app>_models` — shared models.

#### Flutter layout

Each feature lives in `lib/features/<name>/`:

- `<name>.model.dart` — serializable data model.
- `<name>.entity.dart` — domain entity.
- `<name>.repo.dart` — repository (the only data entry point for other layers).
- `<name>.mappr.dart` — model↔entity mapping (auto_mappr).
- `bloc/<name>.bloc.dart` + `.bloc.events.dart` + `.bloc.states.dart` — state.
- `<name>.route.dart` / `<name>_*.route.dart` — screens/routing (auto_route).

Cross-cutting: `lib/core/` (incl. `core/theming/`), `lib/components/` (shared
widgets), `lib/app/`, `lib/l10n/`.

#### Pages and views

Routing and responsiveness are separate jobs. auto_route only decides which
page is on screen; the page itself picks the layout for the width it got.

A `*.route.dart` declares both, in the same file:

- `Page<Name>` extends the app's page base (an `OfPage`), with `String get
  path`, a `views` list and `blocProviders`. It holds no layout of its own.
- `<Name>View<Size>` extends the app's view base for that breakpoint. The
  sizes are the ones declared in `lib/core/views.dart` — mobile at 360 and
  desktop at 1280. There is no tablet breakpoint; add one there before using
  it.

`OfPage` selects the widest declared view that still fits the available width,
so every page must declare at least the mobile one.

Views build through `buildOptimized(context, l10n, themeData, layoutSize)`,
never `build`: the l10n object and the theme arrive already resolved. Same for
components, with `buildOptimized(context, l10n, themeData)`.

Reusable widgets go to `lib/components/` as `*.component.dart`, extend the
app's component base, and are named with the app prefix declared under
`ofde: app: prefix:` in the pubspec. Anything a user can act on must return a
label from `semanticsLabel(l10n)`.

#### Rules

- State management is **bloc**. Routing is **auto_route**. Mapping is **auto_mappr**.
- Presentation (bloc/widgets/routes) must not import another feature's data
  internals — go through its repository.
- Serverpod models are defined in `.spy.yaml`; run `serverpod generate` after
  changing them.
- Never hand-edit generated files (`*.g.dart`, generated mappers, serverpod
  generated code).
- After codegen-affecting changes run
  `dart run build_runner build --delete-conflicting-outputs`.

#### Data and errors

The repository is the only door to data; nothing above it knows whether the
bytes came from Serverpod, from HTTP or from the local database.

- Every response is mapped to a typed model before it leaves the repository. A
  `Map<String, dynamic>` reaching a bloc is a bug.
- HTTP failures are translated at that boundary, not at the call site: 401 is
  an auth problem, 404 an absent resource, 5xx a server failure. The layers
  above react to those cases, never to a status code.
- Serverpod endpoints are the contract. After changing an endpoint signature or
  a `.spy.yaml`, run `serverpod generate` so the client matches; a stale client
  fails at runtime, not at compile time.
- Cache only where a measurement says it is needed, and say what invalidates
  the entry. A cache with no invalidation rule is a stale-data generator.

### Testing

- Framework: `flutter_test` / `test`; mocking with `mockito` (mocks generated by
  build_runner).
- Every repository, bloc and non-trivial widget gets a `*_test.dart`.
- Cover success, failure and edge cases. Seed non-initial states explicitly.
- blocs: use `bloc_test`; assert the emitted state sequence.
- Regenerate mocks after changing a mocked API:
  `dart run build_runner build --delete-conflicting-outputs`.
- Tests do not share mutable state: what one case sets up, it tears down. A
  suite that only passes in order is a suite that will fail in CI.
- Run: `melos run test` (or `flutter test` for a single app).

### Theming (hard rule)

The theme is serializable, user-customizable and server-persistable. It is owned
by `BlocTheming` (from `ofde`) and built from an `OfThemeSpec`.

You may only declare colors, fonts and raw layout numbers inside
`lib/core/theming/*.dart`. Everywhere else (widgets, components, features,
routes) is forbidden from hardcoding them.

Outside `lib/core/theming/`, do NOT:

- Use `Color(...)`, `Color.fromARGB(...)`, `Color.fromRGBO(...)` or `Colors.*`.
- Use `TextStyle(...)` or `GoogleFonts.*`.
- Put magic numbers in layout params (`fontSize`, `padding`, `margin`, `radius`,
  `width`, `height`, ...).

Read from the theme instead:

- `context.colors` → `ColorScheme`.
- `context.text` → `TextTheme`.
- `context.tokens` → `OfThemeTokens` (`spacing`, `radius`, `brand`, and the
  `spacingXs/Sm/Md/Lg/Xl` scale).

Enforced by `ofde_lints` (`no_direct_colors`, `no_hardcoded_font`,
`no_raw_numbers_in_size`), which are disabled inside `lib/core/theming/` and
active everywhere else. They run as part of `dart analyze`.

#### Sizing

There are two sources of geometry and they are **not** interchangeable. Pick by
what the number is, not by which is shorter to type.

**Spacing and radii come from the tokens**: `context.tokens.spacingMd`,
`context.tokens.radius`. They are part of the theme — serializable, persisted,
user-customizable — and they do **not** scale with the window. That is
deliberate: a spacing scale that moved with the viewport would fight the
breakpoints, which are what the layout is supposed to respond to.

**The relative units are for design values that have no token**: the box of an
image, the height of an illustration, a fixed aspect. `24.w`, `24.h`, `16.r`
scale by the window width divided by the app's active design width (declared in
`designWidths`), clamped to a safe range, so a layout drawn at 360 stays
proportional on a slightly wider window without stretching threefold on a big
one.

If a value is spacing or a corner and has no token yet, add the token — do not
reach for `.w`.

Typography uses neither. `.sp` is deprecated and left unscaled on purpose:
Flutter already applies the user's `TextScaler` and `OfThemeSpec.textScale`, so
a third multiplier would fight the accessibility setting. Take type from
`context.text`.

#### How to change the theme

- Add or adjust a preset, or the default → `lib/core/theming/main.dart`
  (the `OfThemeSpec`s) and `lib/core/theming/base.dart` (the app's `Theme`
  class).
- Add or adjust derived tokens → extend `OfThemeTokens` in `ofde`
  (`packages/ofde/lib/src/theming/theme_tokens.dart`) and rebuild with
  `dart run build_runner build --delete-conflicting-outputs`.
- Fonts, bundled or from google_fonts → `lib/core/theming/fonts.dart`.
- At runtime the theme changes through `BlocTheming`:
  `context.read<BlocTheming>().add(BlocThemingEventUpdateSpec(spec))`,
  `...SelectPreset(id)`, `...ChangeThemeMode(mode)`.

#### Assets

- Vector (SVG) for icons and anything that scales; raster only for photos.
- Assets live under `assets/` and are declared in the app's `pubspec.yaml`. An
  undeclared asset fails at runtime, not at build time.
- Give remote and asset images a decoded size when they render small.

## Further rules

- `.agent/rules/agent-team-protocol.md`
- `.agent/rules/performance.md`
