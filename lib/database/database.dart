import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:typed_data';

part 'database.g.dart';

class Songs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get artist => text()();
  TextColumn get coverUrl => text()();
  TextColumn get url => text().unique()();
  BoolColumn get isLocal => boolean().withDefault(const Constant(true))();
  Column<Uint8List> get coverBytes => blob().nullable()();
}

@DriftDatabase(tables: [Songs])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(songs, songs.coverBytes);
      }
    },
  );

  // Helpers
  Future<List<Song>> getAllSongs() => select(songs).get();
  Future<int> deleteSongByUrl(String url) => (delete(songs)..where((t) => t.url.equals(url))).go();
  Future<void> clearLibrary() => delete(songs).go();

  Future insertMultipleSongs(List<SongsCompanion> songList) async {
    await batch((batch) {
      batch.insertAll(songs, songList, mode: InsertMode.insertOrIgnore);
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
