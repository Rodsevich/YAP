import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocBuilder, MultiRepositoryProvider, ReadContext, RepositoryProvider;
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/app/router.dart';
import 'package:pokedex_flutter/core/db/database.dart';
import 'package:pokedex_flutter/core/db/pokedex_cache.dart';
import 'package:pokedex_flutter/core/theming/theming.dart';
import 'package:pokedex_flutter/core/views.dart';
import 'package:pokedex_flutter/features/pokedex/bloc/cubit.pokedex.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.repo.dart';
import 'package:pokedex_flutter/flavors.dart';
import 'package:pokedex_flutter/l10n/gen/app_localizations.dart' show AppLocalizations;

/// The app's root widget: theming, global blocs/repos and the router live here.
class DpApp extends OfMaterialApp {
  /// Constructor — `main()` builds this once. Not const: the router field
  /// needs a fresh instance per app.
  DpApp({super.key, required this.appDatabase});

  @override
  OfThemeSpec get defaultSpec => DpTheme.defaultSpec;

  @override
  List<OfThemeSpec> get presets => DpTheme.presets;

  @override
  OfFontResolver? get fontResolver => DpFonts.resolver;

  /// The breakpoints this app designs against, same widths its views declare.
  /// The `.w`/`.h`/`.r` suffixes scale by the window width over whichever of
  /// these is active. Add one here when you add a view size.
  @override
  List<double> get designWidths => const <double>[dpMobileWidth, dpDesktopWidth];

  /// Text scale bounds applied in [buildMaterialApp]. Tune per app.
  @override
  double get minTextScaleFactor => .7;

  @override
  double get maxTextScaleFactor => 1.5;

  /// unica en toda la app
  final AppDatabase appDatabase;

  /// The app's single router instance. Created once, not per build:
  /// `buildMaterialApp` re-runs on every theming change, and a fresh router
  /// would reset auto_route back to the initial route (the list).
  final DpRouter _router = DpRouter();

  @override
  Widget buildMaterialApp(
    BuildContext context,
    Locale? locale,
    ThemeMode themeMode,
    ThemeData lightTheme,
    ThemeData darkTheme,
  ) {
    final DpRouter router = _router;

    // The pokedex cubit is a plain `Cubit` (no events), so it can't be typed
    // as `OfGlobalBlocProvider` (= BlocProvider<OfBlocGlobal<…>>); it is
    // provided here instead, above the router, with the same lifetime. The
    // cache is not an `OfRepo`, so it lives in its own RepositoryProvider.
    return MultiRepositoryProvider(
      providers: <RepositoryProvider<Object?>>[
        RepositoryProvider<CachePokedex>(
          create: (BuildContext context) => CachePokedex(appDatabase),
        ),
      ],
      child: MultiBlocProvider(
        providers: <BlocProvider<Object?>>[
          BlocProvider<CubitPokedex>(
            create: (BuildContext context) => CubitPokedex(
              repository: OfGlobalRepoProvider.of<RepoPokedex>(context),
              cache: context.read<CachePokedex>(),
            )..loadFirstPage(),
          ),
        ],
        child: MaterialApp.router(
          title: F.title,
          locale: locale,
          localizationsDelegates: <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          themeMode: themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          routerConfig: router.config(),
          // Applies the user's persisted text scale (ofde persists it but never
          // applies it), clamped to [minTextScaleFactor, maxTextScaleFactor] so
          // out-of-range values (e.g. injected by dev tooling) can't render.
          builder: (BuildContext context, Widget? child) =>
              BlocBuilder<BlocSettings, BlocSettingsState>(
                buildWhen: (BlocSettingsState prev, BlocSettingsState next) =>
                    prev.textScaleFactor != next.textScaleFactor,
                builder: (BuildContext context, BlocSettingsState state) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: TextScaler.linear(
                      state.textScaleFactor.clamp(minTextScaleFactor, maxTextScaleFactor),
                    ),
                  ),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
        ),
      ),
    );
  }

  @override
  List<OfGlobalBlocProvider> get globalBlocs => <OfGlobalBlocProvider>[];

  @override
  List<OfGlobalRepoProvider> get globalRepos => <OfGlobalRepoProvider>[
    RepositoryProvider<RepoPokedex>(
      create: (BuildContext context) =>
          RepoPokedex(Dio(BaseOptions(baseUrl: 'https://pokeapi.co/api/v2'))),
    ),
  ];

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<AppDatabase>('appDatabase', appDatabase));
  }
}
