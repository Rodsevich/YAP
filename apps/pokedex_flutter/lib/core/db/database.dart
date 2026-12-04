import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:pokedex_flutter/core/db/pokemon_tables.dart';
import 'package:pokedex_flutter/core/db/tables.dart';

export 'package:pokedex_flutter/core/db/pokemon_tables.dart';

part 'database.drift.dart';

/// The app's local Drift database.
@DriftDatabase(
  tables: <Type>[AppSettings, CachedPokemons, CachedPokemonDetails],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database, or wraps [e] (tests pass an in-memory executor).
  AppDatabase([QueryExecutor? e]) : super(e ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (Migrator m, int from, int to) async {
      // v2 adds the pokemon cache; old installs just get the new tables.
      if (from < 2) {
        await m.createTable(cachedPokemons);
        await m.createTable(cachedPokemonDetails);
      }
    },
  );
}

/// Opens the platform's database: a file under the documents directory on
/// native, sqlite3 compiled to WebAssembly on the web.
///
/// `drift_flutter` keeps this free of `dart:io`/`dart:ffi`, so the app still
/// compiles for the web. The web assets are fetched into `web/` by the brick's
/// post-gen hook; re-download them into `web/` from
/// `github.com/simolus3/sqlite3.dart/releases` (`sqlite3.wasm`) and
/// `github.com/simolus3/drift/releases` (`drift_worker.js`).
QueryExecutor _openConnection() => driftDatabase(
  name: 'pokedex_app',
  web: DriftWebOptions(
    sqlite3Wasm: Uri.parse('sqlite3.wasm'),
    driftWorker: Uri.parse('drift_worker.js'),
  ),
);
