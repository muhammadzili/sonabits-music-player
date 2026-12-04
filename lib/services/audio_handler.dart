import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/song.dart';

class MyAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final _player = AudioPlayer();
  final _playlist = ConcatenatingAudioSource(children: []);

  MyAudioHandler() {
    _player.playbackEventStream.map(_transformEvent).pipe(playbackState);

    _player.durationStream.listen((duration) {
      if (duration != null) {
        _updateMediaItemDuration(duration);
      }
    });

    _loadEmptyPlaylist();
    _loadPlayerSettings();
  }

  Future<void> _loadPlayerSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final shuffleEnabled = prefs.getBool('shuffleMode') ?? false;
    final repeat = prefs.getString('repeatMode') ?? 'none';

    await _player.setShuffleModeEnabled(shuffleEnabled);
    await _player.setLoopMode(_loopModeFor(repeat));
  }

  static LoopMode _loopModeFor(String value) {
    switch (value) {
      case 'one':
        return LoopMode.one;
      case 'all':
        return LoopMode.all;
      default:
        return LoopMode.off;
    }
  }

  static String _repeatValueFor(AudioServiceRepeatMode mode) {
    switch (mode) {
      case AudioServiceRepeatMode.one:
        return 'one';
      case AudioServiceRepeatMode.all:
      case AudioServiceRepeatMode.group:
        return 'all';
      case AudioServiceRepeatMode.none:
        return 'none';
    }
  }

  void _updateMediaItemDuration(Duration duration) {
    final index = _player.currentIndex;
    final items = queue.value;
    if (index == null || index < 0 || index >= items.length) return;
    if (items[index].duration == duration) return;

    // Jangan mutasi list queue secara langsung: queue.value bisa unmodifiable.
    final updated = List<MediaItem>.from(items);
    updated[index] = updated[index].copyWith(duration: duration);
    queue.add(updated);
    mediaItem.add(updated[index]);
  }

  Future<void> _loadEmptyPlaylist() async {
    try {
      await _player.setAudioSource(_playlist);
    } catch (e) {
      debugPrint('setAudioSource: $e');
    }
  }

  @override
  Future<void> updateQueue(List<MediaItem> newQueue) async {
    await _playlist.clear();
    await _playlist.addAll(newQueue.map(_createAudioSource).toList());
    queue.add(newQueue);
  }

  AudioSource _createAudioSource(MediaItem mediaItem) {
    final uri = mediaItem.extras?['isLocal'] == true
        ? Uri.file(mediaItem.id)
        : Uri.parse(mediaItem.id);
    return AudioSource.uri(uri, tag: mediaItem);
  }

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> skipToNext() => _player.seekToNext();

  @override
  Future<void> skipToPrevious() => _player.seekToPrevious();

  @override
  Future<void> stop() async {
    // JANGAN dispose player di sini. Dulu ini bikin playback mati permanen:
    // setelah stop(), playSong() berikutnya tidak pernah bisa jalan.
    await _player.stop();
  }

  @override
  Future<void> skipToQueueItem(int index) async {
    await _player.seek(Duration.zero, index: index);
    await play();
  }

  @override
  Future<void> setShuffleMode(AudioServiceShuffleMode shuffleMode) async {
    final enabled = shuffleMode == AudioServiceShuffleMode.all;
    await _player.setShuffleModeEnabled(enabled);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('shuffleMode', enabled);
  }

  @override
  Future<void> setRepeatMode(AudioServiceRepeatMode repeatMode) async {
    await _player.setLoopMode(switch (repeatMode) {
      AudioServiceRepeatMode.one => LoopMode.one,
      AudioServiceRepeatMode.all ||
      AudioServiceRepeatMode.group =>
        LoopMode.all,
      AudioServiceRepeatMode.none => LoopMode.off,
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('repeatMode', _repeatValueFor(repeatMode));
  }

  PlaybackState _transformEvent(PlaybackEvent event) {
    return PlaybackState(
      controls: [
        MediaControl.skipToPrevious,
        if (_player.playing) MediaControl.pause else MediaControl.play,
        MediaControl.stop,
        MediaControl.skipToNext,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
      },
      androidCompactActionIndices: const [0, 1, 3],
      processingState: const {
        ProcessingState.idle: AudioProcessingState.idle,
        ProcessingState.loading: AudioProcessingState.loading,
        ProcessingState.buffering: AudioProcessingState.buffering,
        ProcessingState.ready: AudioProcessingState.ready,
        ProcessingState.completed: AudioProcessingState.completed,
      }[_player.processingState]!,
      playing: _player.playing,
      updatePosition: _player.position,
      bufferedPosition: _player.bufferedPosition,
      speed: _player.speed,
      queueIndex: event.currentIndex,
      shuffleMode: _player.shuffleModeEnabled
          ? AudioServiceShuffleMode.all
          : AudioServiceShuffleMode.none,
      repeatMode: const {
        LoopMode.off: AudioServiceRepeatMode.none,
        LoopMode.one: AudioServiceRepeatMode.one,
        LoopMode.all: AudioServiceRepeatMode.all,
      }[_player.loopMode]!,
    );
  }
}

MediaItem songToMediaItem(Song song, {bool lowQuality = false}) {
  final localPath = song.localPath;
  final cover = song.localCoverPath;

  Uri? artUri;
  if (cover != null && cover.isNotEmpty) {
    artUri = Uri.file(cover);
  } else if (song.hasCover) {
    artUri = Uri.tryParse(song.coverArtUrl);
  }

  return MediaItem(
    id: localPath ?? song.streamUrl(lowQuality: lowQuality),
    album: song.album ?? song.artist,
    title: song.title,
    artist: song.artist,
    duration: song.durationSec > 0 ? Duration(seconds: song.durationSec) : null,
    artUri: artUri,
    extras: {
      'isLocal': localPath != null,
      'originalId': song.id,
    },
  );
}
