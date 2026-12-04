// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [PagePokedexDetail]
class RoutePokedexDetail extends PageRouteInfo<RoutePokedexDetailArgs> {
  RoutePokedexDetail({required int id, Key? key, List<PageRouteInfo>? children})
    : super(
        RoutePokedexDetail.name,
        args: RoutePokedexDetailArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'RoutePokedexDetail';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<RoutePokedexDetailArgs>(
        orElse: () => RoutePokedexDetailArgs(id: pathParams.getInt('id')),
      );
      return PagePokedexDetail(id: args.id, key: args.key);
    },
  );
}

class RoutePokedexDetailArgs {
  const RoutePokedexDetailArgs({required this.id, this.key});

  final int id;

  final Key? key;

  @override
  String toString() {
    return 'RoutePokedexDetailArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RoutePokedexDetailArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [PagePokedexList]
class RoutePokedexList extends PageRouteInfo<void> {
  const RoutePokedexList({List<PageRouteInfo>? children})
    : super(RoutePokedexList.name, initialChildren: children);

  static const String name = 'RoutePokedexList';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PagePokedexList();
    },
  );
}
