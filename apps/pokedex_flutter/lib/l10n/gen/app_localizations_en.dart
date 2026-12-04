// dart format off
// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get pokedexTitle => 'Pokedex';

  @override
  String get pokemonDetailTitle => 'Pokemon detail';

  @override
  String errorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get retry => 'Retry';

  @override
  String get goBack => 'Go back';

  @override
  String get evolve => 'Evolve!';

  @override
  String authFailed(String error) {
    return 'Authentication failed: $error';
  }
}
