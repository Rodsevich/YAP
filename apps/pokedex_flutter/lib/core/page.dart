import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

/// Base of every full screen the router can push. A page composes views
/// ([DpViewMobile] / [DpViewDesktop]) and components.
abstract base class DpPage extends OfPage<AppLocalizations> {
  /// Const constructor so pages can be built as constants.
  const DpPage({super.key});
}
