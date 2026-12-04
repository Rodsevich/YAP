import 'package:flutter/widgets.dart';
import 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

export 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

/// Shortcut to the localizations from any [BuildContext].
extension AppLocalizationsX on BuildContext {
  /// The app's localized strings for this context's locale.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
