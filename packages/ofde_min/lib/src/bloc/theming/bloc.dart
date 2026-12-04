import 'dart:async';

import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofde/src/bloc/base.dart';
import 'package:ofde/src/bloc/theming/repository.dart';
import 'package:ofde/src/theming/theme_spec.dart';

part 'event.dart';
part 'state.dart';

/// {@template bloc_theming}
/// Global owner of the app theme. Holds the active [OfThemeSpec], the
/// [ThemeMode] and the list of available presets, persists changes through an
/// [OfThemeRepository] (local + optional server), and reacts to external
/// updates from the repository stream.
/// {@endtemplate}
final class BlocTheming
    extends OfBlocGlobal<BlocThemingEvent, BlocThemingState> {
  /// {@macro bloc_theming}
  BlocTheming({
    required OfThemeSpec defaultSpec,
    required OfThemeRepository repository,
    List<OfThemeSpec> presets = const <OfThemeSpec>[],
  }) : _repository = repository,
       super(
         BlocThemingState(
           spec: defaultSpec,
           presets: <OfThemeSpec>[
             defaultSpec,
             ...presets.where((p) => p.id != defaultSpec.id),
           ],
         ),
       ) {
    on<BlocThemingEventChangeThemeMode>(_onChangeThemeMode);
    on<BlocThemingEventSelectPreset>(_onSelectPreset);
    on<BlocThemingEventUpdateSpec>(_onUpdateSpec);
    on<BlocThemingEventReset>(_onReset);
    on<BlocThemingEventSyncFromServer>(_onSyncFromServer);
    on<BlocThemingEventLoadFromRepo>(_onLoadFromRepo);

    _subscription = _repository.watchTheme.listen((theme) {
      add(BlocThemingEventLoadFromRepo(theme));
    });
  }

  final OfThemeRepository _repository;
  StreamSubscription<OfPersistedTheme>? _subscription;

  Future<void> _onChangeThemeMode(
    BlocThemingEventChangeThemeMode event,
    Emitter<BlocThemingState> emit,
  ) async {
    await _repository.saveThemeMode(event.themeMode);
  }

  Future<void> _onSelectPreset(
    BlocThemingEventSelectPreset event,
    Emitter<BlocThemingState> emit,
  ) async {
    final preset = state.presets.where((p) => p.id == event.id).firstOrNull;
    if (preset == null) return;
    await _repository.saveSpec(preset);
  }

  Future<void> _onUpdateSpec(
    BlocThemingEventUpdateSpec event,
    Emitter<BlocThemingState> emit,
  ) async {
    await _repository.saveSpec(event.spec);
  }

  Future<void> _onReset(
    BlocThemingEventReset event,
    Emitter<BlocThemingState> emit,
  ) async {
    await _repository.saveSpec(state.presets.first);
  }

  Future<void> _onSyncFromServer(
    BlocThemingEventSyncFromServer event,
    Emitter<BlocThemingState> emit,
  ) async {
    final remote = await _repository.fetchRemote();
    if (remote != null) await _repository.saveSpec(remote);
  }

  void _onLoadFromRepo(
    BlocThemingEventLoadFromRepo event,
    Emitter<BlocThemingState> emit,
  ) {
    final spec = event.theme.spec ?? state.spec;
    emit(
      state.copyWith(
        spec: spec,
        themeMode: event.theme.mode,
        isCustom: !state.presets.any((p) => p.id == spec.id),
      ),
    );
  }

  @override
  Future<OfBlocErrorState> unhandledError(
    Object error,
    StackTrace stackTrace,
  ) {
    Error.throwWithStackTrace(error, stackTrace);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
