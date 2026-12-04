// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'pokedex.model.dart';

class ModelPokemonMapper extends ClassMapperBase<ModelPokemon> {
  ModelPokemonMapper._();

  static ModelPokemonMapper? _instance;
  static ModelPokemonMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ModelPokemonMapper._());
      ModelPokemonStatMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ModelPokemon';

  static int _$id(ModelPokemon v) => v.id;
  static const Field<ModelPokemon, int> _f$id = Field('id', _$id);
  static String _$name(ModelPokemon v) => v.name;
  static const Field<ModelPokemon, String> _f$name = Field('name', _$name);
  static String _$imageUrl(ModelPokemon v) => v.imageUrl;
  static const Field<ModelPokemon, String> _f$imageUrl = Field(
    'imageUrl',
    _$imageUrl,
  );
  static List<String> _$types(ModelPokemon v) => v.types;
  static const Field<ModelPokemon, List<String>> _f$types = Field(
    'types',
    _$types,
    opt: true,
    def: const <String>[],
  );
  static int? _$height(ModelPokemon v) => v.height;
  static const Field<ModelPokemon, int> _f$height = Field(
    'height',
    _$height,
    opt: true,
  );
  static int? _$weight(ModelPokemon v) => v.weight;
  static const Field<ModelPokemon, int> _f$weight = Field(
    'weight',
    _$weight,
    opt: true,
  );
  static List<ModelPokemonStat> _$stats(ModelPokemon v) => v.stats;
  static const Field<ModelPokemon, List<ModelPokemonStat>> _f$stats = Field(
    'stats',
    _$stats,
    opt: true,
    def: const <ModelPokemonStat>[],
  );

  @override
  final MappableFields<ModelPokemon> fields = const {
    #id: _f$id,
    #name: _f$name,
    #imageUrl: _f$imageUrl,
    #types: _f$types,
    #height: _f$height,
    #weight: _f$weight,
    #stats: _f$stats,
  };

  static ModelPokemon _instantiate(DecodingData data) {
    return ModelPokemon(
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

  static ModelPokemon fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ModelPokemon>(map);
  }

  static ModelPokemon fromJson(String json) {
    return ensureInitialized().decodeJson<ModelPokemon>(json);
  }
}

mixin ModelPokemonMappable {
  String toJson() {
    return ModelPokemonMapper.ensureInitialized().encodeJson<ModelPokemon>(
      this as ModelPokemon,
    );
  }

  Map<String, dynamic> toMap() {
    return ModelPokemonMapper.ensureInitialized().encodeMap<ModelPokemon>(
      this as ModelPokemon,
    );
  }

  ModelPokemonCopyWith<ModelPokemon, ModelPokemon, ModelPokemon> get copyWith =>
      _ModelPokemonCopyWithImpl<ModelPokemon, ModelPokemon>(
        this as ModelPokemon,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ModelPokemonMapper.ensureInitialized().stringifyValue(
      this as ModelPokemon,
    );
  }

  @override
  bool operator ==(Object other) {
    return ModelPokemonMapper.ensureInitialized().equalsValue(
      this as ModelPokemon,
      other,
    );
  }

  @override
  int get hashCode {
    return ModelPokemonMapper.ensureInitialized().hashValue(
      this as ModelPokemon,
    );
  }
}

extension ModelPokemonValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ModelPokemon, $Out> {
  ModelPokemonCopyWith<$R, ModelPokemon, $Out> get $asModelPokemon =>
      $base.as((v, t, t2) => _ModelPokemonCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ModelPokemonCopyWith<$R, $In extends ModelPokemon, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get types;
  ListCopyWith<
    $R,
    ModelPokemonStat,
    ModelPokemonStatCopyWith<$R, ModelPokemonStat, ModelPokemonStat>
  >
  get stats;
  $R call({
    int? id,
    String? name,
    String? imageUrl,
    List<String>? types,
    int? height,
    int? weight,
    List<ModelPokemonStat>? stats,
  });
  ModelPokemonCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ModelPokemonCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ModelPokemon, $Out>
    implements ModelPokemonCopyWith<$R, ModelPokemon, $Out> {
  _ModelPokemonCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ModelPokemon> $mapper =
      ModelPokemonMapper.ensureInitialized();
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
    ModelPokemonStat,
    ModelPokemonStatCopyWith<$R, ModelPokemonStat, ModelPokemonStat>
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
    List<ModelPokemonStat>? stats,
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
  ModelPokemon $make(CopyWithData data) => ModelPokemon(
    id: data.get(#id, or: $value.id),
    name: data.get(#name, or: $value.name),
    imageUrl: data.get(#imageUrl, or: $value.imageUrl),
    types: data.get(#types, or: $value.types),
    height: data.get(#height, or: $value.height),
    weight: data.get(#weight, or: $value.weight),
    stats: data.get(#stats, or: $value.stats),
  );

  @override
  ModelPokemonCopyWith<$R2, ModelPokemon, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ModelPokemonCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class ModelPokemonStatMapper extends ClassMapperBase<ModelPokemonStat> {
  ModelPokemonStatMapper._();

  static ModelPokemonStatMapper? _instance;
  static ModelPokemonStatMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ModelPokemonStatMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ModelPokemonStat';

  static String _$name(ModelPokemonStat v) => v.name;
  static const Field<ModelPokemonStat, String> _f$name = Field('name', _$name);
  static int _$value(ModelPokemonStat v) => v.value;
  static const Field<ModelPokemonStat, int> _f$value = Field('value', _$value);

  @override
  final MappableFields<ModelPokemonStat> fields = const {
    #name: _f$name,
    #value: _f$value,
  };

  static ModelPokemonStat _instantiate(DecodingData data) {
    return ModelPokemonStat(name: data.dec(_f$name), value: data.dec(_f$value));
  }

  @override
  final Function instantiate = _instantiate;

  static ModelPokemonStat fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ModelPokemonStat>(map);
  }

  static ModelPokemonStat fromJson(String json) {
    return ensureInitialized().decodeJson<ModelPokemonStat>(json);
  }
}

mixin ModelPokemonStatMappable {
  String toJson() {
    return ModelPokemonStatMapper.ensureInitialized()
        .encodeJson<ModelPokemonStat>(this as ModelPokemonStat);
  }

  Map<String, dynamic> toMap() {
    return ModelPokemonStatMapper.ensureInitialized()
        .encodeMap<ModelPokemonStat>(this as ModelPokemonStat);
  }

  ModelPokemonStatCopyWith<ModelPokemonStat, ModelPokemonStat, ModelPokemonStat>
  get copyWith =>
      _ModelPokemonStatCopyWithImpl<ModelPokemonStat, ModelPokemonStat>(
        this as ModelPokemonStat,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ModelPokemonStatMapper.ensureInitialized().stringifyValue(
      this as ModelPokemonStat,
    );
  }

  @override
  bool operator ==(Object other) {
    return ModelPokemonStatMapper.ensureInitialized().equalsValue(
      this as ModelPokemonStat,
      other,
    );
  }

  @override
  int get hashCode {
    return ModelPokemonStatMapper.ensureInitialized().hashValue(
      this as ModelPokemonStat,
    );
  }
}

extension ModelPokemonStatValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ModelPokemonStat, $Out> {
  ModelPokemonStatCopyWith<$R, ModelPokemonStat, $Out>
  get $asModelPokemonStat =>
      $base.as((v, t, t2) => _ModelPokemonStatCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ModelPokemonStatCopyWith<$R, $In extends ModelPokemonStat, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? name, int? value});
  ModelPokemonStatCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ModelPokemonStatCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ModelPokemonStat, $Out>
    implements ModelPokemonStatCopyWith<$R, ModelPokemonStat, $Out> {
  _ModelPokemonStatCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ModelPokemonStat> $mapper =
      ModelPokemonStatMapper.ensureInitialized();
  @override
  $R call({String? name, int? value}) => $apply(
    FieldCopyWithData({
      if (name != null) #name: name,
      if (value != null) #value: value,
    }),
  );
  @override
  ModelPokemonStat $make(CopyWithData data) => ModelPokemonStat(
    name: data.get(#name, or: $value.name),
    value: data.get(#value, or: $value.value),
  );

  @override
  ModelPokemonStatCopyWith<$R2, ModelPokemonStat, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ModelPokemonStatCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

