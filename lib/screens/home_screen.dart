// lib/screens/home_screen.dart
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/playlist.dart';
import '../models/song.dart';
import '../providers/playlist_provider.dart';
import '../providers/song_provider.dart';
import 'offline_music_screen.dart';
import 'playlist_detail_screen.dart';
import 'public_playlists_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;
  Future<List<Song>>? _songSearchFuture;

  int _currentTabIndex = 0;

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Selamat Pagi';
    if (hour < 17) return 'Selamat Siang';
    if (hour < 20) return 'Selamat Sore';
    return 'Selamat Malam';
  }

  void _performSearch(String query) {
    setState(() {
      if (query.isNotEmpty) {
        _songSearchFuture = _fetchSongs(query: query);
      } else {
        _songSearchFuture = null;
      }
    });
  }

  Future<List<Song>> _fetchSongs({String query = ''}) async {
    final client = Supabase.instance.client;
    PostgrestFilterBuilder<List<Map<String, dynamic>>> queryBuilder;
    if (query.isNotEmpty) {
      queryBuilder = client.from('songs').select().ilike('title', '%$query%');
    } else {
      queryBuilder = client.from('songs').select();
    }
    final data = await queryBuilder;
    final songs = data.map((map) => Song.fromMap(map)).toList();
    if (query.isEmpty) songs.shuffle(Random());
    return songs;
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (_isSearching) {
        _searchFocusNode.requestFocus();
      } else {
        _searchFocusNode.unfocus();
        _searchController.clear();
        _songSearchFuture = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // --- BARU: Mengambil data pengguna untuk ditampilkan di AppBar ---
    final user = Supabase.instance.client.auth.currentUser;
    final username = user?.userMetadata?['username'] ?? 'Sobat Sona';
    final initial = username.isNotEmpty ? username[0].toUpperCase() : 'S';

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        // --- PERUBAHAN UTAMA: Mengganti teks sapaan dengan widget profil ---
        title: _isSearching
            ? _buildSearchBar()
            : Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text(
                      initial,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color:
                            Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        getGreeting(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                      Text(
                        username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: _isSearching
          ? _buildSearchResults()
          : Column(
              children: [
                _buildCustomTabSelector(),
                Expanded(
                  child: IndexedStack(
                    index: _currentTabIndex,
                    children: const [
                      _MusicTab(key: PageStorageKey('musicTab')),
                      _PlaylistTab(key: PageStorageKey('playlistTab')),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCustomTabSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          _buildTabChip(label: 'Musik', index: 0),
          const SizedBox(width: 12),
          _buildTabChip(label: 'Playlist', index: 1),
        ],
      ),
    );
  }

  Widget _buildTabChip({required String label, required int index}) {
    final bool isSelected = _currentTabIndex == index;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _currentTabIndex = index;
          });
        }
      },
      selectedColor: Theme.of(context).colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? Theme.of(context).colorScheme.onPrimaryContainer
            : Theme.of(context).colorScheme.onSurface,
      ),
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      focusNode: _searchFocusNode,
      autofocus: true,
      decoration: const InputDecoration(
        hintText: "Cari lagu...",
        border: InputBorder.none,
        hintStyle: TextStyle(fontSize: 24),
      ),
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      onChanged: _performSearch,
    );
  }

  Widget _buildSearchResults() {
    if (_searchController.text.isEmpty) {
      return const Center(child: Text('Mulai ketik untuk mencari lagu.'));
    }
    return FutureBuilder<List<Song>>(
      future: _songSearchFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Terjadi kesalahan.'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Lagu tidak ditemukan.'));
        }
        final songs = snapshot.data!;
        return ListView.builder(
          itemCount: songs.length,
          itemBuilder: (context, index) {
            final song = songs[index];
            return _SongListTile(
              song: song,
              playlist: songs,
              index: index,
            );
          },
        );
      },
    );
  }
}

// --- TAB MUSIK ---
class _MusicTab extends StatefulWidget {
  const _MusicTab({super.key});

  @override
  State<_MusicTab> createState() => _MusicTabState();
}

class _MusicTabState extends State<_MusicTab> {
  late Future<List<Song>> _recommendedSongsFuture;

  @override
  void initState() {
    super.initState();
    _recommendedSongsFuture = _fetchAndShuffleSongs();
  }

  Future<List<Song>> _fetchAndShuffleSongs() async {
    final data = await Supabase.instance.client.from('songs').select();
    final songs = data.map((map) => Song.fromMap(map)).toList();
    songs.shuffle();
    return songs;
  }

  Future<void> _refreshData() {
    setState(() {
      _recommendedSongsFuture = _fetchAndShuffleSongs();
    });
    return _recommendedSongsFuture;
  }

  @override
  Widget build(BuildContext context) {
    final songProvider = Provider.of<SongProvider>(context);
    final recentlyPlayed = songProvider.recentlyPlayed;

    return RefreshIndicator(
      onRefresh: _refreshData,
      child: ListView(
        key: const PageStorageKey('musicListView'),
        children: [
          if (recentlyPlayed.isNotEmpty)
            _buildSectionHeader(context, 'Baru Saja Diputar'),
          if (recentlyPlayed.isNotEmpty)
            _buildRecentlyPlayedList(context, recentlyPlayed),
          _buildSectionHeader(context, 'Rekomendasi Untukmu'),
          _buildRecommendedSongsGrid(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildRecentlyPlayedList(
      BuildContext context, List<Song> recentlyPlayed) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: recentlyPlayed.length,
        itemBuilder: (context, index) {
          final song = recentlyPlayed[index];
          return _RecentlyPlayedCard(
            song: song,
            onTap: () {
              Provider.of<SongProvider>(context, listen: false)
                  .playSong(recentlyPlayed, index);
            },
          );
        },
      ),
    );
  }

  Widget _buildRecommendedSongsGrid() {
    return FutureBuilder<List<Song>>(
      future: _recommendedSongsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Gagal memuat rekomendasi.'));
        }
        final songs = snapshot.data!;
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 24, // Beri jarak lebih antar baris
            childAspectRatio: 1 / 1.3, // Lebih tinggi dari lebar
          ),
          itemCount: songs.length,
          itemBuilder: (context, index) {
            final song = songs[index];
            return _SongGridCard(
              song: song,
              onTap: () {
                Provider.of<SongProvider>(context, listen: false)
                    .playSong(songs, index);
              },
            );
          },
        );
      },
    );
  }
}

// --- TAB PLAYLIST (DIUBAH MENJADI STATEFULWIDGET) ---
class _PlaylistTab extends StatefulWidget {
  const _PlaylistTab({super.key});

  @override
  State<_PlaylistTab> createState() => _PlaylistTabState();
}

class _PlaylistTabState extends State<_PlaylistTab> {
  late Future<List<Playlist>> _publicPlaylistsFuture;

  @override
  void initState() {
    super.initState();
    _publicPlaylistsFuture = _fetchPlaylists();
  }

  Future<List<Playlist>> _fetchPlaylists() {
    return Provider.of<PlaylistProvider>(context, listen: false)
        .fetchPublicPlaylists(limit: 4);
  }

  Future<void> _refreshPlaylists() {
    setState(() {
      _publicPlaylistsFuture = _fetchPlaylists();
    });
    return _publicPlaylistsFuture;
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshPlaylists,
      child: FutureBuilder<List<Playlist>>(
        future: _publicPlaylistsFuture, // Gunakan future dari state
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Gagal memuat playlist publik.'));
          }
          final playlists = snapshot.data!;
          return ListView(
            key: const PageStorageKey('playlistListView'),
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                "Playlist Populer",
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...playlists
                  .map((playlist) => _PlaylistCard(playlist: playlist))
                  .toList(),
              const SizedBox(height: 24),
              Center(
                child: FilledButton.tonal(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const PublicPlaylistsScreen()));
                  },
                  child: const Text('Lihat Semua Playlist Publik'),
                ),
              ),
              const SizedBox(height: 100),
            ],
          );
        },
      ),
    );
  }
}

// --- WIDGET KARTU ---

class _RecentlyPlayedCard extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;
  const _RecentlyPlayedCard({required this.song, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(song.coverArtUrl, fit: BoxFit.cover),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                song.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- WIDGET KARTU BARU UNTUK REKOMENDASI ---
class _SongGridCard extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;
  const _SongGridCard({required this.song, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(song.coverArtUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              song.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Text(
            song.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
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
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.queue_music_rounded),
        ),
        title: Text(playlist.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Oleh: ${playlist.ownerUsername}'),
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      PlaylistDetailScreen(playlist: playlist)));
        },
      ),
    );
  }
}

// Widget ini tetap dibutuhkan untuk hasil pencarian
class _SongListTile extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;

  const _SongListTile(
      {required this.song, required this.playlist, required this.index});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.network(song.coverArtUrl,
            width: 56, height: 56, fit: BoxFit.cover),
      ),
      title:
          Text(song.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(song.artist),
      onTap: () {
        Provider.of<SongProvider>(context, listen: false)
            .playSong(playlist, index);
      },
    );
  }
}

