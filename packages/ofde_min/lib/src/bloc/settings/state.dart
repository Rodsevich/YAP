part of 'bloc.dart';

/// {@template bloc_settings_state}
/// App settings unrelated to theming: the preferred [locale] and the
/// [textScaleFactor]. Theming (spec + mode) lives in `BlocTheming`.
/// {@endtemplate}
final class BlocSettingsState extends OfBlocState {
  /// {@macro bloc_settings_state}
  const BlocSettingsState({
    this.locale,
    this.textScaleFactor = 1.0,
  });

  /// Preferred locale, or null to follow the platform.
  final Locale? locale;

  /// User text scale factor.
  final double textScaleFactor;

  /// Returns a copy with the given fields replaced.
  BlocSettingsState copyWith({
    Locale? locale,
    double? textScaleFactor,
  }) {
    return BlocSettingsState(
      locale: locale ?? this.locale,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
    );
  }

  @override
  List<Object?> get sealedStateVars => const <Object?>[];

  @override
  List<Object?> get finalStateVars => <Object?>[locale, textScaleFactor];
}
