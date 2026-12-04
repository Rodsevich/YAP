import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart' show ValueKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_flutter/app/router.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex_detail.route.dart'
    show PagePokedexDetail;

void main() {
  test('deep links parse the Pokemon id from the route path', () {
    final DpRouter router = DpRouter();
    final RouteMatch<void> match = router.matcher.match('/pokemon/25')!.single;
    final RouteData<void> routeData = RouteData<void>(
      route: match,
      router: router,
      stackKey: const ValueKey<String>('test'),
      pendingChildren: const <RouteMatch<void>>[],
      type: const RouteType.material(),
    );

    final PagePokedexDetail page =
        RoutePokedexDetail.page.builder(routeData) as PagePokedexDetail;

    expect(page.id, 25);
  });
}
