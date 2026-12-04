import 'package:flutter/foundation.dart';

import '../core/api_client.dart';
import '../models/playlist.dart';

/// Playlist disimpan di server aplikasi.
class PlaylistProvider with ChangeNotifier {
  List<Playlist> _playlists = [];
  List<Playlist> get playlists => List.unmodifiable(_playlists);

  String? _userId;
  bool _loaded = false;

  /// Dipanggil setiap kali user login / sesi dipulihkan.
  Future<void> attachUser(String? userId) async {
    if (_userId == userId && _loaded) return;
    _userId = userId;
    _playlists = [];
    _loaded = false;
    if (userId == null || userId.isEmpty) {
      // Jangan notify di tengah widget build (dipanggil dari ProxyProvider).
      Future.microtask(notifyListeners);
      return;
    }
    await loadUserPlaylists();
  }

  Future<void> loadUserPlaylists() async {
    if (_userId == null || _userId!.isEmpty) return;
    final res = await ApiClient.instance.get('/api/v1/playlists');
    _playlists = _parse(res['items']);
    _loaded = true;
    notifyListeners();
  }

  Future<Playlist> createPlaylist(String name) async {
    final res = await ApiClient.instance.post(
      '/api/v1/playlists',
      data: {'name': name.trim(), 'is_public': false},
    );
    final playlist =
        Playlist.fromMap(Map<String, dynamic>.from(res['playlist'] as Map));
    _playlists.insert(0, playlist);
    notifyListeners();
    return playlist;
  }

  Future<void> addSongToPlaylist(String songId, String playlistId) async {
    final res = await ApiClient.instance.post(
      '/api/v1/playlists/$playlistId/songs',
      data: {'song_id': songId},
    );
    _replace(
        Playlist.fromMap(Map<String, dynamic>.from(res['playlist'] as Map)));
  }

  Future<void> removeSongFromPlaylist(String songId, String playlistId) async {
    final res = await ApiClient.instance
        .delete('/api/v1/playlists/$playlistId/songs/$songId');
    _replace(
        Playlist.fromMap(Map<String, dynamic>.from(res['playlist'] as Map)));
  }

  Future<void> setPlaylistVisibility(String playlistId, bool isPublic) async {
    final res = await ApiClient.instance.patch(
      '/api/v1/playlists/$playlistId',
      data: {'is_public': isPublic},
    );
    _replace(
        Playlist.fromMap(Map<String, dynamic>.from(res['playlist'] as Map)));
  }

  Future<void> renamePlaylist(String playlistId, String name) async {
    final res = await ApiClient.instance.patch(
      '/api/v1/playlists/$playlistId',
      data: {'name': name.trim()},
    );
    _replace(
        Playlist.fromMap(Map<String, dynamic>.from(res['playlist'] as Map)));
  }

  Future<void> deletePlaylist(String playlistId) async {
    await ApiClient.instance.delete('/api/v1/playlists/$playlistId');
    _playlists.removeWhere((p) => p.id == playlistId);
    notifyListeners();
  }

  Future<List<Playlist>> searchPublicPlaylists(String query) async {
    if (query.trim().isEmpty) return const [];
    final res = await ApiClient.instance.get(
      '/api/v1/playlists/public',
      query: {'q': query.trim(), 'limit': 30},
    );
    return _parse(res['items']);
  }

  Future<List<Playlist>> fetchPublicPlaylists({int limit = 4}) async {
    final res = await ApiClient.instance.get(
      '/api/v1/playlists/public',
      query: {'limit': limit},
    );
    return _parse(res['items']);
  }

  void _replace(Playlist updated) {
    final index = _playlists.indexWhere((p) => p.id == updated.id);
    if (index >= 0) {
      _playlists[index] = updated;
    } else {
      _playlists.insert(0, updated);
    }
    notifyListeners();
  }

  static List<Playlist> _parse(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => Playlist.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}
