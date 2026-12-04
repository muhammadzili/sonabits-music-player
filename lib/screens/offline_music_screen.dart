import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/song.dart';
import '../providers/download_provider.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';

class OfflineMusicScreen extends StatelessWidget {
  const OfflineMusicScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    DownloadProvider provider,
    Song song,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Lagu'),
        content: Text('Hapus "${song.title}" dari musik offline?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && context.mounted) {
      await provider.deleteSong(song.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('"${song.title}" dihapus')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Musik Offline')),
      body: Consumer<DownloadProvider>(
        builder: (context, provider, child) {
          final songs = provider.downloadedSongs;
          if (songs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.music_off_rounded, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Belum ada lagu yang diunduh.'),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: songs.length,
            itemBuilder: (context, index) {
              final song = songs[index];
              return ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
                leading: CoverImage(
                  url: song.coverArtUrl,
                  localPath: song.localCoverPath,
                  width: 56,
                  height: 56,
                ),
                title: Text(
                  song.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(song.artist),
                trailing: IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => _confirmDelete(context, provider, song),
                ),
                onTap: () =>
                    context.read<SongProvider>().playSong(songs, index),
              );
            },
          );
        },
      ),
    );
  }
}
