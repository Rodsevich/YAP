import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/src/theming/theme_spec.dart';
import 'package:ofde/src/theming/theme_tokens.dart';

/// Resolves the [TextTheme] for a given [OfThemeSpec].
///
/// `ofde` ships a default resolver that only applies a bundled family name.
/// Apps that want `google_fonts` (or any other source) provide their own
/// resolver — that is why `ofde` does not depend on `google_fonts`.
typedef OfFontResolver =
    TextTheme Function(OfThemeSpec spec, TextTheme base, Brightness brightness);

/// {@template of_theme_builder}
/// Turns a serializable [OfThemeSpec] into a fully resolved [ThemeData].
///
/// Built on top of `flex_color_scheme` for the [ColorScheme] and component
/// sub-themes, applies the typography via an [OfFontResolver], and attaches the
/// semantic [OfThemeTokens] as a [ThemeExtension] so they animate on changes.
/// {@endtemplate}
abstract final class OfThemeBuilder {
  /// Default font resolver: applies [OfThemeSpec.fontFamily] as a flat family
  /// (works for families bundled in `pubspec.yaml`). Returns [base] untouched
  /// when no family is set.
  static TextTheme defaultFontResolver(
    OfThemeSpec spec,
    TextTheme base,
    Brightness brightness,
  ) {
    final family = spec.fontFamily;
    if (family == null) return base;
    return base.apply(fontFamily: family);
  }

  /// Builds the [ThemeData] for [spec] at the given [brightness].
  static ThemeData build(
    OfThemeSpec spec,
    Brightness brightness, {
    OfFontResolver? fontResolver,
  }) {
    final colors = FlexSchemeColor.from(
      primary: Color(spec.primary ?? spec.seed),
      secondary: spec.secondary == null ? null : Color(spec.secondary!),
      tertiary: spec.tertiary == null ? null : Color(spec.tertiary!),
      error: spec.error == null ? null : Color(spec.error!),
      brightness: brightness,
    );

    final flex = brightness == Brightness.light
        ? FlexColorScheme.light(
            colors: colors,
            surfaceMode: spec.surfaceMode,
            blendLevel: spec.blendLevel,
            keyColors: const FlexKeyColors(),
            subThemesData: FlexSubThemesData(
              defaultRadius: spec.borderRadius,
              useMaterial3Typography: true,
            ),
          )
        : FlexColorScheme.dark(
            colors: colors,
            surfaceMode: spec.surfaceMode,
            blendLevel: spec.blendLevel,
            keyColors: const FlexKeyColors(),
            subThemesData: FlexSubThemesData(
              defaultRadius: spec.borderRadius,
              useMaterial3Typography: true,
            ),
          );

    final theme = flex.toTheme;
    final resolver = fontResolver ?? defaultFontResolver;
    final textTheme = _applySizes(
      resolver(spec, theme.textTheme, brightness),
      spec.textSizes,
    ).apply(fontSizeFactor: spec.textScale);

    return theme.copyWith(
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[
        OfThemeTokens(
          spacing: spec.spacingUnit,
          radius: spec.borderRadius,
          brand: Color(spec.primary ?? spec.seed),
        ),
      ],
    );
  }

  /// Writes the per-slot [sizes] onto [base], leaving every other text-style
  /// property untouched. Applied before [OfThemeSpec.textScale] so the scale
  /// composes as a uniform multiplier on top of the per-slot base sizes.
  static TextTheme _applySizes(TextTheme base, OfTextSizes sizes) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(fontSize: sizes.displayLarge),
      displayMedium: base.displayMedium?.copyWith(
        fontSize: sizes.displayMedium,
      ),
      displaySmall: base.displaySmall?.copyWith(fontSize: sizes.displaySmall),
      headlineLarge: base.headlineLarge?.copyWith(
        fontSize: sizes.headlineLarge,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontSize: sizes.headlineMedium,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontSize: sizes.headlineSmall,
      ),
      titleLarge: base.titleLarge?.copyWith(fontSize: sizes.titleLarge),
      titleMedium: base.titleMedium?.copyWith(fontSize: sizes.titleMedium),
      titleSmall: base.titleSmall?.copyWith(fontSize: sizes.titleSmall),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: sizes.bodyLarge),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: sizes.bodyMedium),
      bodySmall: base.bodySmall?.copyWith(fontSize: sizes.bodySmall),
      labelLarge: base.labelLarge?.copyWith(fontSize: sizes.labelLarge),
      labelMedium: base.labelMedium?.copyWith(fontSize: sizes.labelMedium),
      labelSmall: base.labelSmall?.copyWith(fontSize: sizes.labelSmall),
    );
  }
}
