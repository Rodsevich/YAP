// THEMING LAYER — the ONLY place allowed to declare colors, fonts and raw
// layout numbers. Widgets/components must read everything from the theme
// (`context.colors` / `context.text` / `context.tokens`). The `ofde_lints`
// rules (no_direct_colors / no_hardcoded_font / no_raw_numbers_in_size) are
// disabled here and enforced everywhere else.
import 'package:ofde/ofde.dart';

part 'main.dart';

/// Theme configuration for the app: the default [OfThemeSpec] and the list of
/// selectable presets. Specs are serializable and live in [main.dart].
///
// A namespace, not a type: the specs are looked up as
// `DpTheme.defaultSpec`, never instantiated. Loose
// top-level getters would drop that prefix from the call site.
// ignore: avoid_classes_with_only_static_members
abstract final class DpTheme {
  /// The default theme applied until the user/server provides another.
  static OfThemeSpec get defaultSpec => _mainSpec;

  /// Presets the user can pick from.
  static List<OfThemeSpec> get presets => <OfThemeSpec>[
    _mainSpec,
    _oceanSpec,
    _forestSpec,
  ];
}
