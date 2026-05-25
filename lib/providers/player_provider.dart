import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';
import '../models/song_model.dart';
import 'queue_provider.dart';

final playerProvider = Provider<Player>((ref) {
  final player = Player(
    configuration: PlayerConfiguration(
      bufferSize: 64 * 1024 * 1024, // 64MB
    ),
  );

  if (player.platform is NativePlayer) {
    final native = player.platform as NativePlayer;
    // Cache agressivo para evitar travamentos
    native.setProperty('cache', 'yes');
    native.setProperty('cache-secs', '60');
    native.setProperty('demuxer-max-bytes', '64MiB');
    native.setProperty('demuxer-readahead-secs', '30');
    native.setProperty('demuxer-max-back-bytes', '32MiB');
    // Prioridade de rede
    native.setProperty('stream-lavf-o', 'reconnect=1,reconnect_streamed=1');
  }

  ref.onDispose(() => player.dispose());
  return player;
});

final playerIndexProvider = StreamProvider<int>((ref) {
  final player = ref.watch(playerProvider);
  return player.stream.playlist.map((p) => p.index);
});

final playerPlayingProvider = StreamProvider<bool>((ref) async* {
  final player = ref.watch(playerProvider);
  ref.watch(currentSongProvider);
  yield player.state.playing;
  yield* player.stream.playing;
});

final positionProvider = StreamProvider<Duration>((ref) async* {
  final player = ref.watch(playerProvider);
  ref.watch(currentSongProvider);
  yield player.state.position;
  yield* player.stream.position;
});

final durationProvider = StreamProvider<Duration>((ref) async* {
  final player = ref.watch(playerProvider);
  ref.watch(currentSongProvider);
  yield player.state.duration;
  yield* player.stream.duration;
});

final bufferingProvider = StreamProvider<bool>((ref) async* {
  final player = ref.watch(playerProvider);
  ref.watch(currentSongProvider);
  yield player.state.buffering;
  yield* player.stream.buffering;
});

final currentSongProvider = Provider<SongModel?>((ref) {
  final queue = ref.watch(queueProvider);
  final indexAsync = ref.watch(playerIndexProvider);

  return indexAsync.maybeWhen(
    data: (index) {
      if (queue.isEmpty || index < 0 || index >= queue.length) return null;
      return queue[index];
    },
    orElse: () {
      final player = ref.read(playerProvider);
      final index = player.state.playlist.index;
      if (queue.isNotEmpty && index >= 0 && index < queue.length) {
        return queue[index];
      }
      return null;
    },
  );
});