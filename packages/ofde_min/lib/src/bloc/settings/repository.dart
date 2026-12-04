import 'dart:ui' show Locale;

import 'package:ofde/src/bloc/settings/bloc.dart';

/// Interface for the storage of the application's non-theming settings.
///
/// Clients using the OFDE package should implement this interface
/// to provide their own persistence mechanism (e.g., SharedPreferences,
/// Drift, Hive, etc.). Theming persistence is handled by `OfThemeRepository`.
abstract interface class AppSettingsRepository {
  /// A stream that emits the current [BlocSettingsState] whenever the
  /// underlying settings data changes.
  Stream<BlocSettingsState> get watchSettings;

  /// Saves the user's preferred locale.
  Future<void> saveLocale(Locale locale);

  /// Saves the user's preferred text scale factor.
  Future<void> saveTextScaleFactor(double textScaleFactor);
}
