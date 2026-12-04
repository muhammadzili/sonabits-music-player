import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/catalog_service.dart';
import '../models/song.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: FutureBuilder<List<Song>>(
        future: _artistSongsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Scaffold(
              appBar: AppBar(title: Text(widget.artistName)),
              body: const Center(child: Text('Gagal memuat artis.')),
            );
          }
          final songs = snapshot.data ?? const [];
          if (songs.isEmpty) {
            return Scaffold(
              appBar: AppBar(title: Text(widget.artistName)),
              body: const Center(child: Text('Tidak ada lagu dari artis ini.')),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 240,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.artistName,
                    style: const TextStyle(
                      shadows: [Shadow(blurRadius: 8, color: Colors.black54)],
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      CoverImage(
                        url: songs.first.coverArtUrl,
                        borderRadius: BorderRadius.zero,
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black87],
                            stops: [0.45, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton.icon(
                    onPressed: () =>
                        context.read<SongProvider>().playSong(songs, 0),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Putar Semua'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final song = songs[index];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 6),
                      leading: SizedBox(
                        width: 40,
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        song.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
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
