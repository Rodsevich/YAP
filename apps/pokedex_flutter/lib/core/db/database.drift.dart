// dart format width=80
// ignore_for_file: type=lint
part of 'database.dart';

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<int> themeMode = GeneratedColumn<int>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _textScaleFactorMeta = const VerificationMeta(
    'textScaleFactor',
  );
  @override
  late final GeneratedColumn<double> textScaleFactor = GeneratedColumn<double>(
    'text_scale_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant<double>(1),
  );
  static const VerificationMeta _themeSpecJsonMeta = const VerificationMeta(
    'themeSpecJson',
  );
  @override
  late final GeneratedColumn<String> themeSpecJson = GeneratedColumn<String>(
    'theme_spec_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    locale,
    themeMode,
    textScaleFactor,
    themeSpecJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('text_scale_factor')) {
      context.handle(
        _textScaleFactorMeta,
        textScaleFactor.isAcceptableOrUnknown(
          data['text_scale_factor']!,
          _textScaleFactorMeta,
        ),
      );
    }
    if (data.containsKey('theme_spec_json')) {
      context.handle(
        _themeSpecJsonMeta,
        themeSpecJson.isAcceptableOrUnknown(
          data['theme_spec_json']!,
          _themeSpecJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theme_mode'],
      )!,
      textScaleFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}text_scale_factor'],
      )!,
      themeSpecJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_spec_json'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  /// Row id; the app only ever writes row 1.
  final int id;

  /// Language code of the locale the user picked, or null to follow the system.
  final String? locale;

  /// Index into `ThemeMode.values`.
  final int themeMode;

  /// The user's text-scale preference (1 = the system's own scale).
  final double textScaleFactor;

  /// The active `OfThemeSpec`, JSON-encoded, or null for the app default.
  final String? themeSpecJson;
  const AppSetting({
    required this.id,
    this.locale,
    required this.themeMode,
    required this.textScaleFactor,
    this.themeSpecJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || locale != null) {
      map['locale'] = Variable<String>(locale);
    }
    map['theme_mode'] = Variable<int>(themeMode);
    map['text_scale_factor'] = Variable<double>(textScaleFactor);
    if (!nullToAbsent || themeSpecJson != null) {
      map['theme_spec_json'] = Variable<String>(themeSpecJson);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      locale: locale == null && nullToAbsent
          ? const Value.absent()
          : Value(locale),
      themeMode: Value(themeMode),
      textScaleFactor: Value(textScaleFactor),
      themeSpecJson: themeSpecJson == null && nullToAbsent
          ? const Value.absent()
          : Value(themeSpecJson),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      locale: serializer.fromJson<String?>(json['locale']),
      themeMode: serializer.fromJson<int>(json['themeMode']),
      textScaleFactor: serializer.fromJson<double>(json['textScaleFactor']),
      themeSpecJson: serializer.fromJson<String?>(json['themeSpecJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'locale': serializer.toJson<String?>(locale),
      'themeMode': serializer.toJson<int>(themeMode),
      'textScaleFactor': serializer.toJson<double>(textScaleFactor),
      'themeSpecJson': serializer.toJson<String?>(themeSpecJson),
    };
  }

  AppSetting copyWith({
    int? id,
    Value<String?> locale = const Value.absent(),
    int? themeMode,
    double? textScaleFactor,
    Value<String?> themeSpecJson = const Value.absent(),
  }) => AppSetting(
    id: id ?? this.id,
    locale: locale.present ? locale.value : this.locale,
    themeMode: themeMode ?? this.themeMode,
    textScaleFactor: textScaleFactor ?? this.textScaleFactor,
    themeSpecJson: themeSpecJson.present
        ? themeSpecJson.value
        : this.themeSpecJson,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      locale: data.locale.present ? data.locale.value : this.locale,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      textScaleFactor: data.textScaleFactor.present
          ? data.textScaleFactor.value
          : this.textScaleFactor,
      themeSpecJson: data.themeSpecJson.present
          ? data.themeSpecJson.value
          : this.themeSpecJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('themeMode: $themeMode, ')
          ..write('textScaleFactor: $textScaleFactor, ')
          ..write('themeSpecJson: $themeSpecJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, locale, themeMode, textScaleFactor, themeSpecJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.locale == this.locale &&
          other.themeMode == this.themeMode &&
          other.textScaleFactor == this.textScaleFactor &&
          other.themeSpecJson == this.themeSpecJson);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String?> locale;
  final Value<int> themeMode;
  final Value<double> textScaleFactor;
  final Value<String?> themeSpecJson;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.locale = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.textScaleFactor = const Value.absent(),
    this.themeSpecJson = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.locale = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.textScaleFactor = const Value.absent(),
    this.themeSpecJson = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? locale,
    Expression<int>? themeMode,
    Expression<double>? textScaleFactor,
    Expression<String>? themeSpecJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locale != null) 'locale': locale,
      if (themeMode != null) 'theme_mode': themeMode,
      if (textScaleFactor != null) 'text_scale_factor': textScaleFactor,
      if (themeSpecJson != null) 'theme_spec_json': themeSpecJson,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String?>? locale,
    Value<int>? themeMode,
    Value<double>? textScaleFactor,
    Value<String?>? themeSpecJson,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
      themeSpecJson: themeSpecJson ?? this.themeSpecJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<int>(themeMode.value);
    }
    if (textScaleFactor.present) {
      map['text_scale_factor'] = Variable<double>(textScaleFactor.value);
    }
    if (themeSpecJson.present) {
      map['theme_spec_json'] = Variable<String>(themeSpecJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('themeMode: $themeMode, ')
          ..write('textScaleFactor: $textScaleFactor, ')
          ..write('themeSpecJson: $themeSpecJson')
          ..write(')'))
        .toString();
  }
}

class $CachedPokemonsTable extends CachedPokemons
    with TableInfo<$CachedPokemonsTable, CachedPokemon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPokemonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageOffsetMeta = const VerificationMeta(
    'pageOffset',
  );
  @override
  late final GeneratedColumn<int> pageOffset = GeneratedColumn<int>(
    'page_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<int> cachedAt = GeneratedColumn<int>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    imageUrl,
    pageOffset,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_pokemons';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPokemon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('page_offset')) {
      context.handle(
        _pageOffsetMeta,
        pageOffset.isAcceptableOrUnknown(data['page_offset']!, _pageOffsetMeta),
      );
    } else if (isInserting) {
      context.missing(_pageOffsetMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPokemon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPokemon(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      pageOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_offset'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $CachedPokemonsTable createAlias(String alias) {
    return $CachedPokemonsTable(attachedDatabase, alias);
  }
}

class CachedPokemon extends DataClass implements Insertable<CachedPokemon> {
  /// Pokedex number (1..N); primary key.
  final int id;

  /// Pokemon name, e.g. `bulbasaur`.
  final String name;

  /// Thumbnail url resolved from the pokedex number.
  final String imageUrl;

  /// Offset of the page this row was fetched in; lets the cubit know which
  /// pages are already cached.
  final int pageOffset;

  /// When the row was cached (epoch ms); used for cache invalidation.
  final int cachedAt;
  const CachedPokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.pageOffset,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['image_url'] = Variable<String>(imageUrl);
    map['page_offset'] = Variable<int>(pageOffset);
    map['cached_at'] = Variable<int>(cachedAt);
    return map;
  }

  CachedPokemonsCompanion toCompanion(bool nullToAbsent) {
    return CachedPokemonsCompanion(
      id: Value(id),
      name: Value(name),
      imageUrl: Value(imageUrl),
      pageOffset: Value(pageOffset),
      cachedAt: Value(cachedAt),
    );
  }

  factory CachedPokemon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPokemon(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      pageOffset: serializer.fromJson<int>(json['pageOffset']),
      cachedAt: serializer.fromJson<int>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'pageOffset': serializer.toJson<int>(pageOffset),
      'cachedAt': serializer.toJson<int>(cachedAt),
    };
  }

  CachedPokemon copyWith({
    int? id,
    String? name,
    String? imageUrl,
    int? pageOffset,
    int? cachedAt,
  }) => CachedPokemon(
    id: id ?? this.id,
    name: name ?? this.name,
    imageUrl: imageUrl ?? this.imageUrl,
    pageOffset: pageOffset ?? this.pageOffset,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  CachedPokemon copyWithCompanion(CachedPokemonsCompanion data) {
    return CachedPokemon(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      pageOffset: data.pageOffset.present
          ? data.pageOffset.value
          : this.pageOffset,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPokemon(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('pageOffset: $pageOffset, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, imageUrl, pageOffset, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPokemon &&
          other.id == this.id &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.pageOffset == this.pageOffset &&
          other.cachedAt == this.cachedAt);
}

class CachedPokemonsCompanion extends UpdateCompanion<CachedPokemon> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> imageUrl;
  final Value<int> pageOffset;
  final Value<int> cachedAt;
  const CachedPokemonsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.pageOffset = const Value.absent(),
    this.cachedAt = const Value.absent(),
  });
  CachedPokemonsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String imageUrl,
    required int pageOffset,
    required int cachedAt,
  }) : name = Value(name),
       imageUrl = Value(imageUrl),
       pageOffset = Value(pageOffset),
       cachedAt = Value(cachedAt);
  static Insertable<CachedPokemon> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<int>? pageOffset,
    Expression<int>? cachedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (pageOffset != null) 'page_offset': pageOffset,
      if (cachedAt != null) 'cached_at': cachedAt,
    });
  }

  CachedPokemonsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? imageUrl,
    Value<int>? pageOffset,
    Value<int>? cachedAt,
  }) {
    return CachedPokemonsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      pageOffset: pageOffset ?? this.pageOffset,
      cachedAt: cachedAt ?? this.cachedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (pageOffset.present) {
      map['page_offset'] = Variable<int>(pageOffset.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<int>(cachedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPokemonsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('pageOffset: $pageOffset, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }
}

class $CachedPokemonDetailsTable extends CachedPokemonDetails
    with TableInfo<$CachedPokemonDetailsTable, CachedPokemonDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPokemonDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<int> cachedAt = GeneratedColumn<int>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson, cachedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_pokemon_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPokemonDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPokemonDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPokemonDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $CachedPokemonDetailsTable createAlias(String alias) {
    return $CachedPokemonDetailsTable(attachedDatabase, alias);
  }
}

class CachedPokemonDetail extends DataClass
    implements Insertable<CachedPokemonDetail> {
  /// Pokedex number; primary key.
  final int id;

  /// The raw PokéAPI `/pokemon/{id}` JSON, so the detail screen can render
  /// offline exactly what the API returns online.
  final String payloadJson;

  /// When the row was cached (epoch ms).
  final int cachedAt;
  const CachedPokemonDetail({
    required this.id,
    required this.payloadJson,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    map['cached_at'] = Variable<int>(cachedAt);
    return map;
  }

  CachedPokemonDetailsCompanion toCompanion(bool nullToAbsent) {
    return CachedPokemonDetailsCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
      cachedAt: Value(cachedAt),
    );
  }

  factory CachedPokemonDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPokemonDetail(
      id: serializer.fromJson<int>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      cachedAt: serializer.fromJson<int>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'cachedAt': serializer.toJson<int>(cachedAt),
    };
  }

  CachedPokemonDetail copyWith({int? id, String? payloadJson, int? cachedAt}) =>
      CachedPokemonDetail(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
        cachedAt: cachedAt ?? this.cachedAt,
      );
  CachedPokemonDetail copyWithCompanion(CachedPokemonDetailsCompanion data) {
    return CachedPokemonDetail(
      id: data.id.present ? data.id.value : this.id,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPokemonDetail(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPokemonDetail &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson &&
          other.cachedAt == this.cachedAt);
}

class CachedPokemonDetailsCompanion
    extends UpdateCompanion<CachedPokemonDetail> {
  final Value<int> id;
  final Value<String> payloadJson;
  final Value<int> cachedAt;
  const CachedPokemonDetailsCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.cachedAt = const Value.absent(),
  });
  CachedPokemonDetailsCompanion.insert({
    this.id = const Value.absent(),
    required String payloadJson,
    required int cachedAt,
  }) : payloadJson = Value(payloadJson),
       cachedAt = Value(cachedAt);
  static Insertable<CachedPokemonDetail> custom({
    Expression<int>? id,
    Expression<String>? payloadJson,
    Expression<int>? cachedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (cachedAt != null) 'cached_at': cachedAt,
    });
  }

  CachedPokemonDetailsCompanion copyWith({
    Value<int>? id,
    Value<String>? payloadJson,
    Value<int>? cachedAt,
  }) {
    return CachedPokemonDetailsCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      cachedAt: cachedAt ?? this.cachedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<int>(cachedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPokemonDetailsCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $CachedPokemonsTable cachedPokemons = $CachedPokemonsTable(this);
  late final $CachedPokemonDetailsTable cachedPokemonDetails =
      $CachedPokemonDetailsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appSettings,
    cachedPokemons,
    cachedPokemonDetails,
  ];
}

typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String?> locale,
      Value<int> themeMode,
      Value<double> textScaleFactor,
      Value<String?> themeSpecJson,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String?> locale,
      Value<int> themeMode,
      Value<double> textScaleFactor,
      Value<String?> themeSpecJson,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeSpecJson => $composableBuilder(
    column: $table.themeSpecJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeSpecJson => $composableBuilder(
    column: $table.themeSpecJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<int> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeSpecJson => $composableBuilder(
    column: $table.themeSpecJson,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<int> themeMode = const Value.absent(),
                Value<double> textScaleFactor = const Value.absent(),
                Value<String?> themeSpecJson = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                locale: locale,
                themeMode: themeMode,
                textScaleFactor: textScaleFactor,
                themeSpecJson: themeSpecJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<int> themeMode = const Value.absent(),
                Value<double> textScaleFactor = const Value.absent(),
                Value<String?> themeSpecJson = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                locale: locale,
                themeMode: themeMode,
                textScaleFactor: textScaleFactor,
                themeSpecJson: themeSpecJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$CachedPokemonsTableCreateCompanionBuilder =
    CachedPokemonsCompanion Function({
      Value<int> id,
      required String name,
      required String imageUrl,
      required int pageOffset,
      required int cachedAt,
    });
typedef $$CachedPokemonsTableUpdateCompanionBuilder =
    CachedPokemonsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> imageUrl,
      Value<int> pageOffset,
      Value<int> cachedAt,
    });

class $$CachedPokemonsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPokemonsTable> {
  $$CachedPokemonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPokemonsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPokemonsTable> {
  $$CachedPokemonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPokemonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPokemonsTable> {
  $$CachedPokemonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$CachedPokemonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedPokemonsTable,
          CachedPokemon,
          $$CachedPokemonsTableFilterComposer,
          $$CachedPokemonsTableOrderingComposer,
          $$CachedPokemonsTableAnnotationComposer,
          $$CachedPokemonsTableCreateCompanionBuilder,
          $$CachedPokemonsTableUpdateCompanionBuilder,
          (
            CachedPokemon,
            BaseReferences<_$AppDatabase, $CachedPokemonsTable, CachedPokemon>,
          ),
          CachedPokemon,
          PrefetchHooks Function()
        > {
  $$CachedPokemonsTableTableManager(
    _$AppDatabase db,
    $CachedPokemonsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPokemonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPokemonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPokemonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<int> pageOffset = const Value.absent(),
                Value<int> cachedAt = const Value.absent(),
              }) => CachedPokemonsCompanion(
                id: id,
                name: name,
                imageUrl: imageUrl,
                pageOffset: pageOffset,
                cachedAt: cachedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String imageUrl,
                required int pageOffset,
                required int cachedAt,
              }) => CachedPokemonsCompanion.insert(
                id: id,
                name: name,
                imageUrl: imageUrl,
                pageOffset: pageOffset,
                cachedAt: cachedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedPokemonsTable, CachedPokemon>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedPokemonsTable,
                    CachedPokemon
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPokemonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedPokemonsTable,
      CachedPokemon,
      $$CachedPokemonsTableFilterComposer,
      $$CachedPokemonsTableOrderingComposer,
      $$CachedPokemonsTableAnnotationComposer,
      $$CachedPokemonsTableCreateCompanionBuilder,
      $$CachedPokemonsTableUpdateCompanionBuilder,
      (
        CachedPokemon,
        BaseReferences<_$AppDatabase, $CachedPokemonsTable, CachedPokemon>,
      ),
      CachedPokemon,
      PrefetchHooks Function()
    >;
typedef $$CachedPokemonDetailsTableCreateCompanionBuilder =
    CachedPokemonDetailsCompanion Function({
      Value<int> id,
      required String payloadJson,
      required int cachedAt,
    });
typedef $$CachedPokemonDetailsTableUpdateCompanionBuilder =
    CachedPokemonDetailsCompanion Function({
      Value<int> id,
      Value<String> payloadJson,
      Value<int> cachedAt,
    });

class $$CachedPokemonDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPokemonDetailsTable> {
  $$CachedPokemonDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPokemonDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPokemonDetailsTable> {
  $$CachedPokemonDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPokemonDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPokemonDetailsTable> {
  $$CachedPokemonDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$CachedPokemonDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedPokemonDetailsTable,
          CachedPokemonDetail,
          $$CachedPokemonDetailsTableFilterComposer,
          $$CachedPokemonDetailsTableOrderingComposer,
          $$CachedPokemonDetailsTableAnnotationComposer,
          $$CachedPokemonDetailsTableCreateCompanionBuilder,
          $$CachedPokemonDetailsTableUpdateCompanionBuilder,
          (
            CachedPokemonDetail,
            BaseReferences<
              _$AppDatabase,
              $CachedPokemonDetailsTable,
              CachedPokemonDetail
            >,
          ),
          CachedPokemonDetail,
          PrefetchHooks Function()
        > {
  $$CachedPokemonDetailsTableTableManager(
    _$AppDatabase db,
    $CachedPokemonDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPokemonDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPokemonDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CachedPokemonDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> cachedAt = const Value.absent(),
              }) => CachedPokemonDetailsCompanion(
                id: id,
                payloadJson: payloadJson,
                cachedAt: cachedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String payloadJson,
                required int cachedAt,
              }) => CachedPokemonDetailsCompanion.insert(
                id: id,
                payloadJson: payloadJson,
                cachedAt: cachedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedPokemonDetailsTable, CachedPokemonDetail>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedPokemonDetailsTable,
                    CachedPokemonDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPokemonDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedPokemonDetailsTable,
      CachedPokemonDetail,
      $$CachedPokemonDetailsTableFilterComposer,
      $$CachedPokemonDetailsTableOrderingComposer,
      $$CachedPokemonDetailsTableAnnotationComposer,
      $$CachedPokemonDetailsTableCreateCompanionBuilder,
      $$CachedPokemonDetailsTableUpdateCompanionBuilder,
      (
        CachedPokemonDetail,
        BaseReferences<
          _$AppDatabase,
          $CachedPokemonDetailsTable,
          CachedPokemonDetail
        >,
      ),
      CachedPokemonDetail,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$CachedPokemonsTableTableManager get cachedPokemons =>
      $$CachedPokemonsTableTableManager(_db, _db.cachedPokemons);
  $$CachedPokemonDetailsTableTableManager get cachedPokemonDetails =>
      $$CachedPokemonDetailsTableTableManager(_db, _db.cachedPokemonDetails);
}
