import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/catalog_service.dart';
import '../models/song.dart';
import '../services/audio_handler.dart';

class SongProvider with ChangeNotifier {
  final AudioHandler _audioHandler;

  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<MediaItem?>? _mediaItemSubscription;
  StreamSubscription<PlaybackState>? _playbackSubscription;

  List<Song> _playlist = [];
  List<Song> _recentlyPlayed = [];

  Song? _currentSong;
  bool _isPlayerMinimized = true;
  Duration _totalDuration = Duration.zero;
  Duration _currentPosition = Duration.zero;
  bool _isPlaying = false;
  bool _dataSaver = false;

  Song? get currentSong => _currentSong;
  bool get isPlayerMinimized => _isPlayerMinimized;
  Duration get totalDuration => _totalDuration;
  Duration get currentPosition => _currentPosition;
  bool get isPlaying => _isPlaying;
  bool get dataSaver => _dataSaver;
  List<Song> get recentlyPlayed => List.unmodifiable(_recentlyPlayed);

  SongProvider(this._audioHandler) {
    _listenToPlaybackState();
    _listenToCurrentSong();
    _listenToPosition();
    _loadDataSaver();
    _loadRecentlyPlayed();
  }

  Future<void> _loadDataSaver() async {
    final prefs = await SharedPreferences.getInstance();
    _dataSaver = prefs.getBool('dataSaver') ?? false;
    notifyListeners();
  }

  Future<void> setDataSaver(bool value) async {
    if (_dataSaver == value) return;
    _dataSaver = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dataSaver', value);
    notifyListeners();
    await _reapplyQuality();
  }

  /// Terapkan ulang stream (high/low) tanpa kehilangan posisi playback.
  Future<void> _reapplyQuality() async {
    if (_playlist.isEmpty || _currentSong == null) return;
    final index = _playlist.indexWhere((s) => s.id == _currentSong!.id);
    if (index < 0) return;

    final position = _currentPosition;
    final wasPlaying = _isPlaying;

    try {
      final mediaItems = _playlist
          .map((song) => songToMediaItem(song, lowQuality: _dataSaver))
          .toList();
      await _audioHandler.updateQueue(mediaItems);
      await _audioHandler.skipToQueueItem(index);
      if (position > Duration.zero) {
        await _audioHandler.seek(position);
      }
      if (!wasPlaying) {
        await _audioHandler.pause();
      }
    } catch (e) {
      debugPrint('reapplyQuality: $e');
    }
  }

  Future<void> _loadRecentlyPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    final songIds = prefs.getStringList('recentlyPlayed');
    if (songIds == null || songIds.isEmpty) return;
    try {
      _recentlyPlayed = await CatalogService.songsByIds(songIds);
      notifyListeners();
    } catch (e) {
      debugPrint('recently played: $e');
    }
  }

  Future<void> _saveRecentlyPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'recentlyPlayed',
      _recentlyPlayed.map((song) => song.id).toList(),
    );
  }

  Future<void> _addToRecentlyPlayed(Song song) async {
    _recentlyPlayed.removeWhere((s) => s.id == song.id);
    _recentlyPlayed.insert(0, song);
    if (_recentlyPlayed.length > 10) {
      _recentlyPlayed = _recentlyPlayed.sublist(0, 10);
    }
    await _saveRecentlyPlayed();
    notifyListeners();
  }

  void _listenToPlaybackState() {
    _playbackSubscription = _audioHandler.playbackState.listen((playbackState) {
      _isPlaying = playbackState.playing;
      final mediaItem = _audioHandler.mediaItem.value;
      final duration = mediaItem?.duration;
      if (duration != null && duration > Duration.zero) {
        _totalDuration = duration;
      }
      notifyListeners();
    });
  }

  void _listenToCurrentSong() {
    _mediaItemSubscription = _audioHandler.mediaItem.listen((mediaItem) {
      if (mediaItem == null) {
        _currentSong = null;
      } else {
        final originalId = mediaItem.extras?['originalId']?.toString();
        final matches = _playlist.where((s) => s.id == originalId);
        _currentSong = matches.isEmpty ? null : matches.first;
        _totalDuration = mediaItem.duration ?? Duration.zero;
      }
      notifyListeners();
      // Lagu berikutnya (next / auto-lanjut) juga perlu liriknya.
      final song = _currentSong;
      if (song != null &&
          song.hasLyrics &&
          (song.lyrics == null || song.lyrics!.isEmpty)) {
        unawaited(_hydrateLyrics(song));
      }
    });
  }

  void _listenToPosition() {
    _positionSubscription = AudioService.position.listen((pos) {
      _currentPosition = pos;
      notifyListeners();
    });
  }

  Future<void> playSong(List<Song> newPlaylist, int startIndex) async {
    if (newPlaylist.isEmpty) return;
    final index = startIndex.clamp(0, newPlaylist.length - 1);

    _playlist = List<Song>.from(newPlaylist);
    _isPlayerMinimized = true;
    _currentPosition = Duration.zero;

    _currentSong = _playlist[index];
    _totalDuration = _currentSong!.durationSec > 0
        ? Duration(seconds: _currentSong!.durationSec)
        : Duration.zero;
    await _addToRecentlyPlayed(_currentSong!);
    notifyListeners();

    try {
      final mediaItems = _playlist
          .map((song) => songToMediaItem(song, lowQuality: _dataSaver))
          .toList();
      await _audioHandler.updateQueue(mediaItems);
      await _audioHandler.skipToQueueItem(index);
      await _audioHandler.play();
    } catch (e) {
      debugPrint('playSong failed: $e');
    }

    // Lirik diambil belakangan supaya playback langsung jalan.
    final song = _currentSong;
    if (song != null &&
        song.hasLyrics &&
        (song.lyrics == null || song.lyrics!.isEmpty)) {
      unawaited(_hydrateLyrics(song));
    }
  }

  Future<void> _hydrateLyrics(Song song) async {
    try {
      final detail = await CatalogService.songDetail(song.id);
      final idx = _playlist.indexWhere((s) => s.id == song.id);
      if (idx >= 0) {
        _playlist[idx] = _playlist[idx].copyWith(
          lyrics: detail.lyrics,
          credits: detail.credits,
        );
      }
      if (_currentSong?.id == song.id) {
        _currentSong = _currentSong!.copyWith(
          lyrics: detail.lyrics,
          credits: detail.credits,
        );
        notifyListeners();
      }
    } catch (e) {
      debugPrint('lyrics fetch failed: $e');
    }
  }

  Future<void> stopSong() async {
    await _audioHandler.stop();
    _playlist = [];
    _currentSong = null;
    _currentPosition = Duration.zero;
    _totalDuration = Duration.zero;
    _isPlaying = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _positionSubscription?.cancel();
    _mediaItemSubscription?.cancel();
    _playbackSubscription?.cancel();
    super.dispose();
  }

  Future<void> playNext() => _audioHandler.skipToNext();
  Future<void> playPrevious() => _audioHandler.skipToPrevious();

  Future<void> togglePlayPause() async {
    if (_isPlaying) {
      await _audioHandler.pause();
    } else {
      await _audioHandler.play();
    }
  }

  void seek(Duration position) {
    _currentPosition = position;
    notifyListeners();
    _audioHandler.seek(position);
  }

  void minimizePlayer() {
    _isPlayerMinimized = true;
    notifyListeners();
  }

  void maximizePlayer() {
    _isPlayerMinimized = false;
    notifyListeners();
  }
}
