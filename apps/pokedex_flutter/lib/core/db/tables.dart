import 'package:drift/drift.dart';

/// The single row holding the user's app-wide settings.
class AppSettings extends Table {
  /// Row id; the app only ever writes row 1.
  IntColumn get id => integer().autoIncrement()();

  /// Language code of the locale the user picked, or null to follow the system.
  TextColumn get locale => text().nullable()();

  /// Index into `ThemeMode.values`.
  IntColumn get themeMode => integer().withDefault(const Constant<int>(0))();

  /// The user's text-scale preference (1 = the system's own scale).
  RealColumn get textScaleFactor =>
      real().withDefault(const Constant<double>(1))();

  /// The active `OfThemeSpec`, JSON-encoded, or null for the app default.
  TextColumn get themeSpecJson => text().nullable()();
}
