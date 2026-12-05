import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/song.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';

/// Daftar lagu generik (dipakai tombol "Lihat semua" di beranda).
class SongListScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Song> songs;

  const SongListScreen({
    super.key,
    required this.title,
    required this.songs,
    this.subtitle = '',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentId =
        context.select<SongProvider, String?>((p) => p.currentSong?.id);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 4, bottom: 120),
        itemCount: songs.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      subtitle.isEmpty ? '${songs.length} lagu' : subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: songs.isEmpty
                        ? null
                        : () => context
                            .read<SongProvider>()
                            .playSong(songs, 0),
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: const Text('Putar'),
                  ),
                ],
              ),
            );
          }
          final song = songs[index - 1];
          final isCurrent = song.id == currentId;
          return InkWell(
            onTap: () => context
                .read<SongProvider>()
                .playSong(songs, index - 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
              child: Row(
                children: [
                  CoverImage(
                    url: song.coverArtUrl,
                    localPath: song.localCoverPath,
                    width: 50,
                    height: 50,
                    borderRadius: BorderRadius.circular(12),
                    iconSize: 20,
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
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isCurrent ? theme.colorScheme.primary : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          song.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isCurrent)
                    Icon(Icons.graphic_eq_rounded,
                        size: 18, color: theme.colorScheme.primary),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
