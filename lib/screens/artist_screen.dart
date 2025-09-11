// lib/screens/artist_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/song.dart';
import '../providers/song_provider.dart';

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
    _artistSongsFuture = _fetchArtistSongs();
  }

  Future<List<Song>> _fetchArtistSongs() async {
    final data = await Supabase.instance.client
        .from('songs')
        .select()
        .eq('artist', widget.artistName);
    final songs = data.map((map) => Song.fromMap(map)).toList();
    // Mengurutkan lagu berdasarkan abjad judul
    songs.sort((a, b) => a.title.compareTo(b.title));
    return songs;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Song>>(
        future: _artistSongsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Scaffold(
                appBar: AppBar(title: Text(widget.artistName)),
                body:
                    const Center(child: Text('Tidak ada lagu dari artis ini.')));
          }

          final songs = snapshot.data!;
          final theme = Theme.of(context);
          // Menggunakan gambar sampul lagu pertama sebagai banner
          final bannerImageUrl = songs.first.coverArtUrl;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 250.0,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.artistName,
                    style: const TextStyle(shadows: [
                      Shadow(blurRadius: 8, color: Colors.black54)
                    ]),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        bannerImageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: Colors.grey),
                      ),
                      // Gradient agar teks lebih mudah dibaca
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black87,
                            ],
                            stops: [0.5, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Tombol Putar Semua
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: FilledButton.icon(
                    onPressed: () {
                      Provider.of<SongProvider>(context, listen: false)
                          .playSong(songs, 0);
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Putar Semua'),
                    style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle:
                            const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
              // Daftar lagu
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final song = songs[index];
                    return ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      leading: SizedBox(
                        width: 40,
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                                color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ),
                      ),
                      title: Text(song.title,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      onTap: () {
                        Provider.of<SongProvider>(context, listen: false)
                            .playSong(songs, index);
                      },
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
