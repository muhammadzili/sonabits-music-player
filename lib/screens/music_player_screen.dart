// lib/screens/music_player_screen.dart
import 'dart:async';
import 'dart:io';
import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:marquee/marquee.dart';
import '../providers/download_provider.dart';
import '../providers/playlist_provider.dart';
import '../providers/song_provider.dart';
import '../models/song.dart';
import '../services/audio_handler.dart';
import 'artist_screen.dart';

class LyricLine {
  final Duration timestamp;
  final String text;
  LyricLine(this.timestamp, this.text);
}

class MusicPlayerScreen extends StatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  State<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  int _gradientIndex = 0;
  bool _showLyrics = false;
  List<LyricLine> _lyrics = [];
  final ScrollController _lyricScrollController = ScrollController();
  bool _isLoadingLyrics = false;
  String? _processedSongId;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  double? _dragValue;

  final List<List<Color>> _gradientColors = [
    [Colors.green.shade800, const Color(0xFF121212)],
    [Colors.blue.shade800, const Color(0xFF121212)],
    [Colors.purple.shade800, const Color(0xFF121212)],
    [Colors.red.shade800, const Color(0xFF121212)],
    [Colors.orange.shade800, const Color(0xFF121212)],
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _animationController, curve: Curves.easeInOutCubic));
    _animationController.forward();

    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (mounted)
        setState(() =>
            _gradientIndex = (_gradientIndex + 1) % _gradientColors.length);
    });

    // Pindahkan listener dan pemrosesan lirik ke listener yang sudah ada
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _processNewSongLyrics();
    });
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Proses lirik jika lagu berubah saat layar sudah terbuka
    _processNewSongLyrics();
  }


  @override
  void dispose() {
    _timer.cancel();
    _lyricScrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _processNewSongLyrics() {
    final songProvider = Provider.of<SongProvider>(context, listen: false);
    final currentSong = songProvider.currentSong;

    if (currentSong != null && currentSong.id != _processedSongId) {
      if (mounted) {
        setState(() {
          _isLoadingLyrics = true;
          _lyrics = [];
          _processedSongId = currentSong.id;
        });
      }
      final parsedLyrics = _parseLyricsFromString(currentSong.lyrics);
      if (mounted) {
        setState(() {
          _lyrics = parsedLyrics;
          _isLoadingLyrics = false;
        });
      }
    }
  }

  List<LyricLine> _parseLyricsFromString(String? lyricsString) {
    if (lyricsString == null || lyricsString.isEmpty) return [];
    final lines = lyricsString.split('\n');
    final List<LyricLine> parsedLyrics = [];
    final RegExp lrcRegex = RegExp(r'\[(\d{2}):(\d{2})\.(\d{2,3})\](.*)');
    for (var line in lines) {
      final match = lrcRegex.firstMatch(line);
      if (match != null) {
        final min = int.parse(match.group(1)!);
        final sec = int.parse(match.group(2)!);
        final ms = int.parse(match.group(3)!.padRight(3, '0'));
        final text = match.group(4)!;
        parsedLyrics.add(LyricLine(
            Duration(minutes: min, seconds: sec, milliseconds: ms), text));
      }
    }
    return parsedLyrics;
  }

  @override
  Widget build(BuildContext context) {
    // Gunakan StreamBuilder untuk mendapatkan state terbaru dari audio_service
    return StreamBuilder<PlaybackState>(
      stream: Provider.of<MyAudioHandler>(context).playbackState,
      builder: (context, snapshot) {
        final playbackState = snapshot.data;
        final isPlaying = playbackState?.playing ?? false;
        final shuffleMode = playbackState?.shuffleMode ?? AudioServiceShuffleMode.none;
        final repeatMode = playbackState?.repeatMode ?? AudioServiceRepeatMode.none;
        
        // Dapatkan data lain dari SongProvider seperti biasa
        final songProvider = Provider.of<SongProvider>(context);
        final song = songProvider.currentSong;

        if (song == null) {
          return const SizedBox.shrink();
        }

        final position = songProvider.currentPosition;
        final duration = songProvider.totalDuration;
        final double maxDuration =
            duration.inSeconds.toDouble() > 0 ? duration.inSeconds.toDouble() : 1.0;
        final sliderValue =
            (_dragValue ?? position.inSeconds.toDouble()).clamp(0.0, maxDuration);

        return WillPopScope(
          onWillPop: _onWillPop,
          child: SlideTransition(
            position: _slideAnimation,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: AnimatedContainer(
                duration: const Duration(seconds: 2),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: _gradientColors[_gradientIndex],
                    stops: const [0.0, 0.6],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      // Header
                      _buildHeader(context, song),
                      
                      // Konten Utama (Cover/Lirik) yang bisa di-scroll
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 400),
                              child: _showLyrics
                                  ? _buildLyricsView(position)
                                  : _buildCoverView(song, Theme.of(context)),
                            ),
                          ),
                        ),
                      ),
                      
                      // Kontrol Player (selalu di bawah)
                      _buildPlayerControls(
                        context: context,
                        sliderValue: sliderValue,
                        maxDuration: maxDuration,
                        position: position,
                        duration: duration,
                        isPlaying: isPlaying,
                        shuffleMode: shuffleMode,
                        repeatMode: repeatMode,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  // --- WIDGET HELPER ---
  
  Widget _buildHeader(BuildContext context, Song song) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 30),
            onPressed: _minimizePlayer,
          ),
          const Text("Now Playing", style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (song.lyrics != null && song.lyrics!.isNotEmpty)
                IconButton(
                  icon: Icon(_showLyrics ? Icons.image_rounded : Icons.lyrics_rounded),
                  onPressed: () => setState(() => _showLyrics = !_showLyrics),
                ),
              IconButton(
                icon: const Icon(Icons.more_horiz_rounded),
                onPressed: () => _showMoreOptions(context, song),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerControls({
    required BuildContext context,
    required double sliderValue,
    required double maxDuration,
    required Duration position,
    required Duration duration,
    required bool isPlaying,
    required AudioServiceShuffleMode shuffleMode,
    required AudioServiceRepeatMode repeatMode,
  }) {
    final theme = Theme.of(context);
    final audioHandler = Provider.of<MyAudioHandler>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        children: [
          Slider(
            value: sliderValue,
            max: maxDuration,
            onChangeStart: (value) => setState(() => _dragValue = value),
            onChanged: (value) => setState(() => _dragValue = value),
            onChangeEnd: (value) {
              audioHandler.seek(Duration(seconds: value.toInt()));
              setState(() => _dragValue = null);
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_formatDuration(position)),
                Text(_formatDuration(duration)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shuffle_rounded),
                  iconSize: 24,
                  color: shuffleMode == AudioServiceShuffleMode.all ? theme.colorScheme.primary : theme.colorScheme.onSurface,
                  onPressed: () {
                    final newMode = shuffleMode == AudioServiceShuffleMode.all
                        ? AudioServiceShuffleMode.none
                        : AudioServiceShuffleMode.all;
                    audioHandler.setShuffleMode(newMode);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.skip_previous_rounded),
                  iconSize: 40,
                  onPressed: audioHandler.skipToPrevious,
                ),
                IconButton(
                  icon: Icon(isPlaying
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_filled_rounded),
                  iconSize: 70,
                  color: theme.colorScheme.primary,
                  onPressed: isPlaying ? audioHandler.pause : audioHandler.play,
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next_rounded),
                  iconSize: 40,
                  onPressed: audioHandler.skipToNext,
                ),
                IconButton(
                  icon: Icon(_getRepeatIcon(repeatMode)),
                  iconSize: 24,
                  color: repeatMode != AudioServiceRepeatMode.none ? theme.colorScheme.primary : theme.colorScheme.onSurface,
                  onPressed: () {
                     final nextMode = _getNextRepeatMode(repeatMode);
                     audioHandler.setRepeatMode(nextMode);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  IconData _getRepeatIcon(AudioServiceRepeatMode mode) {
    switch (mode) {
      case AudioServiceRepeatMode.none: return Icons.repeat_rounded;
      case AudioServiceRepeatMode.all: return Icons.repeat_rounded;
      case AudioServiceRepeatMode.one: return Icons.repeat_one_rounded;
      default: return Icons.repeat_rounded;
    }
  }
  
  AudioServiceRepeatMode _getNextRepeatMode(AudioServiceRepeatMode currentMode) {
    if (currentMode == AudioServiceRepeatMode.none) return AudioServiceRepeatMode.all;
    if (currentMode == AudioServiceRepeatMode.all) return AudioServiceRepeatMode.one;
    return AudioServiceRepeatMode.none;
  }


  Future<bool> _onWillPop() async {
    final songProvider = Provider.of<SongProvider>(context, listen: false);
    if (!songProvider.isPlayerMinimized) {
      _minimizePlayer();
      return false;
    }
    return true;
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  void _showMoreOptions(BuildContext context, Song song) {
    final isDownloaded =
        Provider.of<DownloadProvider>(context, listen: false).isDownloaded(song.id);
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(isDownloaded
                    ? Icons.check_circle_rounded
                    : Icons.download_rounded),
                title: Text(
                    isDownloaded ? 'Sudah Diunduh' : 'Unduh untuk mode offline'),
                enabled: !isDownloaded,
                onTap: () {
                  Navigator.pop(context);
                  if (!isDownloaded) {
                    _showDownloadDialog(context, song);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.playlist_add_rounded),
                title: const Text('Tambahkan ke Playlist'),
                onTap: () {
                  Navigator.pop(context);
                  _showAddToPlaylistDialog(context, song);
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_search_rounded),
                title: Text('Lihat Artis (${song.artist})'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              ArtistScreen(artistName: song.artist)));
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDownloadDialog(BuildContext context, Song song) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _DownloadDialog(song: song),
    );
  }

  void _showAddToPlaylistDialog(BuildContext context, Song song) {
    showDialog(
      context: context,
      builder: (context) {
        return Consumer<PlaylistProvider>(
          builder: (context, playlistProvider, child) {
            return AlertDialog(
              title: const Text('Pilih Playlist'),
              content: SizedBox(
                width: double.maxFinite,
                child: playlistProvider.playlists.isEmpty
                    ? const Text('Anda belum punya playlist.')
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: playlistProvider.playlists.length,
                        itemBuilder: (context, index) {
                          final playlist = playlistProvider.playlists[index];
                          return ListTile(
                            title: Text(playlist.name),
                            onTap: () {
                              playlistProvider.addSongToPlaylist(
                                  song, playlist.id);
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content:
                                        Text('Ditambahkan ke "${playlist.name}"')),
                              );
                            },
                          );
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _minimizePlayer() async {
    await _animationController.reverse();
    if (mounted) {
      Provider.of<SongProvider>(context, listen: false).minimizePlayer();
    }
  }

  Widget _buildCoverView(Song song, ThemeData theme) {
    final credits = song.credits;

    return Column(
      key: const ValueKey('coverView'),
      children: [
        const SizedBox(height: 24),
        Hero(
          tag: 'coverArt_${song.id}',
          child: AspectRatio(
            aspectRatio: 1 / 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: song.localCoverPath != null
                  ? Image.file(File(song.localCoverPath!), fit: BoxFit.cover)
                  : Image.network(song.coverArtUrl, fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 40),
        SizedBox(
          height: 40,
          child: song.title.length > 25
              ? Marquee(
                  text: song.title,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                  velocity: 40.0,
                  blankSpace: 50.0,
                )
              : Center(
                  child: Text(
                    song.title,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
        ),
        const SizedBox(height: 4),
        Text(song.artist,
            style: theme.textTheme.bodyLarge
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        if (credits != null && credits.isNotEmpty)
          _buildCreditsSection(song),
      ],
    );
  }

 Widget _buildCreditsSection(Song song) {
    final credits = song.credits;
    if (credits == null || credits.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(top: 24.0, bottom: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
            child: Text(
              'Credits',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: credits.length,
            itemBuilder: (context, index) {
              final creditString = credits[index];
              String name = '';
              String role = '';

              final parts = creditString.split('[');
              if (parts.length == 2) {
                name = parts[0].trim();
                role = parts[1].replaceAll(']', '').trim();
              } else {
                name = creditString;
              }

              return ListTile(
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
                leading: Text('${index + 1}'),
                title: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                subtitle: Text(
                  role,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 12
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLyricsView(Duration position) {
    if (_isLoadingLyrics) {
      return const Center(
          key: ValueKey('lyricsLoading'), child: CircularProgressIndicator());
    }
    if (_lyrics.isEmpty) {
      return Center(
        key: const ValueKey('noLyrics'),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.5,
          alignment: Alignment.center,
          child: const Text("Lirik tidak tersedia."),
        ),
      );
    }

    int currentLyricIndex = -1;
    for (int i = 0; i < _lyrics.length; i++) {
      if (position >= _lyrics[i].timestamp) {
        currentLyricIndex = i;
      } else {
        break;
      }
    }

    // Auto-scroll logic
    if (currentLyricIndex != -1 && _lyricScrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          // Hitung posisi scroll target di tengah layar
          double screenHeight = MediaQuery.of(context).size.height;
          double targetPosition = (currentLyricIndex * 60.0) - (screenHeight / 4);

          _lyricScrollController.animateTo(
            targetPosition.clamp(
                0.0, _lyricScrollController.position.maxScrollExtent),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      });
    }

    return SizedBox(
      key: const ValueKey('lyricsView'),
      height: MediaQuery.of(context).size.height, // Pastikan view punya tinggi
      child: ListView.builder(
        controller: _lyricScrollController,
        itemCount: _lyrics.length,
        itemBuilder: (context, index) {
          final line = _lyrics[index];
          final bool isActive = index == currentLyricIndex;
          return Container(
            height: 60.0,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            alignment: Alignment.center,
            child: Text(
              line.text,
              textAlign: TextAlign.center,
              style: isActive
                  ? GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22)
                  : GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.4), fontSize: 18),
            ),
          );
        },
      ),
    );
  }
}

class _DownloadDialog extends StatefulWidget {
  final Song song;
  const _DownloadDialog({required this.song});

  @override
  State<_DownloadDialog> createState() => _DownloadDialogState();
}

class _DownloadDialogState extends State<_DownloadDialog> {
  double _progress = 0.0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _startDownload();
  }

  Future<void> _startDownload() async {
    try {
      await Provider.of<DownloadProvider>(context, listen: false)
          .downloadSong(widget.song, (p) {
        if (mounted) {
          setState(() {
            _progress = p;
          });
        }
      });
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lagu berhasil diunduh!')),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_error == null ? 'Mengunduh Lagu...' : 'Unduhan Gagal'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_error != null)
            Text(_error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error))
          else ...[
            LinearProgressIndicator(value: _progress),
            const SizedBox(height: 16),
            Text('${(_progress * 100).toStringAsFixed(0)}%'),
          ]
        ],
      ),
      actions: [
        if (_error != null)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          )
      ],
    );
  }
}
