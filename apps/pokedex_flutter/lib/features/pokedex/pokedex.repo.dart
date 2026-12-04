import 'dart:async';

import 'package:dio/dio.dart' show Response;
import 'package:ofde/ofde.dart';
import 'package:pokeapi/model/pokemon/pokemon.dart' as api;
import 'package:pokeapi/model/utils/common.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.entity.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.mappr.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';

/// Tamaño de página usado contra la API.
const int kPokemonPageSize = 20;

/// Lee pokemons de PokéAPI y los mapea a los modelos de la UI.
///
/// El repositorio no sabe nada de caché: fetch, mapeo y devolución.
/// Persistir y re-repetir datos cacheados es trabajo del que llama (el
/// cubit), a través de [CachePokedex].
///
/// Sobre [EntityPokemon]: en la lista de pokemons se usa la entidad a mano
/// (parsear la url, armar el thumbnail) a modo de ejemplo de cómo se haría
/// sin el paquete `pokeapi`. En lo sucesivo conviene aprovechar el paquete,
/// que ya resuelve eso (como se hace en [fetchPokemonDetail], donde el
/// `api.Pokemon` del paquete se usa directo).
class RepoPokedex extends OfRepoDio {
  /// Construye el repositorio sobre el cliente HTTP por el que habla.
  RepoPokedex(super.dio);

  final MapprPokedex _mappr = MapprPokedex();

  /// Trae una página de PokéAPI y devuelve los modelos.
  ///
  /// El endpoint de lista no trae imágenes: el thumbnail se resuelve a partir
  /// del número de pokedex con la url del CDN de official-artwork, así no
  /// hace falta un request por ítem.
  Future<List<ModelPokemon>> fetchPokemons({required int offset}) async {
    final Response<dynamic> response = await dio.get<dynamic>(
      '/pokemon',
      queryParameters: <String, dynamic>{'offset': offset, 'limit': kPokemonPageSize},
    );
    final List<NamedAPIResource>? resources = Common.fromJson(response.data as Map<String, dynamic>)
        .results;
    if (resources == null || resources.isEmpty) {
      return const <ModelPokemon>[];
    }

    final List<EntityPokemon> entities = resources
        .map(_entityFromResource)
        .whereType<EntityPokemon>()
        .toList();

    return _mappr.convertList<EntityPokemon, ModelPokemon>(entities);
  }

  /// Trae el detalle de [id] desde PokéAPI.
  Future<ModelPokemon> fetchPokemonDetail(int id) async {
    final Response<dynamic> response = await dio.get<dynamic>('/pokemon/$id');
    final api.Pokemon pokemon = api.Pokemon.fromJson(
      (response.data as Map<String, dynamic>).cast<String, dynamic>(),
    );
    return _mappr.convert<EntityPokemon, ModelPokemon>(_entityFromApi(pokemon));
  }

  /// Arma la entidad desde el recurso de lista. Es el punto donde se muestra
  /// cómo sería el parseo sin el paquete `pokeapi`; en lo sucesivo usar el
  /// paquete directo (ver doc de la clase).
  EntityPokemon _entityFromResource(NamedAPIResource resource) {
    // `.../pokemon/25/` -> 25.
    final int id = int.parse(
      (resource.url ?? '').split('/').where((String s) => s.isNotEmpty).last,
    );
    return EntityPokemon(id: id, name: resource.name ?? '', imageUrl: artworkUrl(id));
  }

  EntityPokemon _entityFromApi(api.Pokemon pokemon) => EntityPokemon(
    id: pokemon.id ?? 0,
    name: pokemon.name ?? '',
    imageUrl: pokemon.sprites?.frontDefault ?? artworkUrl(pokemon.id ?? 0),
    types: (pokemon.types ?? const <api.Types>[])
        .map((api.Types t) => t.type?.name ?? '')
        .where((String n) => n.isNotEmpty)
        .toList(),
    height: pokemon.height,
    weight: pokemon.weight,
    stats: (pokemon.stats ?? const <api.Stats>[])
        .map((api.Stats s) => EntityPokemonStat(name: s.stat?.name ?? '', value: s.baseStat ?? 0))
        .toList(),
  );
}

/// Url del CDN de official-artwork para el número de pokedex [id]; se usa
/// para los thumbnails de la lista sin pegarle a la API una vez por ítem.
String artworkUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
