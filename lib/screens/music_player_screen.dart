import 'dart:ui';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/shell_scope.dart';
import '../models/song.dart';
import '../providers/download_provider.dart';
import '../providers/playlist_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/song_provider.dart';
import '../services/audio_handler.dart';
import '../widgets/animated_lyric.dart';
import '../widgets/cover_image.dart';
import 'artist_screen.dart';
import 'lyrics_style_screen.dart';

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
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  bool _showLyrics = false;
  bool _autoLyrics = false;
  bool _haptics = true;
  List<LyricLine> _lyrics = [];
  String _lyricsSignature = '';
  int _lastCenteredIndex = -1;
  double _lastRowHeight = 0;
  final ScrollController _lyricScrollController = ScrollController();
  double? _dragValue;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 340),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _animationController.forward();
    final settings = context.read<SettingsProvider>();
    _autoLyrics = settings.autoLyrics;
    _haptics = settings.haptics;
  }

  @override
  void dispose() {
    _lyricScrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _syncLyrics(Song song) {
    final signature = '${song.id}:${song.lyrics?.length ?? 0}';
    if (signature == _lyricsSignature) return;
    _lyricsSignature = signature;
    _lyrics = _parseLyrics(song.lyrics);
    _lastCenteredIndex = -1;
    if (_lyrics.isEmpty) {
      _showLyrics = false;
    } else if (_autoLyrics) {
      _showLyrics = true;
    }
  }

  List<LyricLine> _parseLyrics(String? source) {
    if (source == null || source.trim().isEmpty) return [];
    final regex = RegExp(r'\[(\d{1,2}):(\d{2})(?:[.:](\d{2,3}))?\](.*)');
    final result = <LyricLine>[];
    for (final line in source.split('\n')) {
      final match = regex.firstMatch(line);
      if (match == null) continue;
      final minutes = int.parse(match.group(1)!);
      final seconds = int.parse(match.group(2)!);
      final fraction = match.group(3);
      final millis = fraction == null
          ? 0
          : int.parse(fraction.padRight(3, '0').substring(0, 3));
      final text = match.group(4)?.trim() ?? '';
      if (text.isEmpty) continue;
      result.add(LyricLine(
        Duration(minutes: minutes, seconds: seconds, milliseconds: millis),
        text,
      ));
    }
    result.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return result;
  }

  int _activeLine(Duration position) {
    var active = -1;
    for (var i = 0; i < _lyrics.length; i++) {
      if (position >= _lyrics[i].timestamp) {
        active = i;
      } else {
        break;
      }
    }
    return active;
  }

  /// Presisi: padding atas/bawah = (viewport - row) / 2, jadi offset untuk
  /// menaruh baris ke-i tepat di tengah = i * rowHeight. Tidak ada drift.
  void _centerActiveLine(int index, double rowHeight) {
    if (index < 0) return;
    // Ganti tinggi baris (skala font) → paksa hitung ulang posisi.
    if (rowHeight != _lastRowHeight) {
      _lastRowHeight = rowHeight;
      _lastCenteredIndex = -1;
    }
    if (index == _lastCenteredIndex) return;
    _lastCenteredIndex = index;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_lyricScrollController.hasClients) return;
      final target = (index * rowHeight)
          .clamp(0.0, _lyricScrollController.position.maxScrollExtent);
      _lyricScrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final handler = context.read<MyAudioHandler>();
    final settings = context.watch<SettingsProvider>();

    return StreamBuilder<PlaybackState>(
      stream: handler.playbackState,
      builder: (context, snapshot) {
        final playback = snapshot.data;
        final isPlaying = playback?.playing ?? false;
        final shuffleMode =
            playback?.shuffleMode ?? AudioServiceShuffleMode.none;
        final repeatMode = playback?.repeatMode ?? AudioServiceRepeatMode.none;

        final songProvider = context.watch<SongProvider>();
        final song = songProvider.currentSong;
        if (song == null) return const SizedBox.shrink();

        _syncLyrics(song);

        final fetched = songProvider.totalDuration;
        final duration = fetched > Duration.zero
            ? fetched
            : Duration(seconds: song.durationSec);
        final maxSeconds =
            duration.inSeconds > 0 ? duration.inSeconds.toDouble() : 1.0;
        final position = songProvider.currentPosition;
        final sliderValue = (_dragValue ?? position.inSeconds.toDouble())
            .clamp(0.0, maxSeconds);

        // Back button ditangani MainScreen: minimize player dulu, baru pop tab.
        return SlideTransition(
          position: _slideAnimation,
          child: Scaffold(
            backgroundColor: const Color(0xFF0E0E0F),
            body: Stack(
              fit: StackFit.expand,
              children: [
                _buildBackdrop(song),
                SafeArea(
                  child: Column(
                    children: [
                      _buildHeader(song),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 280),
                          child: _showLyrics
                              ? _buildLyricsView(position, settings)
                              : _buildCoverView(song, settings),
                        ),
                      ),
                      _buildControls(
                        sliderValue: sliderValue,
                        maxSeconds: maxSeconds,
                        position: position,
                        duration: duration,
                        isPlaying: isPlaying,
                        shuffleMode: shuffleMode,
                        repeatMode: repeatMode,
                        handler: handler,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBackdrop(Song song) {
    return Stack(
      fit: StackFit.expand,
      children: [
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 52, sigmaY: 52),
          child: CoverImage(
            url: song.coverArtUrl,
            localPath: song.localCoverPath,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.zero,
            iconSize: 1,
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xB30E0E0F), Color(0xE60E0E0F), Color(0xFF0E0E0F)],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(Song song) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 26),
            onPressed: _minimizePlayer,
            tooltip: 'Tutup pemutar',
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  'SEDANG DIPUTAR',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.55),
                  ),
                ),
                Text(
                  song.album ?? song.artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon:
                Icon(_showLyrics ? Icons.image_rounded : Icons.lyrics_rounded),
            tooltip: 'Lirik',
            onPressed: _lyrics.isNotEmpty
                ? () => setState(() => _showLyrics = !_showLyrics)
                : (song.hasLyrics
                    ? () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Lirik masih dimuat, coba sebentar…'),
                          ),
                        )
                    : null),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Lainnya',
            onPressed: () => _showMoreOptions(song),
          ),
        ],
      ),
    );
  }

  /// Sampul di-blend langsung ke background (bukan kartu terpisah): tepi atas,
  /// bawah dan samping larut ke backdrop, jadi terasa seperti satu background
  /// image. Tanpa sudut membulat, tanpa shadow.
  Widget _buildBlendedArtwork(Song song) {
    return Hero(
      tag: 'coverArt_${song.id}',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: AspectRatio(
          aspectRatio: 1,
          child: ShaderMask(
            // Fade vertikal: atas & bawah larut ke background.
            shaderCallback: (rect) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.white,
                Colors.white,
                Colors.transparent,
              ],
              stops: [0.0, 0.14, 0.70, 1.0],
            ).createShader(rect),
            blendMode: BlendMode.dstIn,
            child: ShaderMask(
              // Fade horizontal biar tepi samping nyatu sama backdrop.
              shaderCallback: (rect) => const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.transparent,
                  Colors.white,
                  Colors.white,
                  Colors.transparent,
                ],
                stops: [0.0, 0.16, 0.84, 1.0],
              ).createShader(rect),
              blendMode: BlendMode.dstIn,
              child: CoverImage(
                url: song.coverArtUrl,
                localPath: song.localCoverPath,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.zero,
                iconSize: 96,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCoverView(Song song, SettingsProvider settings) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      key: const ValueKey('coverView'),
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          const SizedBox(height: 4),
          _buildBlendedArtwork(song),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                Text(
                  song.title,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  song.artist,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.62),
                  ),
                ),
                if ((song.credits ?? const []).isNotEmpty)
                  _buildCredits(song.credits!),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildCredits(List<String> credits) {
    return Container(
      margin: const EdgeInsets.only(top: 22),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CREDITS',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 6),
          ...credits.map((credit) {
            final parts = credit.split('[');
            final name = parts.first.trim();
            final role =
                parts.length > 1 ? parts[1].replaceAll(']', '').trim() : '';
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (role.isNotEmpty)
                    Text(
                      role,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withValues(alpha: 0.45),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildLyricsView(Duration position, SettingsProvider settings) {
    if (_lyrics.isEmpty) {
      return Center(
        key: const ValueKey('noLyrics'),
        child: Text(
          'Lirik tidak tersedia',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
        ),
      );
    }

    final rowHeight = settings.lyricsRowHeight;
    final active = _activeLine(position);
    _centerActiveLine(active, rowHeight);

    final align = settings.lyricsAlign;
    final alignment = switch (align) {
      LyricsAlign.left => Alignment.centerLeft,
      LyricsAlign.right => Alignment.centerRight,
      LyricsAlign.center => Alignment.center,
    };

    return LayoutBuilder(
      key: const ValueKey('lyricsView'),
      builder: (context, constraints) {
        final viewport =
            constraints.maxHeight.isFinite ? constraints.maxHeight : 400.0;
        final padding = ((viewport - rowHeight) / 2).clamp(0.0, 1000.0);

        return ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.white,
              Colors.white,
              Colors.transparent,
            ],
            stops: [0.0, 0.16, 0.84, 1.0],
          ).createShader(rect),
          blendMode: BlendMode.dstIn,
          child: ListView.builder(
            controller: _lyricScrollController,
            padding: EdgeInsets.symmetric(vertical: padding, horizontal: 26),
            itemCount: _lyrics.length,
            itemBuilder: (context, index) {
              final isActive = index == active;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context
                    .read<MyAudioHandler>()
                    .seek(_lyrics[index].timestamp),
                child: SizedBox(
                  height: rowHeight,
                  width: double.infinity,
                  child: Align(
                    alignment: alignment,
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      textAlign: settings.lyricsTextAlign,
                      style: TextStyle(
                        fontSize: isActive
                            ? settings.lyricsActiveFontSize
                            : settings.lyricsInactiveFontSize,
                        height: 1.25,
                        fontFamily: settings.lyricsFontFamily,
                        fontWeight:
                            isActive ? FontWeight.w700 : FontWeight.w400,
                        color: isActive
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.35),
                      ),
                      child: AnimatedLyric(
                        key: ValueKey('lyric_$index'),
                        text: _lyrics[index].text,
                        isActive: isActive,
                        animation: settings.lyricsAnimation,
                        textAlign: settings.lyricsTextAlign,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildControls({
    required double sliderValue,
    required double maxSeconds,
    required Duration position,
    required Duration duration,
    required bool isPlaying,
    required AudioServiceShuffleMode shuffleMode,
    required AudioServiceRepeatMode repeatMode,
    required MyAudioHandler handler,
  }) {
    final theme = Theme.of(context);

    // Margin bawah dinaikkan supaya tombol kontrol naik dari tepi bawah.
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 34),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: sliderValue,
              max: maxSeconds,
              onChangeStart: (value) => setState(() => _dragValue = value),
              onChanged: (value) => setState(() => _dragValue = value),
              onChangeEnd: (value) {
                handler.seek(Duration(seconds: value.toInt()));
                setState(() => _dragValue = null);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_format(position), style: _timeStyle),
                Text(_format(duration), style: _timeStyle),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.shuffle_rounded),
                iconSize: 22,
                tooltip: 'Acak',
                color: shuffleMode == AudioServiceShuffleMode.all
                    ? theme.colorScheme.primary
                    : Colors.white54,
                onPressed: () => _tap(() => handler.setShuffleMode(
                      shuffleMode == AudioServiceShuffleMode.all
                          ? AudioServiceShuffleMode.none
                          : AudioServiceShuffleMode.all,
                    )),
              ),
              IconButton(
                icon: const Icon(Icons.skip_previous_rounded),
                iconSize: 40,
                tooltip: 'Sebelumnya',
                onPressed: () => _tap(handler.skipToPrevious),
              ),
              IconButton.filled(
                iconSize: 40,
                padding: const EdgeInsets.all(14),
                tooltip: isPlaying ? 'Jeda' : 'Putar',
                onPressed: () => _tap(isPlaying ? handler.pause : handler.play),
                icon: Icon(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.skip_next_rounded),
                iconSize: 40,
                tooltip: 'Berikutnya',
                onPressed: () => _tap(handler.skipToNext),
              ),
              IconButton(
                icon: Icon(repeatMode == AudioServiceRepeatMode.one
                    ? Icons.repeat_one_rounded
                    : Icons.repeat_rounded),
                iconSize: 22,
                tooltip: 'Ulangi',
                color: repeatMode != AudioServiceRepeatMode.none
                    ? theme.colorScheme.primary
                    : Colors.white54,
                onPressed: () => _tap(() => handler.setRepeatMode(
                      switch (repeatMode) {
                        AudioServiceRepeatMode.none =>
                          AudioServiceRepeatMode.all,
                        AudioServiceRepeatMode.all => AudioServiceRepeatMode.one,
                        _ => AudioServiceRepeatMode.none,
                      },
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Umpan balik haptic + jalankan aksi kontrol (kalau diaktifkan di Pengaturan).
  void _tap(Future<void> Function() action) {
    if (_haptics) HapticFeedback.selectionClick();
    action();
  }

  TextStyle get _timeStyle => TextStyle(
        fontSize: 11,
        color: Colors.white.withValues(alpha: 0.55),
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  String _format(Duration d) {
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _showMoreOptions(Song song) {
    final isDownloaded = context.read<DownloadProvider>().isDownloaded(song.id);
    final hasLyrics = _lyrics.isNotEmpty;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1C1C1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) => ListTileTheme(
        data: const ListTileThemeData(
          textColor: Colors.white,
          iconColor: Colors.white70,
        ),
        child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Row(
                children: [
                  CoverImage(
                    url: song.coverArtUrl,
                    localPath: song.localCoverPath,
                    width: 46,
                    height: 46,
                    borderRadius: BorderRadius.circular(10),
                    iconSize: 18,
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
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          song.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(isDownloaded
                  ? Icons.check_circle_rounded
                  : Icons.download_rounded),
              title:
                  Text(isDownloaded ? 'Sudah diunduh' : 'Unduh untuk offline'),
              enabled: !isDownloaded,
              onTap: () {
                Navigator.pop(sheetContext);
                if (!isDownloaded) _showDownloadDialog(song);
              },
            ),
            ListTile(
              leading: const Icon(Icons.playlist_add_rounded),
              title: const Text('Tambahkan ke Playlist'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showAddToPlaylistDialog(song);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_search_rounded),
              title: Text('Lihat Artis (${song.artist})'),
              onTap: () {
                Navigator.pop(sheetContext);
                _openArtistPage(song.artist);
              },
            ),
            ListTile(
              leading: Icon(_showLyrics
                  ? Icons.image_rounded
                  : Icons.lyrics_rounded),
              title: Text(_showLyrics ? 'Tampilkan sampul' : 'Tampilkan lirik'),
              enabled: hasLyrics,
              subtitle: hasLyrics
                  ? null
                  : const Text(
                      'Lirik belum tersedia',
                      style: TextStyle(color: Colors.white54),
                    ),
              onTap: () {
                Navigator.pop(sheetContext);
                setState(() => _showLyrics = !_showLyrics);
              },
            ),
            ListTile(
              leading: const Icon(Icons.tune_rounded),
              title: const Text('Atur gaya lirik'),
              subtitle: const Text(
                'Font, ukuran, animasi & tata letak',
                style: TextStyle(color: Colors.white54),
              ),
              onTap: () {
                Navigator.pop(sheetContext);
                _openLyricsSettings();
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('Info lagu'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showSongInfo(song);
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: const Text('Salin judul & artis'),
              onTap: () {
                Navigator.pop(sheetContext);
                Clipboard.setData(
                  ClipboardData(text: '${song.title} - ${song.artist}'),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Judul & artis disalin.')),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
        ),
      ),
    );
  }

  void _showSongInfo(Song song) {
    final duration = context.read<SongProvider>().totalDuration;
    final len = duration > Duration.zero
        ? duration
        : Duration(seconds: song.durationSec);
    final credits = song.credits ?? const <String>[];
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Info lagu'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoRow('Judul', song.title),
            _infoRow('Artis', song.artist),
            if ((song.album ?? '').isNotEmpty) _infoRow('Album', song.album!),
            _infoRow('Durasi', _format(len)),
            _infoRow('Lirik', _lyrics.isEmpty ? 'tidak tersedia' : 'tersedia'),
            if (credits.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                'Kredit',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              ...credits.map((c) => Text(c, style: const TextStyle(fontSize: 13))),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 66,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _showDownloadDialog(Song song) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DownloadDialog(
        song: song,
        lowQuality: context.read<SongProvider>().dataSaver,
      ),
    );
  }

  void _openLyricsSettings() {
    context.read<SongProvider>().minimizePlayer();
    ShellScope.pushInTab(context, const LyricsStyleScreen());
  }

  void _showAddToPlaylistDialog(Song song) {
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
                        itemBuilder: (context, index) {
                          final playlist = provider.playlists[index];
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
                                    content: Text(
                                        'Ditambahkan ke \"${playlist.name}\"'),
                                  ),
                                );
                              } on ApiException catch (e) {
                                messenger.showSnackBar(
                                  SnackBar(content: Text(e.message)),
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

  Future<void> _minimizePlayer() async {
    await _animationController.reverse();
    if (mounted) {
      context.read<SongProvider>().minimizePlayer();
    }
  }

  /// Buka halaman artis di navigator tab aktif: pemutar dikecilkan dulu supaya
  /// halaman kelihatan, dan bar nav + mini player tetap tampil di bawah.
  void _openArtistPage(String artist) {
    context.read<SongProvider>().minimizePlayer();
    if (ShellScope.pushInTab(context, ArtistScreen(artistName: artist))) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ArtistScreen(artistName: artist)),
    );
  }
}

class _DownloadDialog extends StatefulWidget {
  final Song song;
  final bool lowQuality;

  const _DownloadDialog({required this.song, required this.lowQuality});

  @override
  State<_DownloadDialog> createState() => _DownloadDialogState();
}

class _DownloadDialogState extends State<_DownloadDialog> {
  double _progress = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      await context.read<DownloadProvider>().downloadSong(
        widget.song,
        (progress) {
          if (mounted) setState(() => _progress = progress);
        },
        lowQuality: widget.lowQuality,
      );
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lagu berhasil diunduh.')),
        );
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = 'Unduhan gagal. Coba lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_error == null ? 'Mengunduh lagu...' : 'Unduhan gagal'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            )
          else ...[
            LinearProgressIndicator(value: _progress),
            const SizedBox(height: 16),
            Text('${(_progress * 100).toStringAsFixed(0)}%'),
          ],
        ],
      ),
      actions: [
        if (_error != null)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
      ],
    );
  }
}
