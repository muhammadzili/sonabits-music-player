import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/auth_service.dart';
import '../core/catalog_service.dart';
import '../core/native_bridge.dart';
import '../models/song.dart';
import '../providers/playlist_provider.dart';
import '../providers/song_provider.dart';
import '../widgets/cover_image.dart';
import 'playlists_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  bool _isSearching = false;
  Future<List<Song>>? _songSearchFuture;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Selamat Pagi';
    if (hour < 17) return 'Selamat Siang';
    if (hour < 20) return 'Selamat Sore';
    return 'Selamat Malam';
  }

  void _onQueryChanged(String raw) {
    _debounce?.cancel();
    final query = raw.trim();
    if (query.isEmpty) {
      setState(() => _songSearchFuture = null);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _songSearchFuture = CatalogService.listSongs(query: query, limit: 40);
      });
    });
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
    final auth = context.watch<AuthService>();
    final username = auth.username;
    final initial = username.isNotEmpty ? username[0].toUpperCase() : 'S';
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        title: _isSearching
            ? _buildSearchBar()
            : Row(
                children: [
                  CircleAvatar(
                    radius: 21,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                        color: Color(0xFF07210F),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _greeting,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          username,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 19,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
        actions: [
          IconButton(
            icon: const Icon(Icons.library_music_rounded),
            tooltip: 'Playlist',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaylistsScreen()),
            ),
          ),
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
            tooltip: 'Cari',
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: _isSearching
          ? _buildSearchResults()
          : const _MusicFeed(key: PageStorageKey('musicFeed')),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      focusNode: _searchFocusNode,
      autofocus: true,
      decoration: const InputDecoration(
        hintText: 'Cari lagu atau artis...',
        border: InputBorder.none,
      ),
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
      onChanged: _onQueryChanged,
    );
  }

  Widget _buildSearchResults() {
    if (_searchController.text.trim().isEmpty) {
      return const Center(child: Text('Mulai ketik untuk mencari lagu.'));
    }
    final currentId =
        context.select<SongProvider, String?>((p) => p.currentSong?.id);
    return FutureBuilder<List<Song>>(
      future: _songSearchFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Gagal mencari. Coba lagi.'));
        }
        final songs = snapshot.data ?? const <Song>[];
        if (songs.isEmpty) {
          return const Center(child: Text('Lagu tidak ditemukan.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: songs.length,
          itemBuilder: (context, index) => _SongRow(
            song: songs[index],
            playlist: songs,
            index: index,
            isCurrent: songs[index].id == currentId,
          ),
        );
      },
    );
  }
}

class _MusicFeed extends StatefulWidget {
  const _MusicFeed({super.key});

  @override
  State<_MusicFeed> createState() => _MusicFeedState();
}

class _MusicFeedState extends State<_MusicFeed> {
  late Future<List<Song>> _songsFuture;
  bool _notificationsBlocked = false;

  @override
  void initState() {
    super.initState();
    _songsFuture = _fetchSongs();
    _checkNotifications();
  }

  Future<void> _checkNotifications() async {
    final status = await NativeBridge.notificationStatus();
    if (!mounted || status == null) return;
    final blocked = status['enabled'] != true || status['permission'] != true;
    if (blocked != _notificationsBlocked) {
      setState(() => _notificationsBlocked = blocked);
    }
  }

  Future<List<Song>> _fetchSongs() {
    return CatalogService.listSongs(order: 'new', limit: 100);
  }

  Future<void> _refreshData() async {
    final future = _fetchSongs();
    setState(() => _songsFuture = future);
    await future;
    await _checkNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final recentlyPlayed =
        context.select<SongProvider, List<Song>>((p) => p.recentlyPlayed);
    final currentId =
        context.select<SongProvider, String?>((p) => p.currentSong?.id);

    return RefreshIndicator(
      onRefresh: _refreshData,
      child: ListView(
        key: const PageStorageKey('musicListView'),
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          if (_notificationsBlocked) _notificationBanner(),
          if (recentlyPlayed.isNotEmpty) _recentlyPlayedList(recentlyPlayed),
          FutureBuilder<List<Song>>(
            future: _songsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Column(
                      children: [
                        const Text('Gagal memuat lagu.'),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: _refreshData,
                          child: const Text('Coba lagi'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final songs = snapshot.data ?? const <Song>[];
              if (songs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('Belum ada lagu.')),
                );
              }
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Column(
                  children: _buildSongRows(songs, currentId),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _notificationBanner() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Material(
        color: theme.colorScheme.errorContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => NativeBridge.openNotificationSettings(),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(Icons.notifications_off_rounded,
                    color: theme.colorScheme.error, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Notifikasi dimatikan, jadi kontrol pemutar tidak muncul. '
                    'Ketuk untuk mengaktifkan.',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: theme.colorScheme.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Kartu lebar tiap 3 baris, sisanya 2 kolom — biar grid nggak monoton.
  List<Widget> _buildSongRows(List<Song> songs, String? currentId) {
    final rows = <Widget>[];
    var index = 0;
    var rowIndex = 0;

    while (index < songs.length) {
      final isWide = rowIndex % 3 == 0;
      if (isWide) {
        rows.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: _WideSongTile(
              song: songs[index],
              playlist: songs,
              index: index,
              isCurrent: songs[index].id == currentId,
              badge: rowIndex == 0 ? 'PILIHAN HARI INI' : 'SOROTAN',
            ),
          ),
        );
        index += 1;
      } else {
        final first = index;
        final second = index + 1;
        rows.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _SongCard(
                    song: songs[first],
                    playlist: songs,
                    index: first,
                    isCurrent: songs[first].id == currentId,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: second < songs.length
                      ? _SongCard(
                          song: songs[second],
                          playlist: songs,
                          index: second,
                          isCurrent: songs[second].id == currentId,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
        index += 2;
      }
      rowIndex++;
    }
    return rows;
  }

  Widget _recentlyPlayedList(List<Song> songs) {
    return SizedBox(
      height: 168,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        scrollDirection: Axis.horizontal,
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];
          return GestureDetector(
            onTap: () => context.read<SongProvider>().playSong(songs, index),
            child: Container(
              width: 118,
              margin: const EdgeInsets.only(right: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: CoverImage(
                            url: song.coverArtUrl,
                            localPath: song.localCoverPath,
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        Positioned(
                          right: 6,
                          bottom: 6,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.play_arrow_rounded,
                                size: 16, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      song.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Kartu lagu untuk tampilan grid di beranda.
class _SongCard extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;
  final bool isCurrent;

  const _SongCard({
    required this.song,
    required this.playlist,
    required this.index,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => context.read<SongProvider>().playSong(playlist, index),
      onLongPress: () => _showSongOptions(context, song, playlist, index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CoverImage(
                    url: song.coverArtUrl,
                    localPath: song.localCoverPath,
                    borderRadius: BorderRadius.circular(16),
                    iconSize: 32,
                  ),
                ),
                if (isCurrent)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(Icons.graphic_eq_rounded,
                          size: 26, color: theme.colorScheme.primary),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            song.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.5,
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
              fontSize: 11.5,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu lebar (span penuh) dengan aksen gradient — pemecah ritme grid.
class _WideSongTile extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;
  final bool isCurrent;
  final String badge;

  const _WideSongTile({
    required this.song,
    required this.playlist,
    required this.index,
    required this.badge,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => context.read<SongProvider>().playSong(playlist, index),
      onLongPress: () => _showSongOptions(context, song, playlist, index),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.25),
              theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
            ],
          ),
          border: Border.all(
            color: theme.colorScheme.primary
                .withValues(alpha: isCurrent ? 0.7 : 0.18),
          ),
        ),
        child: Row(
          children: [
            CoverImage(
              url: song.coverArtUrl,
              localPath: song.localCoverPath,
              width: 86,
              height: 86,
              borderRadius: BorderRadius.circular(14),
              iconSize: 26,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    song.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 3),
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
            const SizedBox(width: 6),
            IconButton.filled(
              onPressed: () =>
                  context.read<SongProvider>().playSong(playlist, index),
              icon: Icon(isCurrent
                  ? Icons.graphic_eq_rounded
                  : Icons.play_arrow_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class _SongRow extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;
  final bool isCurrent;

  const _SongRow({
    required this.song,
    required this.playlist,
    required this.index,
    this.isCurrent = false,
  });

  String get _duration {
    final d = Duration(seconds: song.durationSec);
    return '${d.inMinutes}:${d.inSeconds.remainder(60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => context.read<SongProvider>().playSong(playlist, index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        child: Row(
          children: [
            Stack(
              children: [
                CoverImage(
                  url: song.coverArtUrl,
                  localPath: song.localCoverPath,
                  width: 54,
                  height: 54,
                  borderRadius: BorderRadius.circular(12),
                  iconSize: 20,
                ),
                if (isCurrent)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.graphic_eq_rounded,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
              ],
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
            const SizedBox(width: 8),
            Text(
              _duration,
              style: TextStyle(
                fontSize: 11,
                color:
                    theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.more_vert_rounded, size: 18),
              color: theme.colorScheme.onSurfaceVariant,
              onPressed: () => _showSongOptions(context, song, playlist, index),
            ),
          ],
        ),
      ),
    );
  }
}

/// Menu aksi untuk satu lagu (dipakai grid beranda & hasil pencarian).
void _showSongOptions(
  BuildContext context,
  Song song,
  List<Song> playlist,
  int index,
) {
  showModalBottomSheet<void>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.play_arrow_rounded),
            title: const Text('Putar sekarang'),
            onTap: () {
              Navigator.pop(sheetContext);
              context.read<SongProvider>().playSong(playlist, index);
            },
          ),
          ListTile(
            leading: const Icon(Icons.playlist_add_rounded),
            title: const Text('Tambahkan ke Playlist'),
            onTap: () {
              Navigator.pop(sheetContext);
              _addToPlaylist(context, song);
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

void _addToPlaylist(BuildContext context, Song song) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return Consumer<PlaylistProvider>(
        builder: (context, provider, child) {
          return AlertDialog(
            title: const Text('Pilih Playlist'),
            content: SizedBox(
              width: double.maxFinite,
              child: provider.playlists.isEmpty
                  ? const Text('Belum ada playlist.')
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: provider.playlists.length,
                      itemBuilder: (context, i) {
                        final playlist = provider.playlists[i];
                        return ListTile(
                          title: Text(playlist.name),
                          onTap: () async {
                            final messenger = ScaffoldMessenger.of(context);
                            Navigator.pop(dialogContext);
                            try {
                              await provider.addSongToPlaylist(
                                  song.id, playlist.id);
                              messenger.showSnackBar(
                                SnackBar(
                                  content:
                                      Text('Ditambahkan ke "${playlist.name}"'),
                                ),
                              );
                            } catch (_) {
                              messenger.showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Gagal menambahkan ke playlist.'),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Tutup'),
              ),
            ],
          );
        },
      );
    },
  );
}
