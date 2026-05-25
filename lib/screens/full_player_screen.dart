import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/player_provider.dart';
import '../widgets/song_cover.dart';

class FullPlayerScreen extends ConsumerWidget {
  const FullPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentSong = ref.watch(currentSongProvider);
    final player = ref.watch(playerProvider);
    final isPlaying = ref.watch(playerPlayingProvider).value ?? false;
    final isBuffering = ref.watch(bufferingProvider).value ?? false;
    final position = ref.watch(positionProvider).value ?? Duration.zero;
    final duration = ref.watch(durationProvider).value ?? Duration.zero;

    if (currentSong == null) return const SizedBox.shrink();

    final size = MediaQuery.of(context).size;
    final isShort = size.height < 600;

    return Container(
      height: size.height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF5D5D5D), Color(0xFF121212)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_down),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(currentSong.title,
              style:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: [
                SizedBox(height: isShort ? 20 : 40),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: size.height * 0.4,
                  ),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: SongCover(
                      song: currentSong,
                      size: size.width,
                      borderRadius: 8,
                    ),
                  ),
                ),
                SizedBox(height: isShort ? 20 : 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(currentSong.title,
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis),
                          Text(currentSong.artist,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.grey),
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    const Icon(Icons.favorite_border, color: Colors.green),
                  ],
                ),
                const SizedBox(height: 24),
                Slider(
                  value: position.inMilliseconds
                      .toDouble()
                      .clamp(0, duration.inMilliseconds.toDouble()),
                  max: duration.inMilliseconds == 0
                      ? 1
                      : duration.inMilliseconds.toDouble(),
                  onChanged: (v) =>
                      player.seek(Duration(milliseconds: v.toInt())),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_formatDuration(position),
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                    Text(_formatDuration(duration),
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 16),
                FittedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Icon(Icons.shuffle, color: Colors.green),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.skip_previous, size: 48),
                        onPressed: player.previous,
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: player.playOrPause,
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white),
                          child: isBuffering
                              ? const Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(
                                color: Colors.black),
                          )
                              : Icon(
                              isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                              color: Colors.black,
                              size: 40),
                        ),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.skip_next, size: 48),
                        onPressed: player.next,
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.repeat, color: Colors.grey),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final mm = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }
}