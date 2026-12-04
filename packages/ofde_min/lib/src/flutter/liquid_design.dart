import 'package:flutter/widgets.dart'
    show BuildContext, InheritedWidget, MediaQuery, StatelessWidget, Widget, Size;
import 'package:meta/meta.dart' show visibleForTesting;

/// The factor the layout suffixes (`.w`, `.h`, `.r`) multiply by.
///
/// It is a function of the window width and the app's design widths — nothing
/// else. [OfScaleScope], mounted once above the app by `OfMaterialApp`, is the
/// only writer: it resolves the active design width the same way a page picks
/// its view (the widest one that fits, the narrowest when none does) and
/// divides the real width by it. A layout designed at 360 shown on a 400-wide
/// window therefore scales by `1.11`.
///
/// The ratio is **clamped**, and that clamp is load-bearing rather than
/// cosmetic: with design widths of 360 and 1280, a 1000-wide window resolves
/// to the *360* one and the raw ratio would be `2.78` — every padding and
/// radius almost tripled. The bounds keep the scaling in the range where it
/// helps instead of destroying the layout.
///
/// Defaults to `1`, so anything built outside a scope — a bare widget test, a
/// component mounted directly — behaves exactly as an unscaled layout.
abstract final class OfScale {
  /// Default lower bound of the scaling range.
  static const double defaultMinFactor = 0.85;

  /// Default upper bound of the scaling range.
  static const double defaultMaxFactor = 1.25;

  static double _factor = 1;

  /// Current scaling factor.
  static double get factor => _factor;

  static Size currentSize = Size.zero;

  /// Recomputes [factor] for a window [width] against [designWidths].
  ///
  /// An empty [designWidths] or a non-positive [width] falls back to `1`
  /// instead of dividing by zero.
  static void setForWindow({
    required double width,
    required List<double> designWidths,
    double minFactor = defaultMinFactor,
    double maxFactor = defaultMaxFactor,
  }) {
    final designWidth = activeDesignWidth(designWidths, width);
    if (designWidth <= 0 || width <= 0) {
      _factor = 1;
      return;
    }
    _factor = (width / designWidth).clamp(minFactor, maxFactor);
  }

  /// The widest entry of [designWidths] that fits [width], falling back to the
  /// narrowest when none does — which is what happens on the first frame,
  /// where the reported width can be 0.
  ///
  /// Mirrors the rule `OfPage.processViewFor` applies to views; the two are
  /// kept apart because that one also has to resolve ties by declaration
  /// order. Change both if the rule ever changes.
  static double activeDesignWidth(List<double> designWidths, double width) {
    if (designWidths.isEmpty) return 0;
    var narrowest = designWidths.first;
    double? best;
    for (final candidate in designWidths) {
      if (candidate < narrowest) narrowest = candidate;
      if (candidate <= width && (best == null || candidate > best)) {
        best = candidate;
      }
    }
    return best ?? narrowest;
  }

  /// Subscribes [context] to factor changes, so whatever builds with it is
  /// invalidated when the window resolves to a different factor.
  ///
  /// Without this, a `const` view is never rebuilt — `OfPage.build` returns
  /// the same instance — and keeps rendering the factor it was first built
  /// with. `OfView` and `OfComponent` call it for you; a hand-rolled widget
  /// that reads the suffixes and wants to follow a resize should too.
  static void dependOn(BuildContext context) {
    context.dependOnInheritedWidgetOfExactType<_OfScaleData>();
  }

  /// Restores the neutral factor.
  ///
  /// Tests that assert on scaled values should call this in their teardown so
  /// a factor cannot leak into the next case. Exported for app test suites,
  /// not for production code.
  @visibleForTesting
  static void reset() => _factor = 1;
}

/// Keeps [OfScale.factor] in sync with the window it is mounted in.
///
/// `OfMaterialApp` mounts one above the whole app, so it is the single writer
/// of the factor.
///
/// It reads the width from `MediaQuery`, not from a `LayoutBuilder`, and that
/// choice is the point. A `LayoutBuilder` resolves during **layout**, which
/// comes after the build phase: on a resize every descendant that depends on
/// `MediaQuery` would rebuild *before* the factor was updated, and render one
/// frame behind. Reading `MediaQuery` here makes this widget rebuild first —
/// it sits above them — so the factor is current for the whole build phase,
/// and therefore for the layout phase too. That is what makes the suffixes
/// correct inside a lazy `itemBuilder`.
//
// ponytail: the factor stays a global so `24.w` needs no BuildContext, which
// is the whole ergonomics of the thing. The cost is that reacting to a resize
// takes a subscription (`OfScale.dependOn`) — `OfView` and `OfComponent` do it
// for you, but a widget that reads the suffixes outside that path and never
// rebuilds keeps its first value. Going fully context-based
// (`context.scaled(24)`) is the only way to make that impossible, and it costs
// every call site.
class OfScaleScope extends StatelessWidget {
  /// Creates the scope that owns [OfScale.factor].
  const OfScaleScope({
    required this.designWidths,
    required this.child,
    this.minFactor = OfScale.defaultMinFactor,
    this.maxFactor = OfScale.defaultMaxFactor,
    super.key,
  });

  /// The design widths this app declares, in any order.
  final List<double> designWidths;

  /// Lower bound of the scaling range.
  final double minFactor;

  /// Upper bound of the scaling range.
  final double maxFactor;

  /// The app below this scope.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    OfScale.currentSize = size;
    OfScale.setForWindow(
      width: size.width,
      designWidths: designWidths,
      minFactor: minFactor,
      maxFactor: maxFactor,
    );
    // Published as an inherited value as well as written to the global, so
    // subscribers get invalidated when it changes. The global is what keeps
    // `24.w` free of a BuildContext; the inherited value is what makes a
    // `const` view rebuild after a resize.
    return _OfScaleData(
      factor: OfScale.factor,
      currentSize: size,
      child: child,
    );
  }
}

/// Carries the current factor down the tree so subscribers can be invalidated.
class _OfScaleData extends InheritedWidget {
  const _OfScaleData({
    required this.factor,
    required this.currentSize,
    required super.child,
  });

  final double factor;
  final Size currentSize;

  @override
  bool updateShouldNotify(_OfScaleData oldWidget) =>
      oldWidget.factor != factor || oldWidget.currentSize != currentSize;
}

/// Relative size units for layout values.
///
/// `24.w` reads "24 at the app's design width", scaled by [OfScale.factor] for
/// the window it actually got.
///
/// Use them for geometry that has no theme token — an image box, an
/// illustration height. Spacing and radii come from `context.tokens`
/// (`spacingMd`, `radius`), which are part of the theme and deliberately do
/// **not** scale. Typography comes from `context.text`.
extension LiquidDesign on num {
  /// Width scaled by [OfScale.factor].
  double get w => toDouble() * OfScale.factor;

  /// Height scaled by [OfScale.factor].
  ///
  /// Scales by the *width* ratio: design widths are widths, so there is no
  /// vertical ratio to apply, and scaling both axes by the same factor is what
  /// keeps proportions intact.
  double get h => toDouble() * OfScale.factor;

  /// Radius scaled by [OfScale.factor].
  double get r => toDouble() * OfScale.factor;
}
