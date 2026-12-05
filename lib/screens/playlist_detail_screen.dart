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
import '../widgets/fade_slide_in.dart';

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
      messenger.showSnackBar(
        SnackBar(content: Text('"${song.title}" dihapus dari playlist.')),
      );
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  void _showOptions() {
    final theme = Theme.of(context);
    final playlist = widget.playlist;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading:
                  Icon(playlist.isPublic ? Icons.lock_outline : Icons.public),
              title: Text(
                  playlist.isPublic ? 'Jadikan private' : 'Jadikan publik'),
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
                        'Visibilitas: ${!playlist.isPublic ? 'Publik' : 'Private'}',
                      ),
                    ),
                  );
                } on ApiException catch (e) {
                  messenger.showSnackBar(SnackBar(content: Text(e.message)));
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.delete_outline_rounded,
                  color: theme.colorScheme.error),
              title: Text(
                'Hapus playlist',
                style: TextStyle(color: theme.colorScheme.error),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _confirmDelete();
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus playlist?'),
        content: const Text('Tindakan ini tidak bisa diurungkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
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

  void _play(List<Song> songs, {bool shuffle = false}) {
    if (songs.isEmpty) return;
    final provider = context.read<SongProvider>();
    if (shuffle) {
      final shuffled = List<Song>.from(songs)..shuffle();
      provider.playSong(shuffled, 0);
    } else {
      provider.playSong(songs, 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOwner =
        context.watch<AuthService>().userId == widget.playlist.ownerId;

    return Scaffold(
      body: FutureBuilder<List<Song>>(
        future: _songsInPlaylistFuture,
        builder: (context, snapshot) {
          final songs = snapshot.data ?? const <Song>[];
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 96,
                title: Text(
                  widget.playlist.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                actions: [
                  if (isOwner)
                    IconButton(
                      icon: const Icon(Icons.more_vert_rounded),
                      onPressed: _showOptions,
                    ),
                ],
              ),
              SliverToBoxAdapter(
                child: FadeSlideIn(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Hero(
                          tag: 'playlist_${widget.playlist.id}',
                          child: CoverImage(
                            url: songs.isNotEmpty
                                ? songs.first.coverArtUrl
                                : (widget.playlist.coverUrl ?? ''),
                            localPath: songs.isNotEmpty
                                ? songs.first.localCoverPath
                                : null,
                            width: 96,
                            height: 96,
                            borderRadius: BorderRadius.circular(18),
                            iconSize: 34,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.playlist.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'oleh ${widget.playlist.ownerUsername}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${songs.length} lagu',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    widget.playlist.isPublic
                                        ? Icons.public_rounded
                                        : Icons.lock_outline_rounded,
                                    size: 13,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.playlist.isPublic
                                        ? 'Publik'
                                        : 'Private',
                                    style:
                                        theme.textTheme.bodySmall?.copyWith(
                                      color:
                                          theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: FadeSlideIn(
                  index: 1,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed:
                                songs.isEmpty ? null : () => _play(songs),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: const Text('Putar'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.tonalIcon(
                            onPressed: songs.isEmpty
                                ? null
                                : () => _play(songs, shuffle: true),
                            icon: const Icon(Icons.shuffle_rounded),
                            label: const Text('Acak'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (snapshot.connectionState == ConnectionState.waiting)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (snapshot.hasError)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('Gagal memuat playlist.')),
                )
              else if (songs.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.music_off_rounded,
                            size: 40,
                            color: theme.colorScheme.onSurfaceVariant
                                .withValues(alpha: 0.6)),
                        const SizedBox(height: 10),
                        Text(
                          'Playlist ini masih kosong.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final song = songs[index];
                      final d = Duration(seconds: song.durationSec);
                      final duration =
                          '${d.inMinutes}:${d.inSeconds.remainder(60).toString().padLeft(2, '0')}';
                      return FadeSlideIn(
                        index: index + 2,
                        child: InkWell(
                          onTap: () => context
                              .read<SongProvider>()
                              .playSong(songs, index),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 6),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  child: Text(
                                    '${index + 1}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color:
                                          theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                CoverImage(
                                  url: song.coverArtUrl,
                                  localPath: song.localCoverPath,
                                  width: 48,
                                  height: 48,
                                  borderRadius: BorderRadius.circular(12),
                                  iconSize: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        song.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        song.artist,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: theme
                                              .colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  duration,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                if (isOwner)
                                  IconButton(
                                    tooltip: 'Hapus dari playlist',
                                    icon: const Icon(
                                        Icons.remove_circle_outline_rounded,
                                        size: 20),
                                    onPressed: () => _removeSong(song),
                                  )
                                else
                                  const SizedBox(width: 8),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: songs.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          );
        },
      ),
    );
  }
}
