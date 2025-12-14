import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/audio_provider.dart';
import '../utils/duration_formatter.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    final audio = context.read<AudioProvider>();

    return StreamBuilder(
      stream: audio.playbackStream,
      builder: (context, snapshot) {
        final state = snapshot.data;
        if (state == null) return const SizedBox.shrink();

        return Column(
          children: [
            Slider(
              min: 0,
              max: state.duration.inMilliseconds.toDouble(),
              value: state.position.inMilliseconds
                  .clamp(0, state.duration.inMilliseconds)
                  .toDouble(),
              onChanged: (value) {
                audio.seek(Duration(milliseconds: value.toInt()));
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(DurationFormatter.format(state.position)),
                Text(DurationFormatter.format(state.duration)),
              ],
            ),
          ],
        );
      },
    );
  }
}
