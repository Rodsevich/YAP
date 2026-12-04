import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart' show Key;
import 'package:pokedex_flutter/features/pokedex/pokedex_detail.route.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex_list.route.dart';

part 'router.gr.dart';

/// The app's route table; `auto_route` generates the rest into
/// `router.gr.dart`.
@AutoRouterConfig()
class DpRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => <AutoRoute>[
    AutoRoute(page: RoutePokedexList.page, initial: true),
    AutoRoute(page: RoutePokedexDetail.page, path: '/pokemon/:id'),
  ];
}
