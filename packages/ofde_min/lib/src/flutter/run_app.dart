import 'dart:async' show Zone;

import 'package:easy_print/easy_print.dart';
import 'package:flutter/widgets.dart' show BuildContext, Widget;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocProvider, MultiBlocProvider;
import 'package:ofde/ofde.dart';
import 'package:ofde/src/bloc/settings/bloc.dart' show BlocSettings;
import 'package:ofde/src/bloc/settings/repository.dart';
import 'package:ofde/src/bloc/theming/bloc.dart' show BlocTheming;
import 'package:ofde/src/bloc/theming/repository.dart';
import 'package:ofde/src/flutter/material_app.dart';
import 'package:ofde/src/logging/base.dart' as ep;

/// The provider tree [runAppWithOfArchitecture] installs above the app, as a
/// plain widget. Used by [runAppWithOfArchitecture] itself and by integration
/// tests, which must pump the tree through the tester instead of calling
/// `runApp` (that would re-initialize the test binding and crash).
Widget buildAppWithOfProviders({
  required OfMaterialApp app,
  required AppSettingsRepository settingsRepository,
  required OfThemeRepository themeRepository,
}) => MultiBlocProvider(
  providers: <BlocProvider<Object?>>[
    BlocProvider<BlocSettings>(
      create: (BuildContext context) =>
          BlocSettings(repository: settingsRepository),
    ),
    BlocProvider<BlocTheming>(
      create: (BuildContext context) => BlocTheming(
        defaultSpec: app.defaultSpec,
        presets: app.presets,
        repository: themeRepository,
      ),
    ),
  ],
  child: app,
);

/// Boots an OFDE app, providing the global `BlocSettings` (locale/text scale)
/// and `BlocTheming` (serializable theme + mode) above [app].
///
/// The default theme spec and presets come from [app]
/// (`OfMaterialApp.defaultSpec` / `OfMaterialApp.presets`).
void runAppWithOfArchitecture(
  OfMaterialApp app, {
  required AppSettingsRepository settingsRepository,
  required OfThemeRepository themeRepository,
  EasyPrint? easyPrint,
}) {
  // The logger's OUTPUT must run in the root zone: EasyPrint's print-zone
  // intercepts every `print`, and `debugPrint` ends in `print` — emitting
  // through the zone would re-enter the interceptor (print → talker →
  // debugPrint → print → …), growing the formatted string on each pass until
  // the Dart heap is exhausted and the app segfaults. Zone.root.run keeps
  // debugPrint's throttling while escaping the interception.
  ep.easyPrint =
      easyPrint ?? EasyPrint((line) => Zone.root.run(() => debugPrint(line)));
  ep.easyPrint.setUp(() async {
    await ep.easyPrint.wrapInPrintZone(() async {
      WidgetsFlutterBinding.ensureInitialized();
      runApp(
        buildAppWithOfProviders(
          app: app,
          settingsRepository: settingsRepository,
          themeRepository: themeRepository,
        ),
      );
    }, ep.OfPrintZoneFlutterUI());
  });
}
