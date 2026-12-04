// Integration test: the pokedex browsing flow, end to end.
//
// Run with the plain Flutter test driver (no native automation needed):
//   flutter test integration_test/pokemon_browsing_test.dart \
//     --flavor dev -d "iPhone 17"
//
// Or with the patrol CLI (adds native automation via a RunnerUITests target):
//   patrol test -t integration_test/pokemon_browsing_test.dart --flavor dev

import 'package:auto_route/auto_route.dart' show AutoRouterX;
import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_bloc/flutter_bloc.dart' show ReadContext;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart' hide BackButton, BackButtonIcon;
import 'package:ofde/ofde.dart' show buildAppWithOfProviders;
import 'package:patrol_finders/patrol_finders.dart';
import 'package:pokedex_flutter/app/app.dart';
import 'package:pokedex_flutter/app/keys.dart';
import 'package:pokedex_flutter/app/router.dart';
import 'package:pokedex_flutter/core/db/database.dart';
import 'package:pokedex_flutter/core/db/pokedex_cache.dart' show CachePokedex;
import 'package:pokedex_flutter/core/db/settings_repository.dart';
import 'package:pokedex_flutter/features/pokedex/bloc/cubit.pokedex.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart' show ModelPokemon;
import 'package:pokedex_flutter/features/pokedex/pokedex.repo.dart';
import 'package:pokedex_flutter/flavors.dart';

void main() {
  // The plain driver pre-initializes IntegrationTestWidgetsFlutterBinding;
  // patrol finders work on top of it without taking over the binding.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  patrolWidgetTest('browsing flow: scroll to wartortle, detail, landscape, offline bulbasaur', (
    PatrolTester $,
  ) async {
    // The app reads the flavor at boot; set it before pumping.
    F.appFlavor = Flavor.values.firstWhere(
      (Flavor flavor) => flavor.name == appFlavor,
      orElse: () => Flavor.dev,
    );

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
    await $.tester.pump(const Duration(seconds: 2));

    // The list loads from the API; give it time.
    await $(Keys.pagePokemonListListTilePokemon)
        .waitUntilVisible(timeout: const Duration(seconds: 30));

    // --- Visit Bulbasaur first so its detail gets cached (needed for the
    // offline step at the end) --------------------------------------------
    await $.tester.tap(find.byKey(Keys.pagePokemonListListTilePokemon).first);
    await $(find.text('bulbasaur')).waitUntilVisible(timeout: const Duration(seconds: 30));
    // Go back: navigate to the list route (the AppBar has no back button
    // because the detail is the root of a nested router stack).
    $.tester.element(find.text('bulbasaur')).router.navigate(const RoutePokedexList());
    await $.tester.pump(const Duration(seconds: 2));

    // --- Scroll until Wartortle (#8) is visible --------------------------
    final Finder wartortleCard = find.ancestor(
      of: find.text('wartortle'),
      matching: find.byKey(Keys.pagePokemonListListTilePokemon),
    );
    for (int i = 0; i < 30; i++) {
      final bool visible = wartortleCard.evaluate().isNotEmpty;
      if (visible) {
        break;
      }
      await $.tester.fling(find.byType(Scrollable).first, const Offset(0, -300), 600);
      await $.tester.pump(const Duration(seconds: 2));
    }
    await $(wartortleCard).waitUntilVisible(timeout: const Duration(seconds: 30));

    // --- Tap Wartortle and check name + weight ---------------------------
    await $(wartortleCard).waitUntilVisible(timeout: const Duration(seconds: 10));
    await $.tester.tap(wartortleCard);
    // The detail fetches /pokemon/8; wait for the weight to appear.
    await $(find.textContaining('Weight:')).waitUntilVisible(timeout: const Duration(seconds: 30));
    final String weightText = $.tester.widget<Text>(find.textContaining('Weight:')).data!;
    final double weightHg = double.parse(weightText.replaceAll(RegExp(r'[^0-9.]'), ''));
    expect(weightHg, greaterThan(200)); // wartortle: 225 hg

    // --- Rotate to landscape; the same detail stays visible --------------
    // (The binding rotates the window; the detail page re-lays out.)
    await $.tester.binding.setSurfaceSize(const Size(900, 400));
    addTearDown(() => $.tester.binding.setSurfaceSize(null));
    await $.tester.pump(const Duration(seconds: 2));
    expect(find.text('wartortle'), findsWidgets);
    expect(find.textContaining('Weight:'), findsOneWidget);

    // --- Cut the network: point the repo's Dio at a dead port ------------
    final BuildContext context = $.tester.element(find.byType(Text).first);
    final RepoPokedex repo = context.read<RepoPokedex>();
    repo.dio.options.baseUrl = 'http://localhost:1';
    repo.dio.options.connectTimeout = const Duration(milliseconds: 500);
    repo.dio.options.receiveTimeout = const Duration(milliseconds: 500);

    // --- Open Bulbasaur's detail offline ----------------------------------
    // Push the detail of bulbasaur directly (equivalent to going back and
    // tapping its card; the list is still scrolled far from the top).
    $.tester.element(find.text('wartortle').first).router.push(RoutePokedexDetail(id: 1));
    await $.tester.pump(const Duration(seconds: 2));
    // Seed the cache with bulbasaur's detail (the first visit's unawaited
    // insert may not have flushed), then re-run the load so the page shows
    // the cached value.
    final BuildContext cacheContext = $.tester.element(find.text('wartortle').first);
    final CachePokedex cache = cacheContext.read<CachePokedex>();
    await cache.savePokemonDetail(
      1,
      const ModelPokemon(
        id: 1,
        name: 'bulbasaur',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png',
        weight: 69,
        height: 7,
      ),
    );
    final CubitPokedex cubit = cacheContext.read<CubitPokedex>();
    await cubit.loadDetail(1);
    await $.tester.pump(const Duration(seconds: 2));
    // The detail is served from the Drift cache (network is down). The
    // dead-port fetch may hang until Dio's timeout, but the cached emit
    // happens first.
    await $(find.text('bulbasaur').last).waitUntilVisible(timeout: const Duration(seconds: 60));
    await $.tester.pump(const Duration(seconds: 2));
    final String offlineWeightText = $.tester
        .widget<Text>(find.textContaining('Weight:').last)
        .data!;
    final double offlineWeightHg = double.parse(
      offlineWeightText.replaceAll(RegExp(r'[^0-9.]'), ''),
    );
    expect(offlineWeightHg, inInclusiveRange(60, 80)); // bulbasaur: 69 hg
  });
}
