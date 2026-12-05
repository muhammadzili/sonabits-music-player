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
import 'song_list_screen.dart';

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

  static const List<String> _browseChips = [
    'Tulus',
    'Bernadya',
    'Hindia',
    'Peterpan',
    'Denny Caknan',
    'Fourtwnty',
    'Viral',
    'Galau',
  ];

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

  void _runSearch(String raw) {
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

  void _onQueryChanged(String raw) {
    setState(() {});
    _runSearch(raw);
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
        toolbarHeight: 72,
        titleSpacing: 20,
        title: _isSearching
            ? _buildSearchBar()
            : Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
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
                            fontSize: 18,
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
            icon: const Icon(Icons.library_music_outlined),
            tooltip: 'Playlist',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaylistsScreen()),
            ),
          ),
          IconButton(
            icon:
                Icon(_isSearching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: _toggleSearch,
            tooltip: 'Cari',
          ),
          const SizedBox(width: 6),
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
        hintText: 'Cari lagu atau artis…',
        border: InputBorder.none,
        filled: false,
        contentPadding: EdgeInsets.zero,
      ),
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      onChanged: _onQueryChanged,
    );
  }

  Widget _buildSearchResults() {
    final theme = Theme.of(context);
    if (_searchController.text.trim().isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
        children: [
          Text(
            'Mau dengar apa hari ini?',
            style:
                theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Ketuk salah satu, atau ketik sendiri di kolom pencarian.',
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _browseChips
                .map(
                  (name) => ActionChip(
                    label: Text(name),
                    avatar: const Icon(Icons.search_rounded, size: 16),
                    onPressed: () {
                      _searchController.text = name;
                      setState(() {});
                      _runSearch(name);
                    },
                  ),
                )
                .toList(),
          ),
        ],
      );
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
          padding: const EdgeInsets.only(top: 4, bottom: 120),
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
  String _mood = 'Semua';

  static const Map<String, List<String>> _moods = {
    'Semua': [],
    'Galau': [
      'galau', 'rindu', 'cinta', 'patah', 'salah', 'sedih', 'luka', 'hujan',
      'kenangan', 'sakit', 'menangis', 'kecewa', 'putus', 'sepi',
    ],
    'Dangdut': [
      'denny caknan', 'happy asmara', 'ndarboy', 'guyon waton', 'farel',
      'silet open up', 'koplo', 'dangdut', 'ngawi', 'asmara',
    ],
    'Indie': [
      'fourtwnty', 'hindia', 'feast', 'nadin', 'payung teduh', 'dongker',
      'overnight', 'no na', 'kunto', 'idgitaf',
    ],
    'Pop': [
      'tulus', 'bernadya', 'mahalini', 'juicy', 'raim', 'rizky', 'andmesh',
      'afgan', 'rossa', 'gloria', 'ade govinda', 'nadhif', 'tenxi',
    ],
    'Rock': [
      'dewa 19', 'slank', 'peterpan', 'noah', 'ungu', 'st12', 'armada',
      'nidji', 'kotak', 'padi', 'radja', 'sheila on 7', 'andra', 'repvblik',
      'geisha', 'd\'masiv', 'kerispatih', 'setia band',
    ],
  };

  static const List<String> _viralKeywords = [
    'terbelah', 'sesi potret', 'teh hijau', 'negoro angin', 'mmg', 'bintang 5',
    'tabola', 'rollerblade', 'fate of ophelia', 'boom clap', 'drop dead',
    'stop the wedding', 'birds call', 'gandeng dua', 'dunia yang nanti',
    'kota ini tak sama', 'sedia aku', 'jatuh suka', 'kok masih rindu',
    'kita lewati berdua', 'masing-masing', 'die on this hill', 'komang',
  ];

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
    return CatalogService.listSongs(order: 'new', limit: 200);
  }

  Future<void> _refreshData() async {
    final future = _fetchSongs();
    setState(() => _songsFuture = future);
    await future;
    await _checkNotifications();
  }

  void _openAll(String title, List<Song> songs) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SongListScreen(title: title, songs: songs),
      ),
    );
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
        padding: const EdgeInsets.only(top: 8, bottom: 130),
        children: [
          if (_notificationsBlocked) _notificationBanner(),
          if (recentlyPlayed.isNotEmpty)
            _FadeSlideIn(
              index: 0,
              child: _quickAccessGrid(recentlyPlayed),
            ),
          FutureBuilder<List<Song>>(
            future: _songsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(32),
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
                );
              }
              final songs = snapshot.data ?? const <Song>[];
              if (songs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('Belum ada lagu.')),
                );
              }

              final viral = _viralSongs(songs);
              final visible = _applyMood(songs);
              final moodTitle =
                  _mood == 'Semua' ? 'Semua Lagu' : 'Pilihan $_mood';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FadeSlideIn(index: 1, child: _moodChips()),
                  if (viral.isNotEmpty) ...[
                    _FadeSlideIn(
                      index: 2,
                      child: _sectionHeader(
                        'Lagi Viral',
                        subtitle: 'Trending TikTok & radio',
                        onSeeAll: () => _openAll('Lagi Viral', viral),
                      ),
                    ),
                    _FadeSlideIn(index: 3, child: _rail(viral, currentId)),
                  ],
                  if (recentlyPlayed.isNotEmpty) ...[
                    _FadeSlideIn(
                      index: 4,
                      child: _sectionHeader(
                        'Lanjut Mendengarkan',
                        subtitle: 'Balik ke yang terakhir kamu putar',
                        onSeeAll: () =>
                            _openAll('Lanjut Mendengarkan', recentlyPlayed),
                      ),
                    ),
                    _FadeSlideIn(
                      index: 5,
                      child: _rail(recentlyPlayed, currentId),
                    ),
                  ],
                  _FadeSlideIn(
                    index: 6,
                    child: _sectionHeader(
                      moodTitle,
                      subtitle: _mood == 'Semua'
                          ? 'Semua lagu di Sonabits'
                          : 'Filter suasana "$_mood"',
                      onSeeAll: () => _openAll(moodTitle, visible),
                    ),
                  ),
                  _FadeSlideIn(
                    index: 7,
                    child: _compactGrid(visible, currentId),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  /// Grid akses cepat 2 kolom: sekali ketuk langsung lanjut dengar.
  Widget _quickAccessGrid(List<Song> songs) {
    final theme = Theme.of(context);
    final items = songs.take(6).toList();
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Expanded(child: _QuickTile(song: items[i], playlist: songs, index: i)),
              const SizedBox(width: 10),
              Expanded(
                child: i + 1 < items.length
                    ? _QuickTile(
                        song: items[i + 1],
                        playlist: songs,
                        index: i + 1,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              'Siap diputar',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          ...rows,
        ],
      ),
    );
  }

  Widget _sectionHeader(String title,
      {String? subtitle, VoidCallback? onSeeAll}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 10, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (onSeeAll != null)
            TextButton(onPressed: onSeeAll, child: const Text('Lihat semua')),
        ],
      ),
    );
  }

  Widget _rail(List<Song> songs, String? currentId) {
    return SizedBox(
      height: 184,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: songs.length,
        itemBuilder: (context, index) => _HorizontalSongTile(
          song: songs[index],
          playlist: songs,
          index: index,
          isCurrent: songs[index].id == currentId,
        ),
      ),
    );
  }

  Widget _moodChips() {
    final names = _moods.keys.toList();
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 2, 20, 0),
        itemCount: names.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final name = names[index];
          return ChoiceChip(
            label: Text(name),
            selected: _mood == name,
            showCheckmark: false,
            onSelected: (_) => setState(() => _mood = name),
          );
        },
      ),
    );
  }

  /// Grid padat 3 kolom.
  Widget _compactGrid(List<Song> songs, String? currentId) {
    final rows = <Widget>[];
    for (var i = 0; i < songs.length; i += 3) {
      final count = (i + 3 > songs.length) ? songs.length - i : 3;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var j = 0; j < 3; j++) ...[
                if (j > 0) const SizedBox(width: 12),
                Expanded(
                  child: j < count
                      ? _GridTile(
                          song: songs[i + j],
                          playlist: songs,
                          index: i + j,
                          isCurrent: songs[i + j].id == currentId,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(children: rows),
    );
  }

  List<Song> _viralSongs(List<Song> songs) {
    final seen = <String>{};
    final result = <Song>[];
    for (final song in songs) {
      final haystack =
          '${song.title} ${song.artist} ${song.album ?? ''}'.toLowerCase();
      if (_viralKeywords.any(haystack.contains) && seen.add(song.id)) {
        result.add(song);
      }
    }
    return result.take(20).toList();
  }

  List<Song> _applyMood(List<Song> songs) {
    final keys = _moods[_mood] ?? const <String>[];
    if (keys.isEmpty) return songs;
    return songs.where((song) {
      final haystack =
          '${song.title} ${song.artist} ${song.album ?? ''}'.toLowerCase();
      return keys.any(haystack.contains);
    }).toList();
  }

  Widget _notificationBanner() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
      child: Material(
        color: theme.colorScheme.errorContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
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
}

/// Animasi masuk (fade + geser) dengan kurva halus.
class _FadeSlideIn extends StatelessWidget {
  final Widget child;
  final int index;

  const _FadeSlideIn({required this.child, this.index = 0});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 280 + (index.clamp(0, 8) * 55)),
      curve: Curves.easeOutCubic,
      builder: (context, value, inner) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, (1 - value) * 14),
          child: inner,
        ),
      ),
      child: child,
    );
  }
}

/// Tile akses cepat (2 kolom) di atas beranda.
class _QuickTile extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;

  const _QuickTile({
    required this.song,
    required this.playlist,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.read<SongProvider>().playSong(playlist, index),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              CoverImage(
                url: song.coverArtUrl,
                localPath: song.localCoverPath,
                width: 42,
                height: 42,
                borderRadius: BorderRadius.circular(10),
                iconSize: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  song.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu lagu untuk baris yang digeser horizontal di beranda.
class _HorizontalSongTile extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;
  final bool isCurrent;

  const _HorizontalSongTile({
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
      child: Container(
        width: 132,
        margin: const EdgeInsets.only(right: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: CoverImage(
                    url: song.coverArtUrl,
                    localPath: song.localCoverPath,
                    borderRadius: BorderRadius.circular(14),
                    iconSize: 28,
                  ),
                ),
                if (isCurrent)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.graphic_eq_rounded,
                        size: 24,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              song.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.5,
                color: isCurrent ? theme.colorScheme.primary : null,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              song.artist,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kartu lagu padat (grid 3 kolom).
class _GridTile extends StatelessWidget {
  final Song song;
  final List<Song> playlist;
  final int index;
  final bool isCurrent;

  const _GridTile({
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
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: CoverImage(
                  url: song.coverArtUrl,
                  localPath: song.localCoverPath,
                  borderRadius: BorderRadius.circular(12),
                  iconSize: 22,
                ),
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
          const SizedBox(height: 6),
          Text(
            song.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isCurrent ? theme.colorScheme.primary : null,
            ),
          ),
          Text(
            song.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10.5,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        child: Row(
          children: [
            Stack(
              children: [
                CoverImage(
                  url: song.coverArtUrl,
                  localPath: song.localCoverPath,
                  width: 52,
                  height: 52,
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
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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
