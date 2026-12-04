import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter/core/bloc/bloc_base.dart';
import 'package:pokedex_flutter/core/db/pokedex_cache.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.repo.dart';

part 'cubit.pokedex.state.dart';

/// Owns the pokedex list state: emits the cached page first (instant, works
/// offline) and then the fresh API page, paginating with infinite scroll.
final class CubitPokedex extends Cubit<BlocStatePokedex> {
  /// Wires the cubit to its [repository] and [cache].
  CubitPokedex({required this.repository, required this.cache})
    : super(const BlocStatePokedexInitial());

  /// The data-layer door this cubit reads pokemons through.
  final RepoPokedex repository;

  /// The offline cache this cubit replays before hitting the network.
  final CachePokedex cache;

  /// Offset of the next page to fetch.
  int _nextOffset = 0;

  /// Whether the API reported no more pages.
  bool _hasReachedEnd = false;

  /// Whether a page load is in flight (guards double-triggered scrolls).
  bool _isLoadingPage = false;

  /// Loads the first page: emits the cached rows immediately, then the fresh
  /// API data. [isRetrying] skips the cache read after a failure.
  Future<void> loadFirstPage({bool isRetrying = false}) async {
    try {
      _nextOffset = 0;
      _hasReachedEnd = false;
      emit(BlocStatePokedexLoading.from(state, pokemons: const <ModelPokemon>[]));

      if (!isRetrying) {
        try {
          final List<ModelPokemon> cached = await cache.pokemons(offset: 0);
          if (cached.isNotEmpty) {
            emit(BlocStatePokedexLoaded.from(state, pokemons: cached));
          }
        } catch (_) {
          // Cache miss/failure is not fatal: fall through to the network fetch.
        }
      }

      await _loadNextPage();
    } on Exception catch (e, st) {
      emit(BlocStatePokedexErrorUnknown.from(state, exception: e, stackTrace: st));
    }
  }

  /// Loads the next page (infinite scroll). No-op while a page is loading or
  /// when the API already said there is nothing more.
  Future<void> loadNextPage() async {
    if (_isLoadingPage || _hasReachedEnd) {
      return;
    }
    await _loadNextPage();
  }

  Future<void> _loadNextPage() async {
    _isLoadingPage = true;

    try {
      final List<ModelPokemon> page = await repository.fetchPokemons(offset: _nextOffset);
      unawaited(cache.savePokemons(page, offset: _nextOffset));
      _nextOffset += page.length;
      _hasReachedEnd = page.length < kPokemonPageSize;
      final List<ModelPokemon> merged = <ModelPokemon>{...state.pokemons, ...page}.toList();
      emit(BlocStatePokedexLoaded.from(state, pokemons: merged, hasReachedEnd: _hasReachedEnd));
    } on Exception catch (e, st) {
      // Offline or API failure: whatever the cache had stays on screen; the
      // error is surfaced only when there is nothing to show at all.
      if (state.pokemons.isEmpty) {
        emit(BlocStatePokedexErrorUnknown.from(state, exception: e, stackTrace: st));
      } else {
        emit(BlocStatePokedexLoaded.from(state, hasReachedEnd: true));
      }
    } finally {
      _isLoadingPage = false;
    }
  }

  /// Loads the detail of [id]: cached value first (instant), then the API.
  Future<void> loadDetail(int id) async {
    emit(BlocStatePokedexLoading.from(state));
    try {
      final ModelPokemon? cached = await cache.pokemonDetail(id);
      if (cached != null) {
        emit(BlocStatePokedexDetailLoaded.from(state, pokemon: cached));
      }
    } catch (_) {
      // Cache miss/failure is not fatal: fall through to the network fetch.
    }

    try {
      final ModelPokemon fresh = await repository.fetchPokemonDetail(id);
      unawaited(cache.savePokemonDetail(id, fresh));
      emit(BlocStatePokedexDetailLoaded.from(state, pokemon: fresh));
    } on Exception catch (e, st) {
      if (state is! BlocStatePokedexDetailLoaded) {
        emit(BlocStatePokedexErrorUnknown.from(state, exception: e, stackTrace: st));
      }
    }
  }
}
