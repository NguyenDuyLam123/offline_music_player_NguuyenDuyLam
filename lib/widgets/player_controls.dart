import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/audio_provider.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    final audio = context.watch<AudioProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 🔀 SHUFFLE
        IconButton(
          icon: Icon(
            Icons.shuffle,
            color: audio.shuffleEnabled ? Colors.blue : Colors.grey,
          ),
          onPressed: audio.toggleShuffle,
        ),

        IconButton(
          icon: const Icon(Icons.skip_previous, size: 36),
          onPressed: audio.previous,
        ),

        IconButton(
          icon: Icon(
            audio.isPlaying ? Icons.pause : Icons.play_arrow,
            size: 48,
          ),
          onPressed: audio.playPause,
        ),

        IconButton(
          icon: const Icon(Icons.skip_next, size: 36),
          onPressed: audio.next,
        ),
      ],
    );
  }
}
