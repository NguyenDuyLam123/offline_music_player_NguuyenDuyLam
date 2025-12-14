import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../models/song_model.dart';
import '../models/playback_state_model.dart';
import '../services/audio_player_service.dart';
import '../services/storage_service.dart';

class AudioProvider extends ChangeNotifier {
  final AudioPlayerService _audioService;
  final StorageService _storageService;

  List<SongModel> _songs = [];
  int _currentIndex = 0;

  bool _shuffleEnabled = false;
  LoopMode _loopMode = LoopMode.off;

  bool _isPlaying = false;
  bool get isPlaying => _isPlaying;

  SongModel? get currentSong => _songs.isEmpty ? null : _songs[_currentIndex];

  bool get shuffleEnabled => _shuffleEnabled;
  LoopMode get loopMode => _loopMode;

  Stream<PlaybackStateModel> get playbackStream =>
      _audioService.playbackStateStream;

  Future<void> _init() async {
    _shuffleEnabled = await _storageService.getShuffle();
    _loopMode = LoopMode.values[await _storageService.getRepeatMode()];
    await _audioService.setLoopMode(_loopMode);

    final volume = await _storageService.getVolume();
    await _audioService.setVolume(volume);

    notifyListeners();
  }

  Future<void> setPlaylist(List<SongModel> songs, int index) async {
    _songs = songs;
    _currentIndex = index;
    await _playCurrent();
  }

  Future<void> _playCurrent() async {
    final song = currentSong;
    if (song == null) return;

    await _audioService.load(song.filePath);
    await _audioService.play();
    await _storageService.saveLastSong(song.id);

    notifyListeners();
  }

  Future<void> playPause() async {
    if (_audioService.isPlaying) {
      await _audioService.pause();
    } else {
      await _audioService.play();
    }
  }

  Future<void> next() async {
    if (_songs.isEmpty) return;

    _currentIndex = (_currentIndex + 1) % _songs.length;
    await _playCurrent();
  }

  Future<void> previous() async {
    if (_audioService.position.inSeconds > 3) {
      await _audioService.seek(Duration.zero);
    } else {
      _currentIndex = (_currentIndex - 1 + _songs.length) % _songs.length;
      await _playCurrent();
    }
  }

  Future<void> seek(Duration position) async {
    await _audioService.seek(position);
  }

  Future<void> toggleShuffle() async {
    _shuffleEnabled = !_shuffleEnabled;

    await _audioService.setShuffle(_shuffleEnabled);

    if (_shuffleEnabled) {
      await _audioService.shufflePlaylist();
    }

    await _storageService.saveShuffle(_shuffleEnabled);
    notifyListeners();
  }

  Future<void> toggleRepeat() async {
    switch (_loopMode) {
      case LoopMode.off:
        _loopMode = LoopMode.all;
        break;
      case LoopMode.all:
        _loopMode = LoopMode.one;
        break;
      case LoopMode.one:
        _loopMode = LoopMode.off;
        break;
    }
    await _audioService.setLoopMode(_loopMode);
    await _storageService.saveRepeatMode(_loopMode.index);
    notifyListeners();
  }

  Future<void> _handleSongCompleted() async {
    if (_songs.isEmpty) return;

    if (_loopMode == LoopMode.one) {
      // 🔁 Lặp 1 bài
      await _audioService.seek(Duration.zero);
      await _audioService.play();
      return;
    }

    // ▶️ Sang bài tiếp
    _currentIndex = (_currentIndex + 1) % _songs.length;

    // Nếu repeat OFF và đã hết danh sách → dừng
    if (_loopMode == LoopMode.off && _currentIndex == 0) {
      await _audioService.stop();
      return;
    }

    await _playCurrent();
  }

  AudioProvider(this._audioService, this._storageService) {
    _init();

    // 🔄 Play / Pause state
    _audioService.playbackStateStream.listen((state) {
      _isPlaying = state.isPlaying;
      notifyListeners();
    });

    // 🔥 TỰ ĐỘNG SANG BÀI KHI HẾT
    _audioService.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        _handleSongCompleted();
      }
    });

    @override
    void dispose() {
      _audioService.dispose();
      super.dispose();
    }
  }
}
