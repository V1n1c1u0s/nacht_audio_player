import 'dart:typed_data';

class SongModel {
  final String title;
  final String artist;
  final String coverUrl;
  final String url;
  final bool isLocal;
  final Uint8List? coverBytes; // capa extraída dos metadados

  const SongModel({
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.url,
    this.isLocal = false,
    this.coverBytes,
  });
}