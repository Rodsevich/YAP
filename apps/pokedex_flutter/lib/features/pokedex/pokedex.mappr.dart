import 'package:auto_mappr_annotation/auto_mappr_annotation.dart';

import 'package:pokedex_flutter/features/pokedex/pokedex.entity.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';

import 'pokedex.mappr.auto_mappr.dart';

/// Maps the data layer's [EntityPokemon] to the UI's [ModelPokemon].
@AutoMappr(<MapType<Object, Object>>[
  MapType<EntityPokemon, ModelPokemon>(),
  MapType<EntityPokemonStat, ModelPokemonStat>(),
])
class MapprPokedex extends $MapprPokedex {}
