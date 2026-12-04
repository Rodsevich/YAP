import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

/// Base de los componentes reutilizables del design system de la app: lo que
/// declara cada `*.component.dart` dentro de `lib/components/`. No es una página
/// (`DpPage`) ni una view de breakpoint
/// (`DpViewMobile`/`Desktop`): un componente se compone
/// dentro de ellas.
///
/// Resuelve el l10n de la app una sola vez, así cada componente overridea
/// `buildOptimized(context, l10n, themeData)` y recibe ambos ya listos en lugar
/// de reimplementar `build`.
abstract base class DpComponent extends OfComponent<AppLocalizations> {
  /// Const constructor so components can be built as constants.
  const DpComponent({super.key});

  @override
  AppLocalizations getL10nFromBuildContext(BuildContext context) =>
      AppLocalizations.of(context);
}

/// Contraparte stateful de [DpComponent]: su `State`
/// construye como cualquier `State` de Flutter.
abstract base class DpStatefulComponent extends OfStatefulComponent {
  /// Const constructor so components can be built as constants.
  const DpStatefulComponent({super.key});
}
