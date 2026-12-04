import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:pokeapi/model/pokemon/pokemon.dart' as api;
import 'package:pokedex_flutter/core/db/database.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.entity.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.mappr.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.repo.dart';

/// Max wait for a cache operation before giving up on it.
const Duration _cacheTimeout = Duration(seconds: 3);

/// Drift-backed offline cache for the pokedex feature.
///
/// Persists fetched pages and details so the cubit can emit cached data
/// instantly (and work offline) before the network answers.
///
/// WARNING: every operation runs under a timeout because the Drift web
/// worker (sqlite3.wasm + drift_worker.js) can occasionally hang or never
/// resolve, which would otherwise freeze the caller forever. On web these
/// calls may fail with a [TimeoutException] where native would succeed;
/// callers must treat a cache failure as non-fatal.
class CachePokedex {
  /// Builds the cache over the local [database].
  CachePokedex(this.database);

  /// The local Drift database backing the offline cache.
  final AppDatabase database;

  final MapprPokedex _mappr = MapprPokedex();

  /// Runs [operation] bounded by [_cacheTimeout]. See the class doc for why.
  Future<T> _withTimeout<T>(Future<T> Function() operation) =>
      operation().timeout(_cacheTimeout);

  /// Cached summaries for the page starting at [offset], or an empty list.
  ///
  /// May throw on web (see class doc); treat as non-fatal.
  Future<List<ModelPokemon>> pokemons({required int offset}) =>
      _withTimeout<List<ModelPokemon>>(() async {
        final List<CachedPokemon> rows = await (database.select(
          database.cachedPokemons,
        )..where((CachedPokemons tbl) => tbl.pageOffset.equals(offset))).get();
        return _mappr
            .convertIterable<EntityPokemon, ModelPokemon>(
              rows.map(_entityFromRow),
            )
            .toList();
      });

  /// Replaces the cached rows of the page starting at [offset].
  ///
  /// May throw on web (see class doc); treat as non-fatal.
  Future<void> savePokemons(List<ModelPokemon> models, {required int offset}) =>
      _withTimeout<void>(() async {
        await database.batch((Batch b) {
          b
            ..deleteWhere(
              database.cachedPokemons,
              (CachedPokemons tbl) => tbl.pageOffset.equals(offset),
            )
            ..insertAll(
              database.cachedPokemons,
              models
                  .map(
                    (ModelPokemon m) => CachedPokemonsCompanion.insert(
                      id: Value(m.id),
                      name: m.name,
                      imageUrl: m.imageUrl,
                      pageOffset: offset,
                      cachedAt: DateTime.now().millisecondsSinceEpoch,
                    ),
                  )
                  .toList(),
            );
        });
      });

  /// Cached detail for [id], or null when it was never fetched.
  ///
  /// May throw on web (see class doc); treat as non-fatal.
  Future<ModelPokemon?> pokemonDetail(int id) =>
      _withTimeout<ModelPokemon?>(() async {
        final CachedPokemonDetail? row =
            await (database.select(database.cachedPokemonDetails)
                  ..where((CachedPokemonDetails tbl) => tbl.id.equals(id)))
                .getSingleOrNull();
        if (row == null) {
          return null;
        }
        return _mappr.convert<EntityPokemon, ModelPokemon>(
          _entityFromDetailJson(row.payloadJson),
        );
      });

  /// Persists the detail of [id].
  ///
  /// May throw on web (see class doc); treat as non-fatal.
  Future<void> savePokemonDetail(int id, ModelPokemon model) =>
      _withTimeout<void>(() async {
        await database
            .into(database.cachedPokemonDetails)
            .insertOnConflictUpdate(
              CachedPokemonDetailsCompanion.insert(
                id: Value<int>(id),
                payloadJson: _detailJsonFromModel(model),
                cachedAt: DateTime.now().millisecondsSinceEpoch,
              ),
            );
      });

  EntityPokemon _entityFromRow(CachedPokemon row) =>
      EntityPokemon(id: row.id, name: row.name, imageUrl: row.imageUrl);

  EntityPokemon _entityFromDetailJson(String payloadJson) {
    final api.Pokemon pokemon = api.Pokemon.fromJson(
      jsonDecode(payloadJson) as Map<String, dynamic>,
    );
    return EntityPokemon(
      id: pokemon.id ?? 0,
      name: pokemon.name ?? '',
      imageUrl: pokemon.sprites?.frontDefault ?? artworkUrl(pokemon.id ?? 0),
      types: (pokemon.types ?? const <api.Types>[])
          .map((api.Types t) => t.type?.name ?? '')
          .where((String n) => n.isNotEmpty)
          .toList(),
      height: pokemon.height,
      weight: pokemon.weight,
      stats: (pokemon.stats ?? const <api.Stats>[])
          .map(
            (api.Stats s) => EntityPokemonStat(
              name: s.stat?.name ?? '',
              value: s.baseStat ?? 0,
            ),
          )
          .toList(),
    );
  }

  String _detailJsonFromModel(
    ModelPokemon model,
  ) => // Re-encode the fields the UI needs so the cache row is self-contained.
  jsonEncode(<String, dynamic>{
    'id': model.id,
    'name': model.name,
    'height': model.height,
    'weight': model.weight,
    'sprites': <String, dynamic>{'front_default': model.imageUrl},
    'types': model.types
        .map((String name) => <String, dynamic>{'name': name})
        .toList(),
    'stats': model.stats
        .map(
          (ModelPokemonStat stat) => <String, dynamic>{
            'base_stat': stat.value,
            'stat': <String, dynamic>{'name': stat.name},
          },
        )
        .toList(),
  });
}
