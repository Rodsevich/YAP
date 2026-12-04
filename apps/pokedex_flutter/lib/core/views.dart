import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';

import 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

/// Design width of the mobile breakpoint. Declared once: the views size
/// themselves against it and the app reports it in `designWidths`, which is
/// what the `.w`/`.h`/`.r` suffixes scale by.
const double dpMobileWidth = 360;

/// Design width of the desktop breakpoint.
const double dpDesktopWidth = 1280;

sealed class _DpView extends OfView<AppLocalizations> {
  const _DpView({super.key});

  @override
  AppLocalizations getL10nFromBuildContext(BuildContext context) =>
      AppLocalizations.of(context);
}

/// The phone-sized half of a page: what a DpPage shows
/// below the mobile breakpoint.
abstract base class DpViewMobile extends _DpView {
  /// Const constructor so views can be built as constants.
  const DpViewMobile({super.key});

  @override
  Size get layoutSize => const Size.fromWidth(dpMobileWidth);

  /// Envuelve el contenido de toda superficie móvil en un [SafeArea] para que
  /// no quede bajo la barra de estado, el notch o el indicador de inicio.
  /// Compone bien con un `AppBar` o una barra de navegación: los insets que el
  /// shell ya consumió quedan en cero, así que no duplica márgenes. Usa el hook
  /// [OfView.wrap] (ofde >= 0.1.1), así no reimplementa `build`.
  @override
  Widget wrap(BuildContext context, Widget child) => SafeArea(child: child);
}

/// The wide half of a page: what a DpPage shows above
/// the desktop breakpoint.
abstract base class DpViewDesktop extends _DpView {
  /// Const constructor so views can be built as constants.
  const DpViewDesktop({super.key});

  @override
  Size get layoutSize => const Size.fromWidth(dpDesktopWidth);
}
