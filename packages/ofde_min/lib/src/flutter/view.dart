// import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart' show Theme, ThemeData;
import 'package:flutter/widgets.dart'
    show BuildContext, Size, StatelessWidget, Widget;
import 'package:meta/meta.dart' show protected, visibleForTesting;
import 'package:ofde/src/flutter/liquid_design.dart' show OfScale;

/// {@template docs_view}
/// A [OfView] is a widget that builds in a OfPage. It's made for rendering
/// the specific resolution (e.g. mobile/tablet/desktop/... + landscape/portrait)
/// for the OfPage it's used in depending on the device's screen size.
/// {@endtemplate}
abstract base class OfView<L10n> extends StatelessWidget {
  /// {@macro docs_view}
  const OfView({super.key});

  /// A statically provided size, obtained from the parent Page
  Size get layoutSize;

  @override
  @protected
  @visibleForTesting
  Widget build(BuildContext context) {
    // Subscribe to the layout factor: a const view is otherwise never rebuilt,
    // so the `.w`/`.h`/`.r` values inside it would keep whatever the window
    // resolved to when it was first built.
    OfScale.dependOn(context);
    final l10n = getL10nFromBuildContext(context);
    final themeData = Theme.of(context);

    return wrap(
      context,
      buildOptimized(context, l10n, themeData, layoutSize, OfScale.currentSize),
    );
  }

  /// Hook para envolver la view ya construida antes de insertarla en el árbol
  /// —por ejemplo un `SafeArea` para los breakpoints mobile—. Por defecto es la
  /// identidad (sin envoltorio), así que overridearlo es opt-in y permite que
  /// las subclases decoren la view sin reimplementar [build] (que es
  /// `@visibleForTesting`, y llamarlo desde otra librería dispara un lint).
  @protected
  Widget wrap(BuildContext context, Widget child) => child;

  /// Implement this method to extract the localization object from the
  /// [BuildContext] of the [OfView].
  L10n getL10nFromBuildContext(BuildContext context);

  /// Instead of overriding [build], override this method that facilitates the
  /// usage of l10n labels, theming (something almost always needed in views)
  /// and layout sizes (given just in case for performance reason, due to
  /// already being calculated)
  Widget buildOptimized(
    /// The regular [BuildContext] of every Flutter widget
    BuildContext context,

    /// The localization object extracted from the [BuildContext]. Easing the
    /// process of getting the l10n object from the `context`
    L10n l10n,

    /// The theme data extracted from the [BuildContext]. Easing the process of
    /// getting the theme data from the `context`
    ThemeData themeData,

    /// The layout size this view is intended for
    Size layoutSize,

    /// The current size of the device screen.
    Size currentSize,
  );
}
