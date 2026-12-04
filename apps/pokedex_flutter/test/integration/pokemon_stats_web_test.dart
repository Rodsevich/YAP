// Web integration test: pokemon stats are correct on large and small
// screens.
//
// Run with:
//   flutter test integration_test/pokemon_stats_web_test.dart -d chrome
//
// (Patrol native automation is not available on web; the patrol finders run
// on top of the standard integration test binding, which works on web.)

import 'package:auto_route/auto_route.dart' show AutoRouterX;
import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart' show buildAppWithOfProviders;
import 'package:patrol_finders/patrol_finders.dart';
import 'package:pokedex_flutter/app/app.dart';
import 'package:pokedex_flutter/app/keys.dart';
import 'package:pokedex_flutter/app/router.dart' show RoutePokedexDetail;
import 'package:pokedex_flutter/core/db/database.dart';
import 'package:pokedex_flutter/core/db/settings_repository.dart';
import 'package:pokedex_flutter/flavors.dart';

/// Expected base stats, from the PokéAPI.
const Map<String, String> wartortleStats = <String, String>{
  'hp': '59',
  'attack': '63',
  'defense': '80',
  'special-attack': '65',
  'special-defense': '80',
  'speed': '58',
};

const Map<String, String> bulbasaurStats = <String, String>{
  'hp': '45',
  'attack': '49',
  'defense': '49',
  'special-attack': '65',
  'special-defense': '65',
  'speed': '45',
};

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  patrolWidgetTest('stats are correct on large and small screens (wartortle, bulbasaur)', (
    PatrolTester $,
  ) async {
    F.appFlavor = Flavor.values.firstWhere(
      (Flavor flavor) => flavor.name == appFlavor,
      orElse: () => Flavor.dev,
    );

    final AppDatabase database = AppDatabase();
    addTearDown(database.close);

    await $.tester.pumpWidget(
      buildAppWithOfProviders(
        app: DpApp(appDatabase: database),
        settingsRepository: DpSettingsRepository(database),
        themeRepository: DpThemeRepository(database),
      ),
    );
    await $.tester.pump(const Duration(seconds: 2));

    // The list loads from the API; give it time.
    await $(Keys.pagePokemonListListTilePokemon)
        .waitUntilVisible(timeout: const Duration(seconds: 30));

    // --- Wartortle's detail with the correct stats ------------------------
    final Finder wartortleCard = find.ancestor(
      of: find.text('wartortle'),
      matching: find.byKey(Keys.pagePokemonListListTilePokemon),
    );
    // Scroll down until wartortle's card is on screen.
    for (int i = 0; i < 10 && wartortleCard.evaluate().isEmpty; i++) {
      await $.tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
      await $.tester.pump(const Duration(seconds: 1));
    }
    await $.tester.dragUntilVisible(
      wartortleCard,
      find.byType(Scrollable).first,
      const Offset(0, -100),
    );
    await $.tester.pump(const Duration(seconds: 1));
    await $(wartortleCard).tap();
    // Wait for the detail to load (poll for the weight text; patrol's
    // waitUntilVisible requires hit-testable, which is flaky on web).
    for (int i = 0; i < 30 && find.textContaining('Weight:').evaluate().isEmpty; i++) {
      await $.tester.pump(const Duration(seconds: 1));
    }
    expect(find.textContaining('Weight:'), findsOneWidget);

    void expectWartortleStats() {
      for (final MapEntry<String, String> stat in wartortleStats.entries) {
        expect(find.text(stat.key), findsOneWidget);
        expect(find.text(stat.value), findsWidgets);
      }
    }

    // Large screen: stats visible.
    await $.tester.binding.setSurfaceSize(const Size(1600, 900));
    addTearDown(() => $.tester.binding.setSurfaceSize(null));
    await $.tester.pump(const Duration(seconds: 2));
    expectWartortleStats();

    // Small screen: stats still visible.
    await $.tester.binding.setSurfaceSize(const Size(400, 800));
    await $.tester.pump(const Duration(seconds: 2));
    expectWartortleStats();

    // --- Bulbasaur's detail with the correct stats ------------------------
    // Navigate directly to bulbasaur's detail (id 1).
    await $.tester.element(find.text('wartortle').first).router.push(RoutePokedexDetail(id: 1));
    for (int i = 0; i < 30 && find.textContaining('Weight: 69').evaluate().isEmpty; i++) {
      await $.tester.pump(const Duration(seconds: 1));
    }
    expect(find.textContaining('Weight: 69'), findsOneWidget);

    void expectBulbasaurStats() {
      for (final MapEntry<String, String> stat in bulbasaurStats.entries) {
        expect(find.text(stat.key), findsOneWidget);
        expect(find.text(stat.value), findsWidgets);
      }
    }

    // Large screen.
    await $.tester.binding.setSurfaceSize(const Size(1600, 900));
    await $.tester.pump(const Duration(seconds: 2));
    expectBulbasaurStats();

    // Small screen.
    await $.tester.binding.setSurfaceSize(const Size(400, 800));
    await $.tester.pump(const Duration(seconds: 2));
    expectBulbasaurStats();
  });
}
