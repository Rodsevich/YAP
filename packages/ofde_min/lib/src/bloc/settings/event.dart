part of 'bloc.dart';

/// Base class for [BlocSettings] events.
sealed class BlocSettingsEvent extends OfBlocEvent {
  const BlocSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Changes the preferred locale.
final class BlocSettingsEventChangeLocale extends BlocSettingsEvent {
  /// Creates the event with the desired [locale].
  const BlocSettingsEventChangeLocale(this.locale);

  /// The requested locale.
  final Locale locale;

  @override
  List<Object?> get props => [locale];
}

/// Changes the user text scale factor.
final class BlocSettingsEventChangeTextScaleFactor extends BlocSettingsEvent {
  /// Creates the event with the desired [textScaleFactor].
  const BlocSettingsEventChangeTextScaleFactor(this.textScaleFactor);

  /// The requested text scale factor.
  final double textScaleFactor;

  @override
  List<Object?> get props => [textScaleFactor];
}

/// Internal event emitted when the repository stream pushes a change.
final class BlocSettingsEventUpdateFromRepo extends BlocSettingsEvent {
  /// Creates the event with the persisted [state].
  const BlocSettingsEventUpdateFromRepo(this.state);

  /// The settings snapshot read from the repository.
  final BlocSettingsState state;

  @override
  List<Object?> get props => [state];
}
