import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../utils/duration_formatter.dart';

class SongTile extends StatelessWidget {
  final SongModel song;
  final VoidCallback onTap;
  final Widget? trailingWidget; // <-- thêm parameter tùy chỉnh

  const SongTile({
    super.key,
    required this.song,
    required this.onTap,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.music_note),
      title: Text(song.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(song.artist ?? ''),
      onTap: onTap,
      // Nếu có trailingWidget thì hiển thị nó, nếu không hiển thị duration
      trailing: trailingWidget ??
          Text(
            DurationFormatter.format(song.duration),
            style: const TextStyle(fontSize: 12),
          ),
    );
  }
}
