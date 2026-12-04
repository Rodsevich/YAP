// dart format off
// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get pokedexTitle => 'Pokedex';

  @override
  String get pokemonDetailTitle => 'Detalle del pokemon';

  @override
  String errorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get refresh => 'Actualizar';

  @override
  String get retry => 'Reintentar';

  @override
  String get goBack => 'Volver';

  @override
  String get evolve => '¡Evolucionar!';

  @override
  String authFailed(String error) {
    return 'Falló la autenticación: $error';
  }
}
