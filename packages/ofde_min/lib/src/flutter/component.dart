import 'package:material_ui/material_ui.dart' show Theme, ThemeData;
import 'package:flutter/widgets.dart'
    show BuildContext, Semantics, StatefulWidget, StatelessWidget, Widget;
import 'package:meta/meta.dart' show protected, visibleForTesting;
import 'package:ofde/src/flutter/liquid_design.dart' show OfScale;

/// {@template docs_component}
/// A reusable piece of the app's design system — what every `*.component.dart`
/// under a `components/` directory declares. Not a full-screen `OfPage` route
/// nor a breakpoint-specific `OfView`: a component composes into those.
///
/// Like `OfView`, it builds through [buildOptimized] instead of `build`, so the
/// l10n object and the `ThemeData` arrive already resolved from the context —
/// a design-system component shouldn't re-derive what the theme already gives.
/// {@endtemplate}
abstract base class OfComponent<L10n> extends StatelessWidget {
  /// {@macro docs_component}
  const OfComponent({super.key});

  @override
  @protected
  @visibleForTesting
  Widget build(BuildContext context) {
    // Same reason as OfView: a const component would otherwise freeze the
    // layout factor it was first built with.
    OfScale.dependOn(context);
    final l10n = getL10nFromBuildContext(context);
    final built = buildOptimized(context, l10n, Theme.of(context));
    final label = semanticsLabel(l10n);

    return wrap(
      context,
      label == null ? built : Semantics(label: label, child: built),
    );
  }

  /// The screen-reader label for this component, or `null` when the component
  /// is decorative or its children already carry their own semantics.
  ///
  /// Override it on anything a user can act on: a reader announcing "button"
  /// with no name is the accessibility equivalent of an unlabelled control.
  /// The label arrives through [l10n] on purpose — a hardcoded string here
  /// would ship untranslated to every locale, and `no_hardcoded_strings`
  /// already treats `semanticLabel` as user-facing text.
  @protected
  String? semanticsLabel(L10n l10n) => null;

  /// Hook to wrap the built component before it goes into the tree (a
  /// `RepaintBoundary`, an extra `Semantics` boundary, …). The identity by
  /// default, so overriding it is opt-in and subclasses can decorate the
  /// component without reimplementing [build] (which is `@visibleForTesting`:
  /// calling it from another library trips a lint).
  ///
  /// It wraps *outside* the [semanticsLabel] node, so overriding it does not
  /// drop the label.
  @protected
  Widget wrap(BuildContext context, Widget child) => child;

  /// Implement this method to extract the localization object from the
  /// [BuildContext] of the [OfComponent].
  L10n getL10nFromBuildContext(BuildContext context);

  /// Instead of overriding [build], override this method that facilitates the
  /// usage of l10n labels and theming (something almost always needed in a
  /// design-system component).
  Widget buildOptimized(
    /// The regular [BuildContext] of every Flutter widget
    BuildContext context,

    /// The localization object extracted from the [BuildContext]. Easing the
    /// process of getting the l10n object from the `context`
    L10n l10n,

    /// The theme data extracted from the [BuildContext]. Easing the process of
    /// getting the theme data from the `context`
    ThemeData themeData,
  );
}

/// Stateful counterpart of [OfComponent]. Extend this instead of
/// [StatefulWidget] directly; its `State` still extends Flutter's own
/// `State<T>` as usual — only the widget half needs to route through ofde.
///
// ponytail: no `buildOptimized` twin for the `State` half — a `State` already
// reaches `Theme.of(context)` in one line. Add an `OfComponentState` base if
// that l10n/theming preamble ever shows up in more than a couple of states.
abstract base class OfStatefulComponent extends StatefulWidget {
  /// {@macro docs_component}
  const OfStatefulComponent({super.key});
}
