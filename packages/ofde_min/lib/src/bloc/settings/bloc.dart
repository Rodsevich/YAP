import 'dart:async';

import 'package:material_ui/material_ui.dart' show Locale;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofde/src/bloc/base.dart';
import 'package:ofde/src/bloc/settings/repository.dart';

part 'event.dart';
part 'state.dart';

/// {@template bloc_settings}
/// A BLoC that handles non-theming app settings: localization and
/// accessibility (text scale). Theming is owned by `BlocTheming`.
/// {@endtemplate}
final class BlocSettings
    extends OfBlocGlobal<BlocSettingsEvent, BlocSettingsState> {
  /// {@macro bloc_settings}
  BlocSettings({
    required AppSettingsRepository repository,
  }) : _repository = repository,
       super(const BlocSettingsState()) {
    on<BlocSettingsEventChangeLocale>(_onLocaleChanged);
    on<BlocSettingsEventChangeTextScaleFactor>(_onTextScaleFactorChanged);
    on<BlocSettingsEventUpdateFromRepo>(_onUpdateFromRepo);

    _settingsSubscription = _repository.watchSettings.listen((state) {
      add(BlocSettingsEventUpdateFromRepo(state));
    });
  }

  final AppSettingsRepository _repository;
  StreamSubscription<BlocSettingsState>? _settingsSubscription;

  void _onUpdateFromRepo(
    BlocSettingsEventUpdateFromRepo event,
    Emitter<BlocSettingsState> emit,
  ) {
    emit(event.state);
  }

  Future<void> _onLocaleChanged(
    BlocSettingsEventChangeLocale event,
    Emitter<BlocSettingsState> emit,
  ) async {
    await _repository.saveLocale(event.locale);
  }

  Future<void> _onTextScaleFactorChanged(
    BlocSettingsEventChangeTextScaleFactor event,
    Emitter<BlocSettingsState> emit,
  ) async {
    await _repository.saveTextScaleFactor(event.textScaleFactor);
  }

  @override
  Future<OfBlocErrorState> unhandledError(
    Object error,
    StackTrace stackTrace,
  ) {
    // Los ajustes no transforman errores en estado: se re-propagan para que
    // los maneje el manejador de errores global de la app.
    Error.throwWithStackTrace(error, stackTrace);
  }

  @override
  Future<void> close() async {
    await _settingsSubscription?.cancel();
    return super.close();
  }
}
