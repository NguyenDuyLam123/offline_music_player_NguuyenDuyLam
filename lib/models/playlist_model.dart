class PlaylistModel {
  final String id;
  final String name;
  final List<String> songIds;
  final DateTime createdAt;

  PlaylistModel({
    required this.id,
    required this.name,
    required this.songIds,
    required this.createdAt,
  });

  PlaylistModel copyWith({String? name, List<String>? songIds}) {
    return PlaylistModel(
      id: id,
      name: name ?? this.name,
      songIds: songIds ?? this.songIds,
      createdAt: createdAt,
    );
  }
}
