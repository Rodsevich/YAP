import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'theme_tokens.tailor.dart';

/// {@template of_theme_tokens}
/// Design tokens that live inside [ThemeData] as a [ThemeExtension] and that
/// Material's [ColorScheme]/[TextTheme] do not cover (spacing scale, base
/// corner radius and brand accents).
///
/// Generated with `theme_tailor` (`@TailorMixin`): the mixin provides
/// `copyWith`, `==`/`hashCode` and — crucially — `lerp`, which makes theme
/// changes animate smoothly (used by `OfAnimatedTheme`).
///
/// Produced by `OfThemeBuilder` from an `OfThemeSpec`. Widgets read it through
/// [OfThemeTokensContext.tokens] and must never hardcode these values.
/// {@endtemplate}
@TailorMixin()
class OfThemeTokens extends ThemeExtension<OfThemeTokens>
    with _$OfThemeTokensTailorMixin {
  /// {@macro of_theme_tokens}
  const OfThemeTokens({
    required this.spacing,
    required this.radius,
    required this.brand,
  });

  /// Base spacing unit; the [spacingXs]–[spacingXl] scale derives from it.
  @override
  final double spacing;

  /// Base corner radius used across components.
  @override
  final double radius;

  /// Extra brand accent color not represented by the [ColorScheme].
  @override
  final Color brand;
}

/// Derived spacing scale. Kept as an extension (not fields) so `theme_tailor`
/// treats only [OfThemeTokens.spacing] as a themeable property and the scale
/// stays a pure function of it.
extension OfThemeSpacingScale on OfThemeTokens {
  /// Extra-small spacing (half the base unit).
  double get spacingXs => spacing * 0.5;

  /// Small spacing (one base unit).
  double get spacingSm => spacing;

  /// Medium spacing (two base units).
  double get spacingMd => spacing * 2;

  /// Large spacing (three base units).
  double get spacingLg => spacing * 3;

  /// Extra-large spacing (four base units).
  double get spacingXl => spacing * 4;
}

/// Convenience access to [OfThemeTokens] (and common theme slots) from a
/// [BuildContext]. Prefer these over reaching into `Theme.of(context)` by hand.
extension OfThemeTokensContext on BuildContext {
  /// The active [OfThemeTokens] attached to the current [ThemeData].
  OfThemeTokens get tokens => Theme.of(this).extension<OfThemeTokens>()!;

  /// Shorthand for the active [ColorScheme].
  ColorScheme get colors => Theme.of(this).colorScheme;

  /// Shorthand for the active [TextTheme].
  TextTheme get text => Theme.of(this).textTheme;
}
