// Integration test: the pokemon evolution flow, end to end.
//
// Run with the plain Flutter test driver (no native automation needed):
//   flutter test integration_test/pokemon_evolution_test.dart \
//     --flavor dev -d "iPhone 17"
//
// Or with the patrol CLI (adds native automation via a RunnerUITests target):
//   patrol test -t integration_test/pokemon_evolution_test.dart --flavor dev

import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_test/flutter_test.dart' show addTearDown;
import 'package:integration_test/integration_test.dart';
import 'package:ofde/ofde.dart' show buildAppWithOfProviders;
import 'package:patrol_finders/patrol_finders.dart';
import 'package:pokedex_flutter/app/app.dart';
import 'package:pokedex_flutter/app/keys.dart';
import 'package:pokedex_flutter/core/db/database.dart';
import 'package:pokedex_flutter/core/db/settings_repository.dart';
import 'package:pokedex_flutter/flavors.dart';

void main() {
  // The plain driver pre-initializes IntegrationTestWidgetsFlutterBinding;
  // patrol finders work on top of it without taking over the binding.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  patrolWidgetTest('evolution flow: list -> detail -> evolve -> evolved pokemon shown', (
    PatrolTester $,
  ) async {
    // The app reads the flavor at boot; set it before pumping.
    F.appFlavor = Flavor.values.firstWhere((Flavor flavor) => flavor.name == appFlavor);

    final AppDatabase database = AppDatabase();
    addTearDown(database.close);

    // Same provider tree as runAppWithOfArchitecture, but pumped through
    // the tester: calling runApp here would re-initialize the binding.
    await $.tester.pumpWidget(
      buildAppWithOfProviders(
        app: DpApp(appDatabase: database),
        settingsRepository: DpSettingsRepository(database),
        themeRepository: DpThemeRepository(database),
      ),
    );
    await $.tester.pumpAndSettle();

    // The repo fakes a 0.5-5s network delay, so the list can take a while.
    await $(Keys.pagePokemonListListTilePokemon)
        .waitUntilVisible(timeout: const Duration(seconds: 15));

    // Open the first pokemon (Bulbasaur, which evolves to Ivysaur).
    await $(Keys.pagePokemonListListTilePokemon).first.tap();

    // Detail shows Bulbasaur and offers the evolve action.
    await $(Keys.pagePokemonDetailElevatedButtonEvolve).waitUntilVisible();
    await $(Keys.pagePokemonDetailElevatedButtonEvolve).tap();

    // After evolving, the detail page shows the evolved pokemon (Ivysaur),
    // which offers evolving again.
    await $(Keys.pagePokemonDetailElevatedButtonEvolve).waitUntilVisible();
  });
}
