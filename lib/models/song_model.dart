class SongModel {
  final String id;
  final String title;
  final String artist;
  final String? album;
  final String filePath;
  final Duration duration;
  final String? albumArt;
  final String? composer;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    this.album,
    this.composer,
    required this.filePath,
    required this.duration,
    this.albumArt,
  });

  factory SongModel.fromAudioQuery(dynamic audio) {
    return SongModel(
      id: audio.id.toString(),
      title: audio.title,
      artist: audio.artist ?? 'Unknown Artist',
      album: audio.album,
      composer: audio.composer,
      filePath: audio.data,
      duration: Duration(milliseconds: audio.duration ?? 0),
      albumArt: null,
    );
  }
}
