part of 'bloc.dart';

/// {@template bloc_theming_state}
/// State of [BlocTheming]: the active [spec], the [themeMode], the available
/// [presets] and whether the active spec is a user customization ([isCustom]).
/// {@endtemplate}
final class BlocThemingState extends OfBlocState {
  /// {@macro bloc_theming_state}
  const BlocThemingState({
    required this.spec,
    this.presets = const <OfThemeSpec>[],
    this.themeMode = ThemeMode.system,
    this.isCustom = false,
  });

  /// The active theme spec used to build the app's `ThemeData`.
  final OfThemeSpec spec;

  /// Available presets to choose from (the first one is the default).
  final List<OfThemeSpec> presets;

  /// Preferred light/dark/system mode.
  final ThemeMode themeMode;

  /// Whether [spec] is a user customization rather than a known preset.
  final bool isCustom;

  /// Returns a copy with the given fields replaced.
  BlocThemingState copyWith({
    OfThemeSpec? spec,
    List<OfThemeSpec>? presets,
    ThemeMode? themeMode,
    bool? isCustom,
  }) {
    return BlocThemingState(
      spec: spec ?? this.spec,
      presets: presets ?? this.presets,
      themeMode: themeMode ?? this.themeMode,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  @override
  List<Object?> get sealedStateVars => const <Object?>[];

  @override
  List<Object?> get finalStateVars => <Object?>[
    spec,
    presets,
    themeMode,
    isCustom,
  ];
}
