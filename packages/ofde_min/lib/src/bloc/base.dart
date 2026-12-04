import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract base class OfBloc<E extends OfBlocEvent, S extends OfBlocState> extends Bloc<E, S> {
  OfBloc(super.initialState);

  /// Called when an unhandled error is thrown while processing an event via
  /// [performBlocOperation]. By default the error is re-thrown (preserving the
  /// original stack trace); override to map it onto an [OfBlocErrorState].
  FutureOr<OfBlocErrorState> unhandledError(Object error, StackTrace stackTrace) {
    Error.throwWithStackTrace(error, stackTrace);
  }

  /// Wraps an event handler's core logic. Can be overridden to provide
  /// custom error handling, logging, or execution contexts.
  FutureOr<void> performBlocOperation(
    E event,
    Emitter<S> emit,
    FutureOr<void> Function() operation,
  ) async {
    try {
      await operation();
    } on Object catch (error, stackTrace) {
      emit(await unhandledError(error, stackTrace) as S);
    }
  }
}

/// {@template bloc_global}
/// A BLoC intended for being used globally in the app
/// {@endtemplate}
abstract base class OfBlocGlobal<E extends OfBlocEvent, S extends OfBlocState>
    extends OfBloc<E, S> {
  /// {@macro bloc_global}
  OfBlocGlobal(super.initialState);
}

abstract base class OfBlocEvent extends Equatable {
  const OfBlocEvent();
}

abstract base class OfBlocState extends Equatable {
  const OfBlocState();

  /// override with this own final state parameters
  List<Object?> get finalStateVars;

  /// override with this own final state parameters
  List<Object?> get sealedStateVars;

  @override
  List<Object?> get props => <Object?>[...sealedStateVars, ...finalStateVars];
}

abstract base class OfBlocErrorState extends OfBlocState {
  const OfBlocErrorState(this.message);

  final String message;

  @override
  List<Object?> get finalStateVars => [message];
}

class BlocGlobalProviders extends MultiBlocProvider {
  BlocGlobalProviders({
    required List<OfBlocGlobal<OfBlocEvent, OfBlocState>> globalBlocs,
    required super.child,
    super.key,
  }) : super(providers: [for (final bloc in globalBlocs) BlocProvider(create: (context) => bloc)]);
}
