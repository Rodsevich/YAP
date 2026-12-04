import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart' show Locale, ThemeMode;
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/core/db/database.dart';

/// Persists non-theming settings (locale, text scale) in the local database.
class DpSettingsRepository implements AppSettingsRepository {
  /// Creates the repository backed by [_database].
  DpSettingsRepository(this._database);
  final AppDatabase _database;

  @override
  Stream<BlocSettingsState> get watchSettings => _database
      .select(_database.appSettings)
      .watchSingleOrNull()
      .map(
        (AppSetting? s) => BlocSettingsState(
          locale: s?.locale != null ? Locale(s!.locale!) : null,
          textScaleFactor: s?.textScaleFactor ?? 1.0,
        ),
      );

  @override
  Future<void> saveLocale(Locale locale) async {
    await _database
        .into(_database.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            id: const Value<int>(1),
            locale: Value<String>(locale.languageCode),
          ),
        );
  }

  @override
  Future<void> saveTextScaleFactor(double textScaleFactor) async {
    await _database
        .into(_database.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            id: const Value<int>(1),
            textScaleFactor: Value<double>(textScaleFactor),
          ),
        );
  }
}

/// Persists the active theme spec + mode in the local database.
class DpThemeRepository extends OfThemeRepository {
  /// Creates the repository backed by [_database].
  DpThemeRepository(this._database);
  final AppDatabase _database;

  @override
  Stream<OfPersistedTheme> get watchTheme => _database
      .select(_database.appSettings)
      .watchSingleOrNull()
      .map(
        (AppSetting? s) => (
          spec: s?.themeSpecJson != null
              ? OfThemeSpec.fromJson(
                  jsonDecode(s!.themeSpecJson!) as Map<String, dynamic>,
                )
              : null,
          mode: s?.themeMode != null
              ? ThemeMode.values[s!.themeMode]
              : ThemeMode.system,
        ),
      );

  @override
  Future<void> saveSpec(OfThemeSpec spec) async {
    await _database
        .into(_database.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            id: const Value<int>(1),
            themeSpecJson: Value<String>(jsonEncode(spec.toJson())),
          ),
        );
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    await _database
        .into(_database.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            id: const Value<int>(1),
            themeMode: Value<int>(mode.index),
          ),
        );
  }
}
