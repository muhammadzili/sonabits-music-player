// lib/providers/song_provider.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/song.dart';
import '../services/audio_handler.dart';

class SongProvider with ChangeNotifier {
  final AudioHandler _audioHandler;

  StreamSubscription<Duration>? _positionSubscription;

  List<Song> _playlist = [];
  List<Song> _recentlyPlayed = [];
  
  Song? _currentSong;
  bool _isPlayerMinimized = true;
  Duration _totalDuration = Duration.zero;
  Duration _currentPosition = Duration.zero;
  bool _isPlaying = false;

  Song? get currentSong => _currentSong;
  bool get isPlayerMinimized => _isPlayerMinimized;
  Duration get totalDuration => _totalDuration;
  Duration get currentPosition => _currentPosition;
  bool get isPlaying => _isPlaying;
  List<Song> get recentlyPlayed => _recentlyPlayed;

  SongProvider(this._audioHandler) {
    _listenToPlaybackState();
    _listenToCurrentSong();
    _listenToPosition();
    _loadRecentlyPlayed();
  }

  Future<void> _loadRecentlyPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    final songIds = prefs.getStringList('recentlyPlayed');
    if (songIds == null || songIds.isEmpty) return;

    try {
      // --- PERBAIKAN FINAL ---
      // Menggunakan metode .filter() yang sesuai dengan versi library Anda.
      final data = await Supabase.instance.client.from('songs').select().filter('id', 'in', songIds);
      final songMap = {for (var map in data) map['id'].toString(): Song.fromMap(map)};
      
      _recentlyPlayed = songIds.map((id) => songMap[id]).whereType<Song>().toList();
      notifyListeners();
    } catch (e) {
      print('Error loading recently played songs: $e');
    }
  }

  Future<void> _saveRecentlyPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    final songIds = _recentlyPlayed.map((song) => song.id).toList();
    await prefs.setStringList('recentlyPlayed', songIds);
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
    _audioHandler.playbackState.listen((playbackState) {
      final mediaItem = _audioHandler.mediaItem.value;
      _isPlaying = playbackState.playing;
      
      if (mediaItem?.duration != null && mediaItem!.duration! > Duration.zero) {
        _totalDuration = mediaItem.duration!;
      }
      notifyListeners();
    });
  }

  void _listenToCurrentSong() {
    _audioHandler.mediaItem.listen((mediaItem) {
      if (mediaItem == null) {
        _currentSong = null;
      } else {
        final originalId = mediaItem.extras?['originalId'];
        try {
          _currentSong = _playlist.firstWhere((s) => s.id == originalId);
          _totalDuration = mediaItem.duration ?? Duration.zero;
        } catch (e) {
          _currentSong = null;
        }
      }
      notifyListeners();
    });
  }

  void _listenToPosition() {
    _positionSubscription = AudioService.position.listen((pos) {
       _currentPosition = pos;
       notifyListeners();
    });
  }

  Future<void> playSong(List<Song> newPlaylist, int startIndex) async {
    _playlist = newPlaylist;
    _isPlayerMinimized = true;
    _currentPosition = Duration.zero;
    
    if (startIndex >= 0 && startIndex < newPlaylist.length) {
      _currentSong = newPlaylist[startIndex];
      await _addToRecentlyPlayed(_currentSong!);
    }

    notifyListeners();

    final mediaItems = _playlist.map(songToMediaItem).toList();
    await _audioHandler.updateQueue(mediaItems);
    await _audioHandler.skipToQueueItem(startIndex);
    await _audioHandler.play();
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

