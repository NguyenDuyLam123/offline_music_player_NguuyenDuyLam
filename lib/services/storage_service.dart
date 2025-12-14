import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _shuffleKey = 'shuffle_enabled';
  static const String _repeatModeKey = 'repeat_mode';
  static const String _volumeKey = 'volume';
  static const String _lastSongKey = 'last_song_id';

  Future<void> saveShuffle(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_shuffleKey, value);
  }

  Future<bool> getShuffle() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_shuffleKey) ?? false;
  }

  Future<void> saveRepeatMode(int mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_repeatModeKey, mode);
  }

  Future<int> getRepeatMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_repeatModeKey) ?? 0;
  }

  Future<void> saveVolume(double volume) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_volumeKey, volume);
  }

  Future<double> getVolume() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_volumeKey) ?? 1.0;
  }

  Future<void> saveLastSong(String songId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastSongKey, songId);
  }

  Future<String?> getLastSong() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastSongKey);
  }
}
