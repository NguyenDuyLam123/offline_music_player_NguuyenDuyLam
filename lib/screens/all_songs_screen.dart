import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/song_model.dart';
import '../providers/audio_provider.dart';
import '../services/playlist_service.dart';
import '../services/permission_service.dart';
import '../widgets/song_tile.dart';
import '../providers/playlist_provider.dart';

class AllSongsScreen extends StatefulWidget {
  const AllSongsScreen({super.key});

  @override
  State<AllSongsScreen> createState() => _AllSongsScreenState();
}

class _AllSongsScreenState extends State<AllSongsScreen> {
  final PlaylistService _playlistService = PlaylistService();
  final PermissionService _permissionService = PermissionService();

  List<SongModel> _filteredSongs = [];
  final TextEditingController _searchController = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }

  /// Load tất cả bài hát và cập nhật provider
  Future<void> _loadSongs() async {
    await _permissionService.requestPermissions();

    final List<SongModel> songs = await _playlistService.getAllSongs();

    // Cập nhật provider trước để dữ liệu chính xác
    context.read<PlaylistProvider>().setAllSongs(songs);

    setState(() {
      _filteredSongs = songs;
      _loading = false;
    });
  }

  /// Tìm kiếm bài hát theo keyword
  void _searchSong(String keyword) {
    final allSongs = context.read<PlaylistProvider>().allSongs;

    if (keyword.isEmpty) {
      _filteredSongs = allSongs;
    } else {
      _filteredSongs = allSongs.where((song) {
        return song.title.toLowerCase().contains(keyword.toLowerCase()) ||
            (song.artist ?? "").toLowerCase().contains(keyword.toLowerCase());
      }).toList();
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final audio = context.read<AudioProvider>();

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            controller: _searchController,
            onChanged: _searchSong,
            decoration: InputDecoration(
              hintText: 'Tìm bài hát...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        Expanded(
          child: Consumer<PlaylistProvider>(
            builder: (context, playlistProvider, _) {
              // Nếu có tìm kiếm, dùng _filteredSongs, nếu rỗng dùng danh sách đầy đủ
              final songs = _filteredSongs.isNotEmpty
                  ? _filteredSongs
                  : playlistProvider.allSongs;

              if (songs.isEmpty) {
                return const Center(
                  child: Text("Không có bài hát nào"),
                );
              }

              return ListView.builder(
                itemCount: songs.length,
                itemBuilder: (_, index) {
                  return SongTile(
                    song: songs[index],
                    onTap: () {
                      audio.setPlaylist(songs, index);
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
