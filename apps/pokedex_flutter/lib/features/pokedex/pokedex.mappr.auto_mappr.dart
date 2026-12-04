// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// AutoMapprGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes, type=lint
// ignore_for_file: unnecessary_cast, unused_local_variable

import 'package:auto_mappr_annotation/auto_mappr_annotation.dart' as _i1;
import 'package:pokedex_flutter/features/pokedex/pokedex.entity.dart' as _i2;
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart' as _i3;

/// {@template package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
/// Available mappings:
/// - `EntityPokemon` → `ModelPokemon`.
/// - `EntityPokemonStat` → `ModelPokemonStat`.
/// {@endtemplate}
class $MapprPokedex implements _i1.AutoMapprInterface {
  const $MapprPokedex();

  Type _typeOf<T>() => T;

  List<_i1.AutoMapprInterface> get _delegates => const [];

  /// {@macro AutoMapprInterface:canConvert}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  bool canConvert<SOURCE, TARGET>({bool recursive = true}) {
    final sourceTypeOf = _typeOf<SOURCE>();
    final targetTypeOf = _typeOf<TARGET>();
    if ((sourceTypeOf == _typeOf<_i2.EntityPokemon>() ||
            sourceTypeOf == _typeOf<_i2.EntityPokemon?>()) &&
        (targetTypeOf == _typeOf<_i3.ModelPokemon>() ||
            targetTypeOf == _typeOf<_i3.ModelPokemon?>())) {
      return true;
    }
    if ((sourceTypeOf == _typeOf<_i2.EntityPokemonStat>() ||
            sourceTypeOf == _typeOf<_i2.EntityPokemonStat?>()) &&
        (targetTypeOf == _typeOf<_i3.ModelPokemonStat>() ||
            targetTypeOf == _typeOf<_i3.ModelPokemonStat?>())) {
      return true;
    }
    if (recursive) {
      for (final mappr in _delegates) {
        if (mappr.canConvert<SOURCE, TARGET>()) {
          return true;
        }
      }
    }
    return false;
  }

  /// {@macro AutoMapprInterface:convert}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  TARGET convert<SOURCE, TARGET>(SOURCE? model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return _convert(model)!;
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convert(model)!;
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:tryConvert}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  TARGET? tryConvert<SOURCE, TARGET>(
    SOURCE? model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return _safeConvert(model, onMappingError: onMappingError);
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvert(model, onMappingError: onMappingError);
      }
    }

    return null;
  }

  /// {@macro AutoMapprInterface:convertIterable}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  Iterable<TARGET> convertIterable<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return model.map<TARGET>((item) => _convert(item)!);
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertIterable(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into Iterable.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  Iterable<TARGET?> tryConvertIterable<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return model.map<TARGET?>(
        (item) => _safeConvert(item, onMappingError: onMappingError),
      );
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertIterable(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:convertList}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  List<TARGET> convertList<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return convertIterable<SOURCE, TARGET>(model).toList();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertList(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into List.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  List<TARGET?> tryConvertList<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return tryConvertIterable<SOURCE, TARGET>(
        model,
        onMappingError: onMappingError,
      ).toList();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertList(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:convertSet}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  Set<TARGET> convertSet<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return convertIterable<SOURCE, TARGET>(model).toSet();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertSet(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into Set.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  Set<TARGET?> tryConvertSet<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return tryConvertIterable<SOURCE, TARGET>(
        model,
        onMappingError: onMappingError,
      ).toSet();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertSet(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  TARGET? _convert<SOURCE, TARGET>(
    SOURCE? model, {
    bool canReturnNull = false,
  }) {
    final sourceTypeOf = _typeOf<SOURCE>();
    final targetTypeOf = _typeOf<TARGET>();
    if ((sourceTypeOf == _typeOf<_i2.EntityPokemon>() ||
            sourceTypeOf == _typeOf<_i2.EntityPokemon?>()) &&
        (targetTypeOf == _typeOf<_i3.ModelPokemon>() ||
            targetTypeOf == _typeOf<_i3.ModelPokemon?>())) {
      if (canReturnNull && model == null) {
        return null;
      }
      return (_map__i2$EntityPokemon_To__i3$ModelPokemon(
            (model as _i2.EntityPokemon?),
          )
          as TARGET);
    }
    if ((sourceTypeOf == _typeOf<_i2.EntityPokemonStat>() ||
            sourceTypeOf == _typeOf<_i2.EntityPokemonStat?>()) &&
        (targetTypeOf == _typeOf<_i3.ModelPokemonStat>() ||
            targetTypeOf == _typeOf<_i3.ModelPokemonStat?>())) {
      if (canReturnNull && model == null) {
        return null;
      }
      return (_map__i2$EntityPokemonStat_To__i3$ModelPokemonStat(
            (model as _i2.EntityPokemonStat?),
          )
          as TARGET);
    }
    throw Exception('No ${model.runtimeType} -> $targetTypeOf mapping.');
  }

  TARGET? _safeConvert<SOURCE, TARGET>(
    SOURCE? model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (!useSafeMapping<SOURCE, TARGET>()) {
      return _convert(model, canReturnNull: true);
    }
    try {
      return _convert(model, canReturnNull: true);
    } catch (e, s) {
      onMappingError?.call(e, s, model);
      return null;
    }
  }

  /// {@macro AutoMapprInterface:useSafeMapping}
  /// {@macro package:pokedex_flutter/features/pokedex/pokedex.mappr.dart}
  @override
  bool useSafeMapping<SOURCE, TARGET>() {
    return false;
  }

  _i3.ModelPokemon _map__i2$EntityPokemon_To__i3$ModelPokemon(
    _i2.EntityPokemon? input,
  ) {
    final model = input;
    if (model == null) {
      throw Exception(
        r'Mapping EntityPokemon → ModelPokemon failed because EntityPokemon was null, and no default value was provided. '
        r'Consider setting the whenSourceIsNull parameter on the MapType<EntityPokemon, ModelPokemon> to handle null values during mapping.',
      );
    }
    return _i3.ModelPokemon(
      id: model.id,
      name: model.name,
      imageUrl: model.imageUrl,
      types: model.types,
      height: model.height,
      weight: model.weight,
      stats: model.stats
          .map<_i3.ModelPokemonStat>(
            (value) =>
                _map__i2$EntityPokemonStat_To__i3$ModelPokemonStat(value),
          )
          .toList(),
    );
  }

  _i3.ModelPokemonStat _map__i2$EntityPokemonStat_To__i3$ModelPokemonStat(
    _i2.EntityPokemonStat? input,
  ) {
    final model = input;
    if (model == null) {
      throw Exception(
        r'Mapping EntityPokemonStat → ModelPokemonStat failed because EntityPokemonStat was null, and no default value was provided. '
        r'Consider setting the whenSourceIsNull parameter on the MapType<EntityPokemonStat, ModelPokemonStat> to handle null values during mapping.',
      );
    }
    return _i3.ModelPokemonStat(name: model.name, value: model.value);
  }
}
