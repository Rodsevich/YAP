// THEMING LAYER — typography resolution. Fonts may only be referenced here.
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';

/// Resolves an [OfThemeSpec]'s typography into a [TextTheme], supporting both
/// `google_fonts` families (by name, at runtime) and families bundled with the
/// app (declared under `flutter: fonts:` in `pubspec.yaml`).
///
// A namespace, not a type — same rationale as
// `DpTheme`.
// ignore: avoid_classes_with_only_static_members
abstract final class DpFonts {
  /// The [OfFontResolver] to wire into `OfMaterialApp.fontResolver`.
  static OfFontResolver get resolver => _resolve;

  static TextTheme _resolve(
    OfThemeSpec spec,
    TextTheme base,
    Brightness brightness,
  ) {
    final String? family = spec.fontFamily;
    if (family == null) {
      return base;
    }
    switch (spec.fontSource) {
      case OfFontSource.googleFonts:
        try {
          return GoogleFonts.getTextTheme(family, base);
        } on Exception {
          // Unknown family: fall back to a flat family name.
          return base.apply(fontFamily: family);
        }
      case OfFontSource.bundled:
        return base.apply(fontFamily: family);
    }
  }
}
