import 'package:material_ui/material_ui.dart' show Scaffold;
import 'package:flutter/widgets.dart'
    show BuildContext, StatelessWidget, Widget;

/// Abstract scaffold without error-handling wiring. Subclasses just build
/// the visible [Scaffold].
abstract class OfScaffold extends StatelessWidget {
  /// Default scaffold.
  const OfScaffold({super.key});

  @override
  Widget build(BuildContext context) => buildScaffold(context);

  /// Construye el verdadero Scaffold que se muestra en pantalla.
  Scaffold buildScaffold(BuildContext context);
}
