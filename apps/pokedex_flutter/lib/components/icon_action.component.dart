import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/core/component.dart';
import 'package:pokedex_flutter/l10n/gen/app_localizations.dart';

/// An icon-only action, for app bars and toolbars.
///
/// Icon-only controls are the case where [semanticsLabel] is not optional:
/// there is no visible text for a screen reader to announce, so without a
/// label the control is read as an unnamed button. `requires_semantics`
/// enforces that.
final class DpIconAction extends DpComponent {
  /// Creates an icon-only action.
  const DpIconAction({
    required this.icon,
    required this.label,
    this.onPressed,
    super.key,
  });

  /// The glyph shown to sighted users.
  final IconData icon;

  /// Localized name of the action, taken from `AppLocalizations` by the caller.
  /// This is what assistive technologies announce.
  final String label;

  /// Invoked on tap. A null callback renders the action disabled.
  final VoidCallback? onPressed;

  @override
  String? semanticsLabel(AppLocalizations l10n) => label;

  @override
  Widget buildOptimized(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData themeData,
  ) => IconButton(
    icon: Icon(icon),
    color: context.colors.onSurface,
    onPressed: onPressed,
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<IconData>('icon', icon))
      ..add(StringProperty('label', label))
      ..add(ObjectFlagProperty<VoidCallback?>.has('onPressed', onPressed));
  }
}
