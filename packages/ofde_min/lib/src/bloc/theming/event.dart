part of 'bloc.dart';

/// Base class for [BlocTheming] events.
sealed class BlocThemingEvent extends OfBlocEvent {
  const BlocThemingEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Changes the preferred [ThemeMode] (light/dark/system).
final class BlocThemingEventChangeThemeMode extends BlocThemingEvent {
  /// Creates the event with the desired [themeMode].
  const BlocThemingEventChangeThemeMode(this.themeMode);

  /// The requested theme mode.
  final ThemeMode themeMode;

  @override
  List<Object?> get props => <Object?>[themeMode];
}

/// Activates one of the available presets by [id].
final class BlocThemingEventSelectPreset extends BlocThemingEvent {
  /// Creates the event with the preset [id] to activate.
  const BlocThemingEventSelectPreset(this.id);

  /// Identifier of the preset to activate.
  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

/// Applies a user-customized [OfThemeSpec] as the active theme.
final class BlocThemingEventUpdateSpec extends BlocThemingEvent {
  /// Creates the event with the new [spec].
  const BlocThemingEventUpdateSpec(this.spec);

  /// The customized spec to persist and apply.
  final OfThemeSpec spec;

  @override
  List<Object?> get props => <Object?>[spec];
}

/// Restores the default theme (the first preset).
final class BlocThemingEventReset extends BlocThemingEvent {
  /// Creates the reset event.
  const BlocThemingEventReset();
}

/// Pulls the theme stored on the server and applies it.
final class BlocThemingEventSyncFromServer extends BlocThemingEvent {
  /// Creates the server-sync event.
  const BlocThemingEventSyncFromServer();
}

/// Internal event emitted when the repository stream pushes a change.
final class BlocThemingEventLoadFromRepo extends BlocThemingEvent {
  /// Creates the event with the persisted [theme].
  const BlocThemingEventLoadFromRepo(this.theme);

  /// The theme snapshot read from the repository.
  final OfPersistedTheme theme;

  @override
  List<Object?> get props => <Object?>[theme.spec, theme.mode];
}
