import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart'
    show BuildContext, Locale, StatelessWidget, ThemeData, ThemeMode, Widget;
import 'package:ofde/src/bloc/base.dart';
import 'package:ofde/src/bloc/settings/bloc.dart' show BlocSettings;
import 'package:ofde/src/bloc/theming/bloc.dart' show BlocTheming;
import 'package:ofde/src/flutter/liquid_design.dart' show OfScale, OfScaleScope;
import 'package:ofde/src/net/repository.dart';
import 'package:ofde/src/theming/animated_theme.dart';
import 'package:ofde/src/theming/theme_builder.dart';
import 'package:ofde/src/theming/theme_spec.dart';

/// A global [OfBlocGlobal] provider, used by [OfMaterialApp.globalBlocs].
typedef OfGlobalBlocProvider =
    BlocProvider<OfBlocGlobal<OfBlocEvent, OfBlocState>>;

/// A global [OfRepo] provider, used by [OfMaterialApp.globalRepos].
typedef OfGlobalRepoProvider = RepositoryProvider<OfRepo>;

/// {@template of_material_app}
/// Base widget for an OFDE app. Reads `BlocTheming` (active spec + mode) and
/// `BlocSettings` (locale + text scale), builds the light/dark [ThemeData] from
/// the spec via [OfThemeBuilder], wraps the result in [OfAnimatedTheme] for
/// animated theme changes, and provides the app's global blocs/repos.
/// {@endtemplate}
abstract class OfMaterialApp extends StatelessWidget {
  /// {@macro of_material_app}
  const OfMaterialApp({super.key});

  /// Global repositories provided above the app.
  List<OfGlobalRepoProvider> get globalRepos;

  /// Global blocs provided above the app.
  List<OfGlobalBlocProvider> get globalBlocs;

  /// Minimum allowed text scale factor.
  double get minTextScaleFactor => .7;

  /// Maximum allowed text scale factor.
  double get maxTextScaleFactor => 1.5;

  /// The design widths of this app's breakpoints — the same widths its views
  /// declare in their `layoutSize`.
  ///
  /// The `.w`/`.h`/`.r` suffixes scale by the window width divided by whichever
  /// of these is active (the widest that fits). Declaring them here, once, is
  /// what keeps that factor a property of the window instead of a property of
  /// whichever page happened to build last.
  List<double> get designWidths => const <double>[360];

  /// Lower bound of the layout scaling range. See [OfScale].
  double get minScaleFactor => OfScale.defaultMinFactor;

  /// Upper bound of the layout scaling range. See [OfScale].
  double get maxScaleFactor => OfScale.defaultMaxFactor;

  /// Resolves the typography for a spec. Override to use `google_fonts` or
  /// bundled families; defaults to a flat family name.
  OfFontResolver? get fontResolver => null;

  /// The default theme spec, used until the repository provides a stored one.
  OfThemeSpec get defaultSpec;

  /// Additional selectable presets (besides [defaultSpec]).
  List<OfThemeSpec> get presets => const <OfThemeSpec>[];

  @override
  Widget build(BuildContext context) {
    final theming = context.watch<BlocTheming>();
    final blocSettings = context.watch<BlocSettings>();

    // NO system-text-scale auto-sync here. `BlocSettings.textScaleFactor` is
    // the USER's persisted preference (the app applies it itself, e.g. via a
    // MediaQuery override — OfMaterialApp never applies it). Re-emitting the
    // ambient scale on every rebuild — as this build used to do — clobbers
    // that preference: a root MediaQuery always exists above us (the View's),
    // so the ambient value (usually 1.0) overwrote whatever the user chose.
    // Apps that want to REACT to the system scale can read MediaQuery below
    // the MaterialApp.

    final spec = theming.state.spec;
    final themeMode = theming.state.themeMode;
    final light = OfThemeBuilder.build(
      spec,
      Brightness.light,
      fontResolver: fontResolver,
    );
    final dark = OfThemeBuilder.build(
      spec,
      Brightness.dark,
      fontResolver: fontResolver,
    );

    Widget ret = OfAnimatedTheme(
      themeKey: Object.hash(spec, themeMode),
      child: buildMaterialApp(
        context,
        blocSettings.state.locale,
        themeMode,
        light,
        dark,
      ),
    );

    if (globalBlocs.isNotEmpty) {
      ret = MultiBlocProvider(providers: globalBlocs, child: ret);
    }

    if (globalRepos.isNotEmpty) {
      ret = MultiRepositoryProvider(providers: globalRepos, child: ret);
    }

    // Outermost on purpose: the scope has to be above every page so the layout
    // factor is resolved before anything below it builds or lays out. Putting
    // it under the MaterialApp would put it back below the pages, which is the
    // ordering bug it exists to prevent.
    return OfScaleScope(
      designWidths: designWidths,
      minFactor: minScaleFactor,
      maxFactor: maxScaleFactor,
      child: ret,
    );
  }

  /// Builds the concrete `MaterialApp` (router, localization, etc.). The
  /// [lightTheme]/[darkTheme] are already resolved from the active spec.
  Widget buildMaterialApp(
    BuildContext context,
    Locale? locale,
    ThemeMode themeMode,
    ThemeData lightTheme,
    ThemeData darkTheme,
  );
}
