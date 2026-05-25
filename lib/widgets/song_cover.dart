import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/song_model.dart';

class SongCover extends StatelessWidget {
  final SongModel song;
  final double size;
  final double borderRadius;

  const SongCover({
    super.key,
    required this.song,
    this.size = 56,
    this.borderRadius = 4,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: song.coverBytes != null
          ? Image.memory(
        song.coverBytes!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(),
      )
          : CachedNetworkImage(
        imageUrl: song.coverUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      ),
    );
  }

  Widget _placeholder() => Container(
    width: size,
    height: size,
    color: const Color(0xFF282828),
    child: Icon(Icons.music_note, color: Colors.grey, size: size * 0.4),
  );
}