import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';
import '../models/song_model.dart';
import '../providers/player_provider.dart';
import '../providers/queue_provider.dart';
import '../providers/songs_provider.dart';
import '../widgets/song_cover.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final songsAsync = ref.watch(localSongsProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          backgroundColor: const Color(0xFF121212),
          centerTitle: false,
          title: const Text(
            'Nacht',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'folder') {
                  ref.read(localSongsProvider.notifier).pickFolder();
                } else {
                  ref.read(localSongsProvider.notifier).pickFiles();
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'files',
                  child: Row(children: [
                    Icon(Icons.audiotrack, size: 20),
                    SizedBox(width: 8),
                    Text('Select Files'),
                  ]),
                ),
                PopupMenuItem(
                  value: 'folder',
                  child: Row(children: [
                    Icon(Icons.folder, size: 20),
                    SizedBox(width: 8),
                    Text('Select Folder'),
                  ]),
                ),
              ],
              icon: const Icon(Icons.add_circle_outline, size: 28),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                _FilterChip('Playlists'),
                const SizedBox(width: 8),
                _FilterChip('Artists'),
                const SizedBox(width: 8),
                _FilterChip('Albums'),
                const SizedBox(width: 8),
                _FilterChip('Podcasts'),
                const SizedBox(width: 8),
                _FilterChip('Downloaded'),
              ],
            ),
          ),
        ),
        songsAsync.when(
          loading: () => const SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(color: Colors.green),
            ),
          ),
          error: (e, _) => SliverFillRemaining(
            child: Center(
              child: Text('Erro ao carregar biblioteca: $e',
                  style: const TextStyle(color: Colors.grey)),
            ),
          ),
          data: (localSongs) {
            if (localSongs.isEmpty) {
              return const SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.library_music, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('Your library is empty',
                          style: TextStyle(color: Colors.grey)),
                      Text('Tap the folder icon to add music',
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              );
            }

            return SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final song = localSongs[index];
                  return ListTile(
                    leading: SongCover(song: song, size: 56),
                    title: Text(song.title,
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text(
                      song.artist.isNotEmpty ? song.artist : 'Unknown Artist',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline,
                          color: Colors.grey, size: 20),
                      onPressed: () => _confirmDelete(context, ref, song),
                    ),
                    onTap: () => _playSong(ref, localSongs, index),
                  );
                },
                childCount: localSongs.length,
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _playSong(
      WidgetRef ref, List<SongModel> songs, int index) async {
    final player = ref.read(playerProvider);
    ref.read(queueProvider.notifier).setQueue(songs);
    await player.stop();
    await player.open(
      Playlist(songs.map((s) => Media(s.url)).toList(), index: index),
      play: true,
    );
  }

  void _confirmDelete(
      BuildContext context, WidgetRef ref, SongModel song) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Remove from Library?'),
        content: Text(
            'Do you want to remove "${song.title}" from your collection?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              ref.read(localSongsProvider.notifier).removeSong(song);
              Navigator.pop(context);
            },
            child: const Text('Remove',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF282828),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(label,
          style:
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
    );
  }
}