import 'dart:io';
import 'dart:typed_data';
import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:path/path.dart' as p;
import 'package:uri_content/uri_content.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class AudioMeta {
  final String title;
  final String artist;
  final Uint8List? coverBytes;

  const AudioMeta({
    required this.title,
    required this.artist,
    this.coverBytes,
  });
}

final _uriContent = UriContent();

/// Lê metadata a partir de bytes (para content://)
Future<AudioMeta> readMetadataBytes(Uint8List bytes) async {
  try {
    final metadata = await readMetadataBytes(
        bytes
    ); // Note: verifique se o pacote tem esse nome exato

    return AudioMeta(
      title: metadata.title?.isNotEmpty == true
          ? metadata.title!
          : "Unknown",
      artist: metadata.artist?.isNotEmpty == true
          ? metadata.artist!
          : 'Unknown Artist',
      coverBytes: metadata.coverBytes?.isNotEmpty == true
          ? metadata.coverBytes! : null,
    );
  } catch (e) {
    debugPrint('Erro em readMetadataBytes: $e');
    return AudioMeta(
      title: "Unknown",
      artist: 'Unknown Artist',
    );
  }
}

final _metadataCache = <String, AudioMeta>{}; // Cache simples

Future<AudioMeta> readAudioMeta(String url) async {
  // Cache
  if (_metadataCache.containsKey(url)) {
    return _metadataCache[url]!;
  }

  // ==================== CASO SAF (content://) ====================
  if (url.startsWith('content://')) {
    File? tempFile;

    try {
      final uri = Uri.parse(url);
      String fileName = p.basename(url);
      fileName = Uri.decodeComponent(fileName);
      if (fileName.contains('primary:')) {
        fileName = fileName.split('primary:').last;
      }

      // Tenta ler só os primeiros bytes (geralmente metadata fica no início)
      final stream = _uriContent.getContentStream(uri, bufferSize: 1024 * 512); // 512KB
      final bytesBuilder = BytesBuilder();
      int totalBytes = 0;

      await for (final chunk in stream) {
        bytesBuilder.add(chunk);
        totalBytes += chunk.length;
        if (totalBytes > 1024 * 1024 * 8) break; // máximo 8MB
      }

      final Uint8List bytes = bytesBuilder.toBytes();

      if (bytes.isNotEmpty) {
        tempFile = File('${(await getTemporaryDirectory()).path}/temp_meta_${DateTime.now().millisecondsSinceEpoch}.tmp');
        await tempFile.writeAsBytes(bytes);

        final metadata = await readMetadata(tempFile, getImage: true);

        final result = AudioMeta(
          title: metadata.title?.isNotEmpty == true ? metadata.title! : p.basenameWithoutExtension(fileName),
          artist: metadata.artist?.isNotEmpty == true ? metadata.artist! : 'Unknown Artist',
          coverBytes: metadata.pictures.isNotEmpty ? metadata.pictures.first.bytes : null,
        );

        _metadataCache[url] = result;
        return result;
      }
    } catch (e) {
      debugPrint('Erro metadata SAF: $e');
    } finally {
      if (tempFile != null && await tempFile.exists()) {
        tempFile.delete().catchError((_) {});
      }
    }

    // Fallback
    String fileName = p.basename(url);
    fileName = Uri.decodeComponent(fileName);
    if (fileName.contains('primary:')) fileName = fileName.split('primary:').last;

    final result = AudioMeta(
      title: p.basenameWithoutExtension(fileName),
      artist: 'Unknown Artist',
    );
    _metadataCache[url] = result;
    return result;
  }

  // ==================== CASO NORMAL ====================
  try {
    final file = File(url);
    final metadata = await readMetadata(file, getImage: true);

    final result = AudioMeta(
      title: metadata.title?.isNotEmpty == true ? metadata.title! : p.basenameWithoutExtension(url),
      artist: metadata.artist?.isNotEmpty == true ? metadata.artist! : 'Unknown Artist',
      coverBytes: metadata.pictures.isNotEmpty ? metadata.pictures.first.bytes : null,
    );
    _metadataCache[url] = result;
    return result;
  } catch (_) {
    final result = AudioMeta(
      title: p.basenameWithoutExtension(url),
      artist: 'Unknown Artist',
    );
    _metadataCache[url] = result;
    return result;
  }
}