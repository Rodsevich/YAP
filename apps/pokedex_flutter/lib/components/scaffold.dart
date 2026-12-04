import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';

/// The main scaffold for the application.
class DpScaffold extends OfScaffold {
  /// The main scaffold for the application.
  const DpScaffold({
    required this.bodyContent,
    required this.appBarTitle,
    this.appBarActions = const <Widget>[],
    super.key,
  });

  /// The title of the app bar.
  final String appBarTitle;

  /// The content the scaffold will display.
  final Widget bodyContent;

  /// Actions rendered at the end of the app bar.
  final List<Widget> appBarActions;

  @override
  Scaffold buildScaffold(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(appBarTitle), actions: appBarActions),
    body: bodyContent,
    floatingActionButton: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FloatingActionButton(
          heroTag: 'theme-mode-fab',
          onPressed: () => _cycleThemeMode(context),
          child: const Icon(Icons.brightness_6_outlined),
        ),
        SizedBox(height: context.tokens.spacingMd),
        FloatingActionButton(
          heroTag: 'theme-preset-fab',
          onPressed: () => _cycleThemePreset(context),
          child: const Icon(Icons.palette_outlined),
        ),
      ],
    ),
  );

  /// Switches to the next theme preset (wraps around to the first one).
  void _cycleThemePreset(BuildContext context) {
    final BlocThemingState theming = context.read<BlocTheming>().state;
    final List<OfThemeSpec> presets = theming.presets;
    final int currentIndex = presets.indexWhere(
      (OfThemeSpec preset) => preset.id == theming.spec.id,
    );
    final OfThemeSpec next = presets[(currentIndex + 1) % presets.length];
    context.read<BlocTheming>().add(BlocThemingEventSelectPreset(next.id));
  }

  /// Cycles the theme mode: light -> dark -> system -> light.
  void _cycleThemeMode(BuildContext context) {
    final ThemeMode current = context.read<BlocTheming>().state.themeMode;
    final ThemeMode next = switch (current) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
      ThemeMode.system => ThemeMode.light,
    };
    context.read<BlocTheming>().add(BlocThemingEventChangeThemeMode(next));
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('appBarTitle', appBarTitle))
      ..add(IterableProperty<Widget>('appBarActions', appBarActions));
  }
}
