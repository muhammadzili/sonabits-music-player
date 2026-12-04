import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/playlist.dart';
import '../providers/playlist_provider.dart';
import '../widgets/cover_image.dart';
import 'playlist_detail_screen.dart';

class PublicPlaylistsScreen extends StatefulWidget {
  const PublicPlaylistsScreen({super.key});

  @override
  State<PublicPlaylistsScreen> createState() => _PublicPlaylistsScreenState();
}

class _PublicPlaylistsScreenState extends State<PublicPlaylistsScreen> {
  final _searchController = TextEditingController();
  Future<List<Playlist>>? _searchFuture;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    setState(() {
      _searchFuture =
          context.read<PlaylistProvider>().searchPublicPlaylists(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cari Playlist Publik')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Masukkan nama playlist...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
              ),
              onSubmitted: (_) => _search(),
            ),
          ),
          Expanded(
            child: _searchFuture == null
                ? const Center(child: Text('Mulai cari playlist publik.'))
                : FutureBuilder<List<Playlist>>(
                    future: _searchFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(
                            child: Text('Gagal mencari playlist.'));
                      }
                      final playlists = snapshot.data ?? const [];
                      if (playlists.isEmpty) {
                        return const Center(
                            child: Text('Playlist tidak ditemukan.'));
                      }
                      return ListView.builder(
                        itemCount: playlists.length,
                        itemBuilder: (context, index) =>
                            _PlaylistCard(playlist: playlists[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _PlaylistCard extends StatelessWidget {
  final Playlist playlist;
  const _PlaylistCard({required this.playlist});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CoverImage(
          url: playlist.coverUrl ?? '',
          width: 56,
          height: 56,
          borderRadius: BorderRadius.circular(8),
          iconSize: 24,
        ),
        title: Text(
          playlist.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Playlist oleh ${playlist.ownerUsername}\n${playlist.songCount} lagu',
        ),
        isThreeLine: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlaylistDetailScreen(playlist: playlist),
          ),
        ),
      ),
    );
  }
}
