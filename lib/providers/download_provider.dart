import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api_client.dart';
import '../core/api_exception.dart';
import '../models/song.dart';

class DownloadProvider with ChangeNotifier {
  final List<Song> _downloadedSongs = [];
  List<Song> get downloadedSongs => List.unmodifiable(_downloadedSongs);

  DownloadProvider() {
    loadDownloadedSongs();
  }

  Future<void> loadDownloadedSongs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('downloaded_songs') ?? [];
    _downloadedSongs.clear();
    for (final item in raw) {
      try {
        final decoded = jsonDecode(item);
        if (decoded is! Map) continue;
        final song = Song.fromMap(Map<String, dynamic>.from(decoded));
        final path = song.localPath;
        // Buang metadata kalau file-nya sudah tidak ada (mis. dibersihkan OS).
        if (path != null && await File(path).exists()) {
          _downloadedSongs.add(song);
        }
      } catch (e) {
        debugPrint('downloaded_songs parse: $e');
      }
    }
    notifyListeners();
  }

  Future<void> _saveDownloadedSongs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'downloaded_songs',
      _downloadedSongs.map((song) => jsonEncode(song.toMap())).toList(),
    );
  }

  bool isDownloaded(String songId) =>
      _downloadedSongs.any((s) => s.id == songId);

  /// URL audio sudah bertanda tangan (12 jam), jadi tidak perlu header auth.
  Future<void> downloadSong(
    Song song,
    Function(double) onProgress, {
    bool lowQuality = false,
  }) async {
    if (isDownloaded(song.id)) return;

    final url = song.streamUrl(lowQuality: lowQuality);
    if (url.trim().isEmpty) {
      throw ApiException('URL lagu tidak tersedia.');
    }

    final root = await getApplicationDocumentsDirectory();
    final audioDir = Directory('${root.path}/sonabits');
    if (!await audioDir.exists()) {
      await audioDir.create(recursive: true);
    }
    final songFilePath = '${audioDir.path}/${song.id}.mp3';
    final coverFilePath = '${audioDir.path}/${song.id}.jpg';

    try {
      await ApiClient.instance.downloadToFile(
        url,
        songFilePath,
        onProgress: (received, total) {
          if (total > 0) {
            onProgress((received / total) * 0.95);
          }
        },
      );

      String? savedCover;
      if (song.hasCover) {
        try {
          await ApiClient.instance
              .downloadToFile(song.coverArtUrl, coverFilePath);
          savedCover = coverFilePath;
        } catch (e) {
          debugPrint('cover download skipped: $e');
        }
      }

      onProgress(1.0);

      final downloaded = song.copyWith(
        localPath: songFilePath,
        localCoverPath: savedCover,
      );

      _downloadedSongs.removeWhere((s) => s.id == song.id);
      _downloadedSongs.add(downloaded);
      await _saveDownloadedSongs();
      notifyListeners();
    } catch (e) {
      for (final path in [songFilePath, coverFilePath]) {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      }
      if (e is ApiException) rethrow;
      throw ApiException('Gagal mengunduh lagu. Periksa koneksi internet.');
    }
  }

  Future<void> deleteSong(String songId) async {
    final index = _downloadedSongs.indexWhere((s) => s.id == songId);
    if (index < 0) return;
    final song = _downloadedSongs[index];

    for (final path in [song.localPath, song.localCoverPath]) {
      if (path != null && path.isNotEmpty) {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      }
    }

    _downloadedSongs.removeAt(index);
    await _saveDownloadedSongs();
    notifyListeners();
  }
}
