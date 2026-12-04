import 'package:equatable/equatable.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart' show FlexSurfaceMode;

/// Where the typographic family declared in an [OfThemeSpec] comes from.
enum OfFontSource {
  /// Resolved at runtime from the `google_fonts` package by family name.
  googleFonts,

  /// A family bundled with the app and declared in `pubspec.yaml`.
  bundled,
}

/// {@template of_text_sizes}
/// Font sizes, in logical pixels, for the fifteen Material 3 type-scale slots.
///
/// Lives inside [OfThemeSpec] as a serializable design token so apps can
/// override each slot independently; `OfThemeBuilder` applies them onto the
/// resolved `TextTheme`. Defaults match the Material 3 type scale, so a spec
/// that leaves them untouched produces the stock M3 sizes. Sizes are composed
/// with [OfThemeSpec.textScale] (a uniform multiplier applied on top).
/// {@endtemplate}
class OfTextSizes extends Equatable {
  /// {@macro of_text_sizes}
  const OfTextSizes({
    this.displayLarge = 57.0,
    this.displayMedium = 45.0,
    this.displaySmall = 36.0,
    this.headlineLarge = 32.0,
    this.headlineMedium = 28.0,
    this.headlineSmall = 24.0,
    this.titleLarge = 22.0,
    this.titleMedium = 16.0,
    this.titleSmall = 14.0,
    this.bodyLarge = 16.0,
    this.bodyMedium = 14.0,
    this.bodySmall = 12.0,
    this.labelLarge = 14.0,
    this.labelMedium = 12.0,
    this.labelSmall = 11.0,
  });

  /// Builds text sizes from their JSON representation (see [toJson]).
  factory OfTextSizes.fromJson(Map<String, dynamic> json) {
    return OfTextSizes(
      displayLarge: (json['displayLarge'] as num?)?.toDouble() ?? 57.0,
      displayMedium: (json['displayMedium'] as num?)?.toDouble() ?? 45.0,
      displaySmall: (json['displaySmall'] as num?)?.toDouble() ?? 36.0,
      headlineLarge: (json['headlineLarge'] as num?)?.toDouble() ?? 32.0,
      headlineMedium: (json['headlineMedium'] as num?)?.toDouble() ?? 28.0,
      headlineSmall: (json['headlineSmall'] as num?)?.toDouble() ?? 24.0,
      titleLarge: (json['titleLarge'] as num?)?.toDouble() ?? 22.0,
      titleMedium: (json['titleMedium'] as num?)?.toDouble() ?? 16.0,
      titleSmall: (json['titleSmall'] as num?)?.toDouble() ?? 14.0,
      bodyLarge: (json['bodyLarge'] as num?)?.toDouble() ?? 16.0,
      bodyMedium: (json['bodyMedium'] as num?)?.toDouble() ?? 14.0,
      bodySmall: (json['bodySmall'] as num?)?.toDouble() ?? 12.0,
      labelLarge: (json['labelLarge'] as num?)?.toDouble() ?? 14.0,
      labelMedium: (json['labelMedium'] as num?)?.toDouble() ?? 12.0,
      labelSmall: (json['labelSmall'] as num?)?.toDouble() ?? 11.0,
    );
  }

  /// Size of the `displayLarge` slot (largest display headline).
  final double displayLarge;

  /// Size of the `displayMedium` slot.
  final double displayMedium;

  /// Size of the `displaySmall` slot.
  final double displaySmall;

  /// Size of the `headlineLarge` slot.
  final double headlineLarge;

  /// Size of the `headlineMedium` slot.
  final double headlineMedium;

  /// Size of the `headlineSmall` slot.
  final double headlineSmall;

  /// Size of the `titleLarge` slot.
  final double titleLarge;

  /// Size of the `titleMedium` slot.
  final double titleMedium;

  /// Size of the `titleSmall` slot.
  final double titleSmall;

  /// Size of the `bodyLarge` slot (default reading body).
  final double bodyLarge;

  /// Size of the `bodyMedium` slot.
  final double bodyMedium;

  /// Size of the `bodySmall` slot.
  final double bodySmall;

  /// Size of the `labelLarge` slot.
  final double labelLarge;

  /// Size of the `labelMedium` slot.
  final double labelMedium;

  /// Size of the `labelSmall` slot (smallest label).
  final double labelSmall;

  /// Returns a copy of these sizes with the given slots replaced.
  OfTextSizes copyWith({
    double? displayLarge,
    double? displayMedium,
    double? displaySmall,
    double? headlineLarge,
    double? headlineMedium,
    double? headlineSmall,
    double? titleLarge,
    double? titleMedium,
    double? titleSmall,
    double? bodyLarge,
    double? bodyMedium,
    double? bodySmall,
    double? labelLarge,
    double? labelMedium,
    double? labelSmall,
  }) {
    return OfTextSizes(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      displaySmall: displaySmall ?? this.displaySmall,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
    );
  }

  /// JSON representation suitable for local persistence and server sync.
  Map<String, dynamic> toJson() => <String, dynamic>{
    'displayLarge': displayLarge,
    'displayMedium': displayMedium,
    'displaySmall': displaySmall,
    'headlineLarge': headlineLarge,
    'headlineMedium': headlineMedium,
    'headlineSmall': headlineSmall,
    'titleLarge': titleLarge,
    'titleMedium': titleMedium,
    'titleSmall': titleSmall,
    'bodyLarge': bodyLarge,
    'bodyMedium': bodyMedium,
    'bodySmall': bodySmall,
    'labelLarge': labelLarge,
    'labelMedium': labelMedium,
    'labelSmall': labelSmall,
  };

  @override
  List<Object?> get props => <Object?>[
    displayLarge,
    displayMedium,
    displaySmall,
    headlineLarge,
    headlineMedium,
    headlineSmall,
    titleLarge,
    titleMedium,
    titleSmall,
    bodyLarge,
    bodyMedium,
    bodySmall,
    labelLarge,
    labelMedium,
    labelSmall,
  ];
}

/// {@template of_theme_spec}
/// Serializable, semantic description of an app theme.
///
/// This is the single source of truth that gets persisted locally and on the
/// server, and that the user customizes. It is intentionally compact and made
/// of design tokens (a color seed, optional role overrides, typography and
/// shape) rather than a fully resolved `ThemeData`; the resolution to a
/// `ThemeData` is done by `OfThemeBuilder`.
///
/// Colors are stored as 32-bit ARGB integers so the whole spec is trivially
/// JSON-serializable without extra dependencies.
/// {@endtemplate}
class OfThemeSpec extends Equatable {
  /// {@macro of_theme_spec}
  const OfThemeSpec({
    required this.id,
    required this.name,
    required this.seed,
    this.primary,
    this.secondary,
    this.tertiary,
    this.error,
    this.surface,
    this.fontFamily,
    this.fontSource = OfFontSource.googleFonts,
    this.displayFamily,
    this.textScale = 1.0,
    this.textSizes = const OfTextSizes(),
    this.borderRadius = 12.0,
    this.spacingUnit = 8.0,
    this.blendLevel = 10,
    this.surfaceMode = FlexSurfaceMode.levelSurfacesLowScaffold,
  });

  /// Builds a spec from its JSON representation (see [toJson]).
  factory OfThemeSpec.fromJson(Map<String, dynamic> json) {
    return OfThemeSpec(
      id: json['id'] as String,
      name: json['name'] as String,
      seed: (json['seed'] as num).toInt(),
      primary: (json['primary'] as num?)?.toInt(),
      secondary: (json['secondary'] as num?)?.toInt(),
      tertiary: (json['tertiary'] as num?)?.toInt(),
      error: (json['error'] as num?)?.toInt(),
      surface: (json['surface'] as num?)?.toInt(),
      fontFamily: json['fontFamily'] as String?,
      fontSource: OfFontSource.values.byName(
        (json['fontSource'] as String?) ?? OfFontSource.googleFonts.name,
      ),
      displayFamily: json['displayFamily'] as String?,
      textScale: (json['textScale'] as num?)?.toDouble() ?? 1.0,
      textSizes: json['textSizes'] == null
          ? const OfTextSizes()
          : OfTextSizes.fromJson(json['textSizes'] as Map<String, dynamic>),
      borderRadius: (json['borderRadius'] as num?)?.toDouble() ?? 12.0,
      spacingUnit: (json['spacingUnit'] as num?)?.toDouble() ?? 8.0,
      blendLevel: (json['blendLevel'] as num?)?.toInt() ?? 10,
      surfaceMode: FlexSurfaceMode.values.byName(
        (json['surfaceMode'] as String?) ??
            FlexSurfaceMode.levelSurfacesLowScaffold.name,
      ),
    );
  }

  /// Stable identifier of the theme (e.g. `default`, or a user/server id).
  final String id;

  /// Human-readable name shown in pickers.
  final String name;

  /// ARGB seed color used to derive the Material 3 scheme.
  final int seed;

  /// Optional ARGB override for the `primary` role.
  final int? primary;

  /// Optional ARGB override for the `secondary` role.
  final int? secondary;

  /// Optional ARGB override for the `tertiary` role.
  final int? tertiary;

  /// Optional ARGB override for the `error` role.
  final int? error;

  /// Optional ARGB override for the `surface` role.
  final int? surface;

  /// Typographic family name (interpreted according to [fontSource]).
  final String? fontFamily;

  /// Where [fontFamily]/[displayFamily] are resolved from.
  final OfFontSource fontSource;

  /// Optional display/heading family; falls back to [fontFamily] when null.
  final String? displayFamily;

  /// Multiplier applied to the base text sizes.
  final double textScale;

  /// Font sizes for the Material 3 type-scale slots.
  ///
  /// {@macro of_text_sizes}
  final OfTextSizes textSizes;

  /// Default corner radius used across components.
  final double borderRadius;

  /// Base spacing unit; spacing tokens are multiples of this value.
  final double spacingUnit;

  /// `flex_color_scheme` blend level (0-40).
  final int blendLevel;

  /// `flex_color_scheme` surface blending mode.
  final FlexSurfaceMode surfaceMode;

  /// Returns a copy of this spec with the given fields replaced.
  OfThemeSpec copyWith({
    String? id,
    String? name,
    int? seed,
    int? primary,
    int? secondary,
    int? tertiary,
    int? error,
    int? surface,
    String? fontFamily,
    OfFontSource? fontSource,
    String? displayFamily,
    double? textScale,
    OfTextSizes? textSizes,
    double? borderRadius,
    double? spacingUnit,
    int? blendLevel,
    FlexSurfaceMode? surfaceMode,
  }) {
    return OfThemeSpec(
      id: id ?? this.id,
      name: name ?? this.name,
      seed: seed ?? this.seed,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      tertiary: tertiary ?? this.tertiary,
      error: error ?? this.error,
      surface: surface ?? this.surface,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSource: fontSource ?? this.fontSource,
      displayFamily: displayFamily ?? this.displayFamily,
      textScale: textScale ?? this.textScale,
      textSizes: textSizes ?? this.textSizes,
      borderRadius: borderRadius ?? this.borderRadius,
      spacingUnit: spacingUnit ?? this.spacingUnit,
      blendLevel: blendLevel ?? this.blendLevel,
      surfaceMode: surfaceMode ?? this.surfaceMode,
    );
  }

  /// JSON representation suitable for local persistence and server sync.
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'seed': seed,
    if (primary != null) 'primary': primary,
    if (secondary != null) 'secondary': secondary,
    if (tertiary != null) 'tertiary': tertiary,
    if (error != null) 'error': error,
    if (surface != null) 'surface': surface,
    if (fontFamily != null) 'fontFamily': fontFamily,
    'fontSource': fontSource.name,
    if (displayFamily != null) 'displayFamily': displayFamily,
    'textScale': textScale,
    'textSizes': textSizes.toJson(),
    'borderRadius': borderRadius,
    'spacingUnit': spacingUnit,
    'blendLevel': blendLevel,
    'surfaceMode': surfaceMode.name,
  };

  @override
  List<Object?> get props => <Object?>[
    id,
    name,
    seed,
    primary,
    secondary,
    tertiary,
    error,
    surface,
    fontFamily,
    fontSource,
    displayFamily,
    textScale,
    textSizes,
    borderRadius,
    spacingUnit,
    blendLevel,
    surfaceMode,
  ];
}
