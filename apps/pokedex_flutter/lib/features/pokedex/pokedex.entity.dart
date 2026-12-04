import 'package:dart_mappable/dart_mappable.dart';
import 'package:pokedex_flutter/core/modeling.dart';

part 'pokedex.entity.mapper.dart';

/// A pokemon summary as the data layer stores it (list item + cache row).
@MappableClass()
final class EntityPokemon extends DpEntity<OfEntity>
    with EntityPokemonMappable {
  /// Const constructor — entities are immutable value objects.
  const EntityPokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.types = const <String>[],
    this.height,
    this.weight,
    this.stats = const <EntityPokemonStat>[],
  });

  /// Pokedex number as a plain int (1..N).
  final int id;

  /// Display name, e.g. `bulbasaur`.
  final String name;

  /// Thumbnail / artwork url.
  final String imageUrl;

  /// Type names, e.g. `['grass', 'poison']`.
  final List<String> types;

  /// Height in decimetres, when the detail was fetched.
  final int? height;

  /// Weight in hectograms, when the detail was fetched.
  final int? weight;

  /// Base stats, when the detail was fetched.
  final List<EntityPokemonStat> stats;
}

/// One base-stat entry of an [EntityPokemon].
@MappableClass()
final class EntityPokemonStat extends DpEntity<OfEntity>
    with EntityPokemonStatMappable {
  /// Const constructor.
  const EntityPokemonStat({required this.name, required this.value});

  /// Stat name, e.g. `hp`, `attack`.
  final String name;

  /// Base value.
  final int value;
}
