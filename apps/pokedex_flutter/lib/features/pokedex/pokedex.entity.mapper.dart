// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'pokedex.entity.dart';

class EntityPokemonMapper extends ClassMapperBase<EntityPokemon> {
  EntityPokemonMapper._();

  static EntityPokemonMapper? _instance;
  static EntityPokemonMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = EntityPokemonMapper._());
      EntityPokemonStatMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'EntityPokemon';

  static int _$id(EntityPokemon v) => v.id;
  static const Field<EntityPokemon, int> _f$id = Field('id', _$id);
  static String _$name(EntityPokemon v) => v.name;
  static const Field<EntityPokemon, String> _f$name = Field('name', _$name);
  static String _$imageUrl(EntityPokemon v) => v.imageUrl;
  static const Field<EntityPokemon, String> _f$imageUrl = Field(
    'imageUrl',
    _$imageUrl,
  );
  static List<String> _$types(EntityPokemon v) => v.types;
  static const Field<EntityPokemon, List<String>> _f$types = Field(
    'types',
    _$types,
    opt: true,
    def: const <String>[],
  );
  static int? _$height(EntityPokemon v) => v.height;
  static const Field<EntityPokemon, int> _f$height = Field(
    'height',
    _$height,
    opt: true,
  );
  static int? _$weight(EntityPokemon v) => v.weight;
  static const Field<EntityPokemon, int> _f$weight = Field(
    'weight',
    _$weight,
    opt: true,
  );
  static List<EntityPokemonStat> _$stats(EntityPokemon v) => v.stats;
  static const Field<EntityPokemon, List<EntityPokemonStat>> _f$stats = Field(
    'stats',
    _$stats,
    opt: true,
    def: const <EntityPokemonStat>[],
  );

  @override
  final MappableFields<EntityPokemon> fields = const {
    #id: _f$id,
    #name: _f$name,
    #imageUrl: _f$imageUrl,
    #types: _f$types,
    #height: _f$height,
    #weight: _f$weight,
    #stats: _f$stats,
  };

  static EntityPokemon _instantiate(DecodingData data) {
    return EntityPokemon(
      id: data.dec(_f$id),
      name: data.dec(_f$name),
      imageUrl: data.dec(_f$imageUrl),
      types: data.dec(_f$types),
      height: data.dec(_f$height),
      weight: data.dec(_f$weight),
      stats: data.dec(_f$stats),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static EntityPokemon fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<EntityPokemon>(map);
  }

  static EntityPokemon fromJson(String json) {
    return ensureInitialized().decodeJson<EntityPokemon>(json);
  }
}

mixin EntityPokemonMappable {
  String toJson() {
    return EntityPokemonMapper.ensureInitialized().encodeJson<EntityPokemon>(
      this as EntityPokemon,
    );
  }

  Map<String, dynamic> toMap() {
    return EntityPokemonMapper.ensureInitialized().encodeMap<EntityPokemon>(
      this as EntityPokemon,
    );
  }

  EntityPokemonCopyWith<EntityPokemon, EntityPokemon, EntityPokemon>
  get copyWith => _EntityPokemonCopyWithImpl<EntityPokemon, EntityPokemon>(
    this as EntityPokemon,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return EntityPokemonMapper.ensureInitialized().stringifyValue(
      this as EntityPokemon,
    );
  }

  @override
  bool operator ==(Object other) {
    return EntityPokemonMapper.ensureInitialized().equalsValue(
      this as EntityPokemon,
      other,
    );
  }

  @override
  int get hashCode {
    return EntityPokemonMapper.ensureInitialized().hashValue(
      this as EntityPokemon,
    );
  }
}

extension EntityPokemonValueCopy<$R, $Out>
    on ObjectCopyWith<$R, EntityPokemon, $Out> {
  EntityPokemonCopyWith<$R, EntityPokemon, $Out> get $asEntityPokemon =>
      $base.as((v, t, t2) => _EntityPokemonCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class EntityPokemonCopyWith<$R, $In extends EntityPokemon, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get types;
  ListCopyWith<
    $R,
    EntityPokemonStat,
    EntityPokemonStatCopyWith<$R, EntityPokemonStat, EntityPokemonStat>
  >
  get stats;
  $R call({
    int? id,
    String? name,
    String? imageUrl,
    List<String>? types,
    int? height,
    int? weight,
    List<EntityPokemonStat>? stats,
  });
  EntityPokemonCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _EntityPokemonCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, EntityPokemon, $Out>
    implements EntityPokemonCopyWith<$R, EntityPokemon, $Out> {
  _EntityPokemonCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<EntityPokemon> $mapper =
      EntityPokemonMapper.ensureInitialized();
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get types =>
      ListCopyWith(
        $value.types,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(types: v),
      );
  @override
  ListCopyWith<
    $R,
    EntityPokemonStat,
    EntityPokemonStatCopyWith<$R, EntityPokemonStat, EntityPokemonStat>
  >
  get stats => ListCopyWith(
    $value.stats,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(stats: v),
  );
  @override
  $R call({
    int? id,
    String? name,
    String? imageUrl,
    List<String>? types,
    Object? height = $none,
    Object? weight = $none,
    List<EntityPokemonStat>? stats,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (name != null) #name: name,
      if (imageUrl != null) #imageUrl: imageUrl,
      if (types != null) #types: types,
      if (height != $none) #height: height,
      if (weight != $none) #weight: weight,
      if (stats != null) #stats: stats,
    }),
  );
  @override
  EntityPokemon $make(CopyWithData data) => EntityPokemon(
    id: data.get(#id, or: $value.id),
    name: data.get(#name, or: $value.name),
    imageUrl: data.get(#imageUrl, or: $value.imageUrl),
    types: data.get(#types, or: $value.types),
    height: data.get(#height, or: $value.height),
    weight: data.get(#weight, or: $value.weight),
    stats: data.get(#stats, or: $value.stats),
  );

  @override
  EntityPokemonCopyWith<$R2, EntityPokemon, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _EntityPokemonCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class EntityPokemonStatMapper extends ClassMapperBase<EntityPokemonStat> {
  EntityPokemonStatMapper._();

  static EntityPokemonStatMapper? _instance;
  static EntityPokemonStatMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = EntityPokemonStatMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'EntityPokemonStat';

  static String _$name(EntityPokemonStat v) => v.name;
  static const Field<EntityPokemonStat, String> _f$name = Field('name', _$name);
  static int _$value(EntityPokemonStat v) => v.value;
  static const Field<EntityPokemonStat, int> _f$value = Field('value', _$value);

  @override
  final MappableFields<EntityPokemonStat> fields = const {
    #name: _f$name,
    #value: _f$value,
  };

  static EntityPokemonStat _instantiate(DecodingData data) {
    return EntityPokemonStat(
      name: data.dec(_f$name),
      value: data.dec(_f$value),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static EntityPokemonStat fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<EntityPokemonStat>(map);
  }

  static EntityPokemonStat fromJson(String json) {
    return ensureInitialized().decodeJson<EntityPokemonStat>(json);
  }
}

mixin EntityPokemonStatMappable {
  String toJson() {
    return EntityPokemonStatMapper.ensureInitialized()
        .encodeJson<EntityPokemonStat>(this as EntityPokemonStat);
  }

  Map<String, dynamic> toMap() {
    return EntityPokemonStatMapper.ensureInitialized()
        .encodeMap<EntityPokemonStat>(this as EntityPokemonStat);
  }

  EntityPokemonStatCopyWith<
    EntityPokemonStat,
    EntityPokemonStat,
    EntityPokemonStat
  >
  get copyWith =>
      _EntityPokemonStatCopyWithImpl<EntityPokemonStat, EntityPokemonStat>(
        this as EntityPokemonStat,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return EntityPokemonStatMapper.ensureInitialized().stringifyValue(
      this as EntityPokemonStat,
    );
  }

  @override
  bool operator ==(Object other) {
    return EntityPokemonStatMapper.ensureInitialized().equalsValue(
      this as EntityPokemonStat,
      other,
    );
  }

  @override
  int get hashCode {
    return EntityPokemonStatMapper.ensureInitialized().hashValue(
      this as EntityPokemonStat,
    );
  }
}

extension EntityPokemonStatValueCopy<$R, $Out>
    on ObjectCopyWith<$R, EntityPokemonStat, $Out> {
  EntityPokemonStatCopyWith<$R, EntityPokemonStat, $Out>
  get $asEntityPokemonStat => $base.as(
    (v, t, t2) => _EntityPokemonStatCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class EntityPokemonStatCopyWith<
  $R,
  $In extends EntityPokemonStat,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? name, int? value});
  EntityPokemonStatCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _EntityPokemonStatCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, EntityPokemonStat, $Out>
    implements EntityPokemonStatCopyWith<$R, EntityPokemonStat, $Out> {
  _EntityPokemonStatCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<EntityPokemonStat> $mapper =
      EntityPokemonStatMapper.ensureInitialized();
  @override
  $R call({String? name, int? value}) => $apply(
    FieldCopyWithData({
      if (name != null) #name: name,
      if (value != null) #value: value,
    }),
  );
  @override
  EntityPokemonStat $make(CopyWithData data) => EntityPokemonStat(
    name: data.get(#name, or: $value.name),
    value: data.get(#value, or: $value.value),
  );

  @override
  EntityPokemonStatCopyWith<$R2, EntityPokemonStat, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _EntityPokemonStatCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

