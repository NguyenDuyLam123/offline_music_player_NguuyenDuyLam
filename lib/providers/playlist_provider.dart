import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../models/playlist_model.dart';

class PlaylistProvider extends ChangeNotifier {
  // Danh sách playlist
  final List<PlaylistModel> _playlists = [];
  List<PlaylistModel> get playlists => List.unmodifiable(_playlists);

  // Danh sách tất cả bài hát
  List<SongModel> _allSongs = [];
  List<SongModel> get allSongs => List.unmodifiable(_allSongs);

  /// Set danh sách tất cả bài hát
  void setAllSongs(List<SongModel> songs) {
    _allSongs = songs;
    notifyListeners();
  }

  /// Lấy danh sách bài hát của một playlist
  List<SongModel> getSongsOfPlaylist(PlaylistModel playlist) {
    return _allSongs
        .where((song) => playlist.songIds.contains(song.id))
        .toList();
  }

  /// Thêm playlist mới
  void addPlaylist(String name) {
    final playlist = PlaylistModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      songIds: [],
      createdAt: DateTime.now(),
    );
    _playlists.add(playlist);
    notifyListeners();
  }

  /// Xóa playlist theo id
  void removePlaylist(String id) {
    _playlists.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  /// Đổi tên playlist
  void renamePlaylist(String playlistId, String newName) {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;

    final playlist = _playlists[index];
    _playlists[index] = playlist.copyWith(name: newName);
    notifyListeners();
  }

  /// Thêm bài hát vào playlist (không trùng lặp)
  void addSongToPlaylist(String playlistId, String songId) {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;

    final playlist = _playlists[index];
    if (!playlist.songIds.contains(songId)) {
      _playlists[index] = playlist.copyWith(
        songIds: [...playlist.songIds, songId],
      );
      notifyListeners();
    }
  }

  /// Xóa bài hát khỏi playlist
  void removeSongFromPlaylist(String playlistId, String songId) {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;

    final playlist = _playlists[index];
    _playlists[index] = playlist.copyWith(
      songIds: playlist.songIds.where((id) => id != songId).toList(),
    );
    notifyListeners();
  }
}
