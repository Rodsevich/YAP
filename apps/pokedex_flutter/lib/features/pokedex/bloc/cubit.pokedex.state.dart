part of 'cubit.pokedex.dart';

/// Every state [CubitPokedex] can be in. Carries the list being shown so a
/// reload never blanks the screen.
sealed class BlocStatePokedex extends DpBlocState {
  /// The empty starting point.
  const BlocStatePokedex({
    this.pokemons = const <ModelPokemon>[],
    this.isLoading = false,
    this.hasReachedEnd = false,
  });

  /// Copies [state], overriding only what is passed.
  BlocStatePokedex.from(
    BlocStatePokedex state, {
    List<ModelPokemon>? pokemons,
    bool? isLoading,
    bool? hasReachedEnd,
  }) : pokemons = pokemons ?? state.pokemons,
       isLoading = isLoading ?? state.isLoading,
       hasReachedEnd = hasReachedEnd ?? state.hasReachedEnd;

  /// The pokemons currently on screen.
  final List<ModelPokemon> pokemons;

  /// Whether a load is in flight.
  final bool isLoading;

  /// Whether the API has no more pages to fetch.
  final bool hasReachedEnd;

  @override
  List<Object?> get sealedStateVars => <Object?>[
    pokemons,
    isLoading,
    hasReachedEnd,
  ];
}

/// A load is in flight; [pokemons] still holds the previous list.
final class BlocStatePokedexLoading extends BlocStatePokedex {
  /// Keeps [state]'s list (or overrides it) while flipping [isLoading] on.
  BlocStatePokedexLoading.from(super.state, {super.pokemons})
    : super.from(isLoading: true);

  @override
  List<Object?> get finalStateVars => const <Object?>[];
}

/// Nothing loaded yet: the state the cubit starts on.
final class BlocStatePokedexInitial extends BlocStatePokedex {
  /// Const constructor — the cubit's initial state.
  const BlocStatePokedexInitial() : super();

  @override
  List<Object?> get finalStateVars => const <Object?>[];
}

/// The list loaded successfully.
final class BlocStatePokedexLoaded extends BlocStatePokedex {
  /// Emits [pokemons] over whatever [state] already held.
  BlocStatePokedexLoaded.from(
    super.state, {
    super.pokemons,
    super.hasReachedEnd,
  }) : super.from(isLoading: false);

  @override
  List<Object?> get finalStateVars => const <Object?>[];
}

/// A single pokemon's detail loaded (list + detail fields).
final class BlocStatePokedexDetailLoaded extends BlocStatePokedex {
  /// Emits [pokemon] as the detail, keeping [state]'s list.
  BlocStatePokedexDetailLoaded.from(super.state, {required this.pokemon})
    : super.from(isLoading: false);

  /// The detail that was loaded.
  final ModelPokemon pokemon;

  @override
  List<Object?> get finalStateVars => <Object?>[pokemon];
}

/// Base of the failures: every one exposes a user-facing [message].
sealed class BlocStatePokedexError extends BlocStatePokedex {
  /// Keeps [state]'s list and stops the loading indicator.
  BlocStatePokedexError.from(super.state) : super.from(isLoading: false);

  /// What went wrong, ready to render.
  String get message;

  @override
  List<Object?> get sealedStateVars => <Object?>[
    ...super.sealedStateVars,
    message,
  ];
}

/// The repository threw: [exception] and [stackTrace] carry the detail.
final class BlocStatePokedexErrorUnknown extends BlocStatePokedexError {
  /// Keeps [state]'s list and records what the repository threw.
  BlocStatePokedexErrorUnknown.from(
    super.state, {
    required this.exception,
    required this.stackTrace,
  }) : super.from();

  @override
  String get message => 'Unknown error: $exception';

  /// What the repository threw.
  final Exception exception;

  /// Where it was thrown.
  final StackTrace stackTrace;

  @override
  List<Object?> get finalStateVars => <Object?>[exception, stackTrace];
}
