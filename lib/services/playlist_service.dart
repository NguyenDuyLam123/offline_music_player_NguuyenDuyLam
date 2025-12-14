import 'package:on_audio_query/on_audio_query.dart' as audio_query;
import '../models/song_model.dart';
import '../services/permission_service.dart';

class PlaylistService {
  final audio_query.OnAudioQuery _audioQuery = audio_query.OnAudioQuery();
  final PermissionService _permissionService = PermissionService();

  Future<List<SongModel>> getAllSongs() async {
    final hasPermission = await _permissionService.hasPermission();

    if (!hasPermission) {
      final granted = await _permissionService.requestPermissions();
      if (!granted) {
        return [];
      }
    }

    final songs = await _audioQuery.querySongs(
      sortType: audio_query.SongSortType.TITLE,
      orderType: audio_query.OrderType.ASC_OR_SMALLER,
      uriType: audio_query.UriType.EXTERNAL,
      ignoreCase: true,
    );

    return songs.map((song) => SongModel.fromAudioQuery(song)).toList();
  }
}
