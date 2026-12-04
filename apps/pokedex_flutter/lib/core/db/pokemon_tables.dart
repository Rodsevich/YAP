import 'package:drift/drift.dart';

/// One row per pokemon summary shown in the list, as fetched from PokéAPI.
///
/// The list endpoint doesn't include images, so the thumbnail url is derived
/// from the pokedex number (see `RepoPokedex`) and stored here too: offline
/// the list renders without any extra request.
class CachedPokemons extends Table {
  /// Pokedex number (1..N); primary key.
  IntColumn get id => integer()();

  /// Pokemon name, e.g. `bulbasaur`.
  TextColumn get name => text()();

  /// Thumbnail url resolved from the pokedex number.
  TextColumn get imageUrl => text()();

  /// Offset of the page this row was fetched in; lets the cubit know which
  /// pages are already cached.
  IntColumn get pageOffset => integer()();

  /// When the row was cached (epoch ms); used for cache invalidation.
  IntColumn get cachedAt => integer()();

  @override
  Set<Column> get primaryKey => <Column>{id};
}

/// One row per pokemon detail, JSON-encoded from the PokéAPI detail payload.
class CachedPokemonDetails extends Table {
  /// Pokedex number; primary key.
  IntColumn get id => integer()();

  /// The raw PokéAPI `/pokemon/{id}` JSON, so the detail screen can render
  /// offline exactly what the API returns online.
  TextColumn get payloadJson => text()();

  /// When the row was cached (epoch ms).
  IntColumn get cachedAt => integer()();

  @override
  Set<Column> get primaryKey => <Column>{id};
}
