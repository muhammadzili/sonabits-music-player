import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/catalog_service.dart';
import '../models/song.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';
import '../widgets/fade_slide_in.dart';

class ArtistScreen extends StatefulWidget {
  final String artistName;
  const ArtistScreen({super.key, required this.artistName});

  @override
  State<ArtistScreen> createState() => _ArtistScreenState();
}

class _ArtistScreenState extends State<ArtistScreen> {
  late Future<List<Song>> _artistSongsFuture;

  @override
  void initState() {
    super.initState();
    _artistSongsFuture = CatalogService.artistSongs(widget.artistName);
  }

  void _play(List<Song> songs, {bool shuffle = false}) {
    if (songs.isEmpty) return;
    final provider = context.read<SongProvider>();
    if (shuffle) {
      provider.playSong(List<Song>.from(songs)..shuffle(), 0);
    } else {
      provider.playSong(songs, 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FutureBuilder<List<Song>>(
      future: _artistSongsFuture,
      builder: (context, snapshot) {
        final songs = snapshot.data ?? const <Song>[];
        final isLoading = snapshot.connectionState == ConnectionState.waiting;
        final error = snapshot.hasError;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 180,
                title: Text(
                  widget.artistName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (songs.isNotEmpty)
                        CoverImage(
                          url: songs.first.coverArtUrl,
                          localPath: songs.first.localCoverPath,
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.zero,
                        )
                      else
                        ColoredBox(color: theme.colorScheme.surfaceContainer),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.55),
                              theme.scaffoldBackgroundColor
                                  .withValues(alpha: 0.85),
                              theme.scaffoldBackgroundColor,
                            ],
                            stops: const [0.0, 0.75, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: FadeSlideIn(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 34,
                          backgroundColor:
                              theme.colorScheme.surfaceContainerHighest,
                          backgroundImage: songs.isNotEmpty
                              ? NetworkImage(songs.first.coverArtUrl)
                              : null,
                          child: songs.isEmpty
                              ? const Icon(Icons.person_rounded, size: 30)
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Artis',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.artistName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isLoading
                                    ? 'Memuat lagu…'
                                    : '${songs.length} lagu di Sonabits',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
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
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed:
                                songs.isEmpty ? null : () => _play(songs),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: const Text('Putar semua'),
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
              if (isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (error)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('Gagal memuat artis.')),
                )
              else if (songs.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('Tidak ada lagu dari artis ini.')),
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
                                  width: 22,
                                  child: Text(
                                    '${index + 1}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color:
                                          theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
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
                                        song.album ?? song.artist,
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
          ),
        );
      },
    );
  }
}
