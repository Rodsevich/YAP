import 'package:ofde/ofde.dart';

/// Base of the app's global blocs: one instance for the whole app, provided
/// above the router (settings, theming, session).
abstract base class DpBlocGlobal<E extends DpBlocEvent, S extends DpBlocState>
    extends OfBlocGlobal<E, S> {
  /// Starts the bloc on [initialState].
  DpBlocGlobal(super.initialState);
}

/// Base of every event handled by an app bloc.
abstract base class DpBlocEvent extends OfBlocEvent {
  /// Const constructor so events can be compile-time constants.
  const DpBlocEvent();
}

/// Base of every state emitted by an app bloc.
abstract base class DpBlocState extends OfBlocState {
  /// Const constructor so states can be compile-time constants.
  const DpBlocState();
}
