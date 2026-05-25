// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SongsTable extends Songs with TableInfo<$SongsTable, Song> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SongsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artistMeta = const VerificationMeta('artist');
  @override
  late final GeneratedColumn<String> artist = GeneratedColumn<String>(
    'artist',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coverUrlMeta = const VerificationMeta(
    'coverUrl',
  );
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
    'cover_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isLocalMeta = const VerificationMeta(
    'isLocal',
  );
  @override
  late final GeneratedColumn<bool> isLocal = GeneratedColumn<bool>(
    'is_local',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_local" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _coverBytesMeta = const VerificationMeta(
    'coverBytes',
  );
  @override
  late final GeneratedColumn<Uint8List> coverBytes = GeneratedColumn<Uint8List>(
    'cover_bytes',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    artist,
    coverUrl,
    url,
    isLocal,
    coverBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'songs';
  @override
  VerificationContext validateIntegrity(
      Insertable<Song> instance, {
        bool isInserting = false,
      }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('artist')) {
      context.handle(
        _artistMeta,
        artist.isAcceptableOrUnknown(data['artist']!, _artistMeta),
      );
    } else if (isInserting) {
      context.missing(_artistMeta);
    }
    if (data.containsKey('cover_url')) {
      context.handle(
        _coverUrlMeta,
        coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_coverUrlMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('is_local')) {
      context.handle(
        _isLocalMeta,
        isLocal.isAcceptableOrUnknown(data['is_local']!, _isLocalMeta),
      );
    }
    if (data.containsKey('cover_bytes')) {
      context.handle(
        _coverBytesMeta,
        coverBytes.isAcceptableOrUnknown(data['cover_bytes']!, _coverBytesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Song map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Song(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      artist: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist'],
      )!,
      coverUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_url'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      isLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_local'],
      )!,
      coverBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}cover_bytes'],
      ),
    );
  }

  @override
  $SongsTable createAlias(String alias) {
    return $SongsTable(attachedDatabase, alias);
  }
}

class Song extends DataClass implements Insertable<Song> {
  final int id;
  final String title;
  final String artist;
  final String coverUrl;
  final String url;
  final bool isLocal;
  final Uint8List? coverBytes;
  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.url,
    required this.isLocal,
    this.coverBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['artist'] = Variable<String>(artist);
    map['cover_url'] = Variable<String>(coverUrl);
    map['url'] = Variable<String>(url);
    map['is_local'] = Variable<bool>(isLocal);
    if (!nullToAbsent || coverBytes != null) {
      map['cover_bytes'] = Variable<Uint8List>(coverBytes);
    }
    return map;
  }

  SongsCompanion toCompanion(bool nullToAbsent) {
    return SongsCompanion(
      id: Value(id),
      title: Value(title),
      artist: Value(artist),
      coverUrl: Value(coverUrl),
      url: Value(url),
      isLocal: Value(isLocal),
      coverBytes: coverBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(coverBytes),
    );
  }

  factory Song.fromJson(
      Map<String, dynamic> json, {
        ValueSerializer? serializer,
      }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Song(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      artist: serializer.fromJson<String>(json['artist']),
      coverUrl: serializer.fromJson<String>(json['coverUrl']),
      url: serializer.fromJson<String>(json['url']),
      isLocal: serializer.fromJson<bool>(json['isLocal']),
      coverBytes: serializer.fromJson<Uint8List?>(json['coverBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'artist': serializer.toJson<String>(artist),
      'coverUrl': serializer.toJson<String>(coverUrl),
      'url': serializer.toJson<String>(url),
      'isLocal': serializer.toJson<bool>(isLocal),
      'coverBytes': serializer.toJson<Uint8List?>(coverBytes),
    };
  }

  Song copyWith({
    int? id,
    String? title,
    String? artist,
    String? coverUrl,
    String? url,
    bool? isLocal,
    Value<Uint8List?> coverBytes = const Value.absent(),
  }) => Song(
    id: id ?? this.id,
    title: title ?? this.title,
    artist: artist ?? this.artist,
    coverUrl: coverUrl ?? this.coverUrl,
    url: url ?? this.url,
    isLocal: isLocal ?? this.isLocal,
    coverBytes: coverBytes.present ? coverBytes.value : this.coverBytes,
  );
  Song copyWithCompanion(SongsCompanion data) {
    return Song(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      artist: data.artist.present ? data.artist.value : this.artist,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
      url: data.url.present ? data.url.value : this.url,
      isLocal: data.isLocal.present ? data.isLocal.value : this.isLocal,
      coverBytes: data.coverBytes.present
          ? data.coverBytes.value
          : this.coverBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Song(')
      ..write('id: $id, ')
      ..write('title: $title, ')
      ..write('artist: $artist, ')
      ..write('coverUrl: $coverUrl, ')
      ..write('url: $url, ')
      ..write('isLocal: $isLocal, ')
      ..write('coverBytes: $coverBytes')
      ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    artist,
    coverUrl,
    url,
    isLocal,
    $driftBlobEquality.hash(coverBytes),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          (other is Song &&
              other.id == this.id &&
              other.title == this.title &&
              other.artist == this.artist &&
              other.coverUrl == this.coverUrl &&
              other.url == this.url &&
              other.isLocal == this.isLocal &&
              $driftBlobEquality.equals(other.coverBytes, this.coverBytes));
}

class SongsCompanion extends UpdateCompanion<Song> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> artist;
  final Value<String> coverUrl;
  final Value<String> url;
  final Value<bool> isLocal;
  final Value<Uint8List?> coverBytes;
  const SongsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.artist = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.url = const Value.absent(),
    this.isLocal = const Value.absent(),
    this.coverBytes = const Value.absent(),
  });
  SongsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String artist,
    required String coverUrl,
    required String url,
    this.isLocal = const Value.absent(),
    this.coverBytes = const Value.absent(),
  }) : title = Value(title),
        artist = Value(artist),
        coverUrl = Value(coverUrl),
        url = Value(url);
  static Insertable<Song> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? artist,
    Expression<String>? coverUrl,
    Expression<String>? url,
    Expression<bool>? isLocal,
    Expression<Uint8List>? coverBytes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (artist != null) 'artist': artist,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (url != null) 'url': url,
      if (isLocal != null) 'is_local': isLocal,
      if (coverBytes != null) 'cover_bytes': coverBytes,
    });
  }

  SongsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? artist,
    Value<String>? coverUrl,
    Value<String>? url,
    Value<bool>? isLocal,
    Value<Uint8List?>? coverBytes,
  }) {
    return SongsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      coverUrl: coverUrl ?? this.coverUrl,
      url: url ?? this.url,
      isLocal: isLocal ?? this.isLocal,
      coverBytes: coverBytes ?? this.coverBytes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (artist.present) {
      map['artist'] = Variable<String>(artist.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (isLocal.present) {
      map['is_local'] = Variable<bool>(isLocal.value);
    }
    if (coverBytes.present) {
      map['cover_bytes'] = Variable<Uint8List>(coverBytes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SongsCompanion(')
      ..write('id: $id, ')
      ..write('title: $title, ')
      ..write('artist: $artist, ')
      ..write('coverUrl: $coverUrl, ')
      ..write('url: $url, ')
      ..write('isLocal: $isLocal, ')
      ..write('coverBytes: $coverBytes')
      ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SongsTable songs = $SongsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [songs];
}

typedef $$SongsTableCreateCompanionBuilder =
SongsCompanion Function({
Value<int> id,
required String title,
required String artist,
required String coverUrl,
required String url,
Value<bool> isLocal,
Value<Uint8List?> coverBytes,
});
typedef $$SongsTableUpdateCompanionBuilder =
SongsCompanion Function({
Value<int> id,
Value<String> title,
Value<String> artist,
Value<String> coverUrl,
Value<String> url,
Value<bool> isLocal,
Value<Uint8List?> coverBytes,
});

class $$SongsTableFilterComposer extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLocal => $composableBuilder(
    column: $table.isLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get coverBytes => $composableBuilder(
    column: $table.coverBytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SongsTableOrderingComposer
    extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLocal => $composableBuilder(
    column: $table.isLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get coverBytes => $composableBuilder(
    column: $table.coverBytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SongsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get artist =>
      $composableBuilder(column: $table.artist, builder: (column) => column);

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<bool> get isLocal =>
      $composableBuilder(column: $table.isLocal, builder: (column) => column);

  GeneratedColumn<Uint8List> get coverBytes => $composableBuilder(
    column: $table.coverBytes,
    builder: (column) => column,
  );
}

class $$SongsTableTableManager
    extends
    RootTableManager<
        _$AppDatabase,
        $SongsTable,
        Song,
        $$SongsTableFilterComposer,
        $$SongsTableOrderingComposer,
        $$SongsTableAnnotationComposer,
        $$SongsTableCreateCompanionBuilder,
        $$SongsTableUpdateCompanionBuilder,
        (Song, BaseReferences<_$AppDatabase, $SongsTable, Song>),
        Song,
        PrefetchHooks Function()
    > {
  $$SongsTableTableManager(_$AppDatabase db, $SongsTable table)
      : super(
    TableManagerState(
      db: db,
      table: table,
      createFilteringComposer: () =>
          $$SongsTableFilterComposer($db: db, $table: table),
      createOrderingComposer: () =>
          $$SongsTableOrderingComposer($db: db, $table: table),
      createComputedFieldComposer: () =>
          $$SongsTableAnnotationComposer($db: db, $table: table),
      updateCompanionCallback:
          ({
        Value<int> id = const Value.absent(),
        Value<String> title = const Value.absent(),
        Value<String> artist = const Value.absent(),
        Value<String> coverUrl = const Value.absent(),
        Value<String> url = const Value.absent(),
        Value<bool> isLocal = const Value.absent(),
        Value<Uint8List?> coverBytes = const Value.absent(),
      }) => SongsCompanion(
        id: id,
        title: title,
        artist: artist,
        coverUrl: coverUrl,
        url: url,
        isLocal: isLocal,
        coverBytes: coverBytes,
      ),
      createCompanionCallback:
          ({
        Value<int> id = const Value.absent(),
        required String title,
        required String artist,
        required String coverUrl,
        required String url,
        Value<bool> isLocal = const Value.absent(),
        Value<Uint8List?> coverBytes = const Value.absent(),
      }) => SongsCompanion.insert(
        id: id,
        title: title,
        artist: artist,
        coverUrl: coverUrl,
        url: url,
        isLocal: isLocal,
        coverBytes: coverBytes,
      ),
      withReferenceMapper: (p0) => p0
          .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
          .toList(),
      prefetchHooksCallback: null,
    ),
  );
}

typedef $$SongsTableProcessedTableManager =
ProcessedTableManager<
    _$AppDatabase,
    $SongsTable,
    Song,
    $$SongsTableFilterComposer,
    $$SongsTableOrderingComposer,
    $$SongsTableAnnotationComposer,
    $$SongsTableCreateCompanionBuilder,
    $$SongsTableUpdateCompanionBuilder,
    (Song, BaseReferences<_$AppDatabase, $SongsTable, Song>),
    Song,
    PrefetchHooks Function()
>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SongsTableTableManager get songs =>
      $$SongsTableTableManager(_db, _db.songs);
}
