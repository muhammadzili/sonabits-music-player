import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/song_provider.dart';
import 'cover_image.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final songProvider = context.watch<SongProvider>();
    final song = songProvider.currentSong;
    final theme = Theme.of(context);

    if (song == null) return const SizedBox.shrink();

    final total = songProvider.totalDuration.inSeconds;
    final progress = (total > 0)
        ? (songProvider.currentPosition.inSeconds / total).clamp(0.0, 1.0)
        : 0.0;

    return GestureDetector(
      onTap: songProvider.maximizePlayer,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.28),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Hero(
                  tag: 'coverArt_${song.id}',
                  child: CoverImage(
                    url: song.coverArtUrl,
                    localPath: song.localCoverPath,
                    width: 48,
                    height: 48,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        song.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        song.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  iconSize: 24,
                  tooltip: 'Tutup pemutar',
                  onPressed: songProvider.stopSong,
                ),
                IconButton(
                  icon: Icon(songProvider.isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded),
                  iconSize: 32,
                  onPressed: songProvider.togglePlayPause,
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next_rounded),
                  iconSize: 32,
                  onPressed: songProvider.playNext,
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              color: theme.colorScheme.primary,
              minHeight: 2,
            ),
          ],
        ),
      ),
    );
  }
}
