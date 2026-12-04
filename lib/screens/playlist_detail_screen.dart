import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/auth_service.dart';
import '../core/catalog_service.dart';
import '../models/playlist.dart';
import '../models/song.dart';
import '../providers/playlist_provider.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final Playlist playlist;
  const PlaylistDetailScreen({super.key, required this.playlist});

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  late Future<List<Song>> _songsInPlaylistFuture;

  @override
  void initState() {
    super.initState();
    _songsInPlaylistFuture = _fetchSongs();
  }

  Future<List<Song>> _fetchSongs() {
    return CatalogService.songsByIds(widget.playlist.songIds);
  }

  void _reload() {
    setState(() => _songsInPlaylistFuture = _fetchSongs());
  }

  Future<void> _removeSong(Song song) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context
          .read<PlaylistProvider>()
          .removeSongFromPlaylist(song.id, widget.playlist.id);
      _reload();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  void _showOptions() {
    final playlist = widget.playlist;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Wrap(
        children: [
          ListTile(
            leading:
                Icon(playlist.isPublic ? Icons.lock_outline : Icons.public),
            title:
                Text(playlist.isPublic ? 'Jadikan Private' : 'Jadikan Publik'),
            onTap: () async {
              Navigator.pop(ctx);
              final messenger = ScaffoldMessenger.of(context);
              try {
                await context
                    .read<PlaylistProvider>()
                    .setPlaylistVisibility(playlist.id, !playlist.isPublic);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                        'Visibilitas: ${!playlist.isPublic ? "Publik" : "Private"}'),
                  ),
                );
              } on ApiException catch (e) {
                messenger.showSnackBar(SnackBar(content: Text(e.message)));
              }
            },
          ),
          ListTile(
            leading: Icon(Icons.delete_forever,
                color: Theme.of(context).colorScheme.error),
            title: Text(
              'Hapus Playlist',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            onTap: () {
              Navigator.pop(ctx);
              _confirmDelete();
            },
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Playlist?'),
        content: const Text('Tindakan ini tidak bisa diurungkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<PlaylistProvider>().deletePlaylist(widget.playlist.id);
      navigator.pop();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOwner =
        context.watch<AuthService>().userId == widget.playlist.ownerId;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.playlist.name),
        actions: [
          if (isOwner)
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: _showOptions,
            ),
        ],
      ),
      body: FutureBuilder<List<Song>>(
        future: _songsInPlaylistFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat playlist.'));
          }
          final songs = snapshot.data ?? const [];

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _PlaylistHeader(
                  playlist: widget.playlist,
                  firstSong: songs.isNotEmpty ? songs.first : null,
                ),
              ),
              if (songs.isEmpty)
                const SliverFillRemaining(
                  child: Center(child: Text('Playlist ini kosong.')),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final song = songs[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 6),
                        leading: CoverImage(
                          url: song.coverArtUrl,
                          width: 52,
                          height: 52,
                        ),
                        title: Text(
                          song.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(song.artist),
                        trailing: isOwner
                            ? IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () => _removeSong(song),
                              )
                            : null,
                        onTap: () =>
                            context.read<SongProvider>().playSong(songs, index),
                      );
                    },
                    childCount: songs.length,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _PlaylistHeader extends StatelessWidget {
  final Playlist playlist;
  final Song? firstSong;

  const _PlaylistHeader({required this.playlist, this.firstSong});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: CoverImage(
              url: firstSong?.coverArtUrl ?? playlist.coverUrl ?? '',
              borderRadius: BorderRadius.circular(12),
              iconSize: 64,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            playlist.name,
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Playlist oleh ${playlist.ownerUsername} · ${playlist.songCount} lagu',
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
