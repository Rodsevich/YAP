import 'package:dart_mappable/dart_mappable.dart';
import 'package:pokedex_flutter/core/modeling.dart';

part 'pokedex.model.mapper.dart';

/// A pokemon as the UI needs it: what the list and the detail page render.
@MappableClass()
final class ModelPokemon extends DpModel<ModelPokemon>
    with ModelPokemonMappable {
  /// Const constructor — models are immutable value objects.
  const ModelPokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.types = const <String>[],
    this.height,
    this.weight,
    this.stats = const <ModelPokemonStat>[],
  });

  /// Pokedex number, e.g. `#001`.
  final int id;

  /// Display name, capitalized by the UI.
  final String name;

  /// Absolute url of the artwork.
  final String imageUrl;

  /// Type names, e.g. `['grass', 'poison']`.
  final List<String> types;

  /// Height in decimetres, when the detail was fetched.
  final int? height;

  /// Weight in hectograms, when the detail was fetched.
  final int? weight;

  /// Base stats, when the detail was fetched.
  final List<ModelPokemonStat> stats;

  /// `#001`-style label for the UI.
  String get idLabel => '#${id.toString().padLeft(3, '0')}';
}

/// One base-stat entry of a [ModelPokemon].
@MappableClass()
final class ModelPokemonStat extends DpModel<ModelPokemonStat>
    with ModelPokemonStatMappable {
  /// Const constructor.
  const ModelPokemonStat({required this.name, required this.value});

  /// Stat name, e.g. `hp`, `attack`.
  final String name;

  /// Base value.
  final int value;
}
