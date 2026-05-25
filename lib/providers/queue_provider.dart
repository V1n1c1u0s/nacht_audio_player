import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/song_model.dart';

class QueueNotifier extends Notifier<List<SongModel>> {
  @override
  List<SongModel> build() => [];

  void setQueue(List<SongModel> songs) => state = songs;
}

final queueProvider =
NotifierProvider<QueueNotifier, List<SongModel>>(QueueNotifier.new);