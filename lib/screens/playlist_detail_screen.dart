import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/playlist_model.dart';
import '../providers/audio_provider.dart';
import '../providers/playlist_provider.dart';
import '../widgets/song_tile.dart';
import '../screens/all_songs_screen.dart';
import '../models/song_model.dart';

class PlaylistDetailScreen extends StatelessWidget {
  final PlaylistModel playlist;

  const PlaylistDetailScreen({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
    final playlistProvider = context.watch<PlaylistProvider>();
    final audio = context.read<AudioProvider>();

    final List<SongModel> songs = playlistProvider.getSongsOfPlaylist(playlist);

    return Scaffold(
      appBar: AppBar(
        title: Text('${playlist.name} (${songs.length})'),
      ),
      body: songs.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Playlist is empty'),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      // Push trực tiếp AllSongsScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AllSongsScreen(),
                        ),
                      );
                    },
                    child: const Text('Thêm bài hát'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: songs.length,
              itemBuilder: (_, index) {
                return SongTile(
                  song: songs[index],
                  onTap: () {
                    audio.setPlaylist(songs, index);
                  },
                  trailingWidget: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      playlistProvider.removeSongFromPlaylist(
                          playlist.id, songs[index].id);
                    },
                  ),
                );
              },
            ),
    );
  }
}
