
// songs_provider.dart

import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:docman/docman.dart' as saf;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database.dart';
import '../models/song_model.dart';
import '../utils/metadata_reader.dart';
import 'database_provider.dart';

const _kCoverFallback =
    'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?q=80&w=1000&auto=format&fit=crop';

const _kAllowedExtensions = [
  '.mp3',
  '.mp4',
  '.m4a',
  '.wav',
  '.webm',
  '.mkv',
  '.flac',
  '.opus',
];

class LocalSongsNotifier extends AsyncNotifier<List<SongModel>> {
  @override
  Future<List<SongModel>> build() async {
    final db = ref.read(databaseProvider);

    final saved = await db.getAllSongs();

    return saved
        .map(
          (s) => SongModel(
        title: s.title,
        artist: s.artist,
        coverUrl: s.coverUrl,
        url: s.url,
        isLocal: s.isLocal,
        coverBytes: s.coverBytes,
      ),
    )
        .toList();
  }

  Future<void> pickFiles() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'mp3',
        'mp4',
        'm4a',
        'wav',
        'webm',
        'mkv',
        'flac',
        'opus',
      ],
      allowMultiple: true,
    );

    if (result == null) return;

    final songs = await Future.wait(
      result.files
          .where((f) => f.path != null)
          .map((f) => _songFromPath(f.path!)),
    );

    await _addSongs(songs);
  }

  Future<void> pickFolder() async {
    final newSongs = Platform.isAndroid
        ? await _pickFolderAndroid()
        : await _pickFolderDesktop();

    if (newSongs.isNotEmpty) {
      await _addSongs(newSongs);
    }
  }


  Future<List<SongModel>> _pickFolderAndroid() async {
    final current = state.asData?.value ?? [];
    final existing = current.map((s) => s.url).toSet();

    final dir = await saf.DocMan.pick.directory();
    if (dir == null) return [];

    final docs = await dir.listDocuments();

    final files = docs.where((doc) {
      if (doc.isDirectory) return false;

      final ext = p.extension(doc.name ?? '').toLowerCase();
      return _kAllowedExtensions.contains(ext) &&
          !existing.contains(doc.uri.toString());
    }).toList();

    final songs = await Future.wait(
      files.map((doc) => _songFromDocument(doc)),
    );

    return songs;
  }


  Future<List<SongModel>> _pickFolderDesktop() async {
    final current = state.asData?.value ?? [];

    final existing = current.map((s) => s.url).toSet();

    final selectedDir =
    await FilePicker.platform.getDirectoryPath();

    if (selectedDir == null) return [];

    try {
      final files = Directory(selectedDir)
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) {
        final name = p.basename(file.path);

        if (name.startsWith('.')) return false;

        if (existing.contains(file.path)) return false;

        return _kAllowedExtensions.contains(
          p.extension(file.path).toLowerCase(),
        );
      }).toList();

      return Future.wait(
        files.map((f) => _songFromPath(f.path)),
      );
    } catch (e) {
      debugPrint('Desktop folder scan failed: $e');

      return [];
    }
  }

  Future<SongModel> _songFromDocument(dynamic doc) async {
    final uri = Uri.parse(doc.uri.toString());
    final fileName = doc.name ?? p.basename(uri.path);

    String cleanName = Uri.decodeComponent(fileName);
    if (cleanName.contains('primary:')) {
      cleanName = cleanName.split('primary:').last;
    }

    final meta = await readAudioMeta(uri.toString());

    return SongModel(
      title: meta.title,
      artist: meta.artist,
      coverUrl: _kCoverFallback,
      url: uri.toString(),
      isLocal: true,
      coverBytes: meta.coverBytes,
    );
  }



  Future<SongModel> _songFromPath(String path) async {

    final meta = await readAudioMeta(path);

    return SongModel(
      title: meta.title,
      artist: meta.artist,
      coverUrl: _kCoverFallback,
      url: path,
      isLocal: true,
      coverBytes: meta.coverBytes,
    );
  }

  Future<void> _addSongs(List<SongModel> newSongs) async {
    final current = state.asData?.value ?? [];

    final existing = current
        .map((s) => s.url.trim())
        .toSet();

    final unique = newSongs.where((s) {
      final url = s.url.trim();
      return !existing.contains(url);
    }).toList();

    if (unique.isEmpty) return;

    state = AsyncData([
      ...current,
      ...unique,
    ]);

    final db = ref.read(databaseProvider);

    await db.insertMultipleSongs(
      unique.map((s) {
        return SongsCompanion(
          title: Value(s.title),
          artist: Value(s.artist),
          coverUrl: Value(s.coverUrl),
          url: Value(s.url.trim()),
          isLocal: Value(s.isLocal),
          coverBytes: Value(s.coverBytes),
        );
      }).toList(),
    );
  }

  Future<void> removeSong(SongModel song) async {
    final current = state.asData?.value ?? [];

    state = AsyncData(
      current.where((s) => s.url != song.url).toList(),
    );

    final db = ref.read(databaseProvider);

    await db.deleteSongByUrl(song.url);
  }
}

final localSongsProvider =
AsyncNotifierProvider<
    LocalSongsNotifier,
    List<SongModel>
>(
  LocalSongsNotifier.new,
);
