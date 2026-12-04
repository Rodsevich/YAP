import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:ofde/src/theming/theme_spec.dart';

/// The persisted theme selection: the active [OfThemeSpec] (null until the user
/// has chosen/customized one) and the preferred [ThemeMode].
typedef OfPersistedTheme = ({OfThemeSpec? spec, ThemeMode mode});

/// {@template of_theme_repository}
/// Persistence boundary for the theming feature.
///
/// Implementations store the active theme spec and mode locally (e.g. Drift,
/// SharedPreferences) and may optionally sync with a server. The local methods
/// are mandatory; the remote ones default to no-ops so non-serverpod apps don't
/// have to implement them.
/// {@endtemplate}
abstract class OfThemeRepository {
  /// {@macro of_theme_repository}
  const OfThemeRepository();

  /// Emits the persisted theme whenever it changes.
  Stream<OfPersistedTheme> get watchTheme;

  /// Persists the active theme spec.
  Future<void> saveSpec(OfThemeSpec spec);

  /// Persists the preferred theme mode.
  Future<void> saveThemeMode(ThemeMode mode);

  /// Fetches the user's theme from the server. Returns null when unsupported
  /// or when there is nothing stored remotely.
  Future<OfThemeSpec?> fetchRemote() async => null;

  /// Pushes the user's theme to the server. No-op when unsupported.
  Future<void> pushRemote(OfThemeSpec spec) async {}
}
