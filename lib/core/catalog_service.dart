import '../models/song.dart';
import 'api_client.dart';

/// Semua akses katalog lewat server aplikasi.
class CatalogService {
  const CatalogService._();

  static Future<List<Song>> listSongs({
    String? query,
    String? artist,
    String order = 'new',
    int limit = 60,
    int offset = 0,
  }) async {
    final params = <String, dynamic>{
      'order': order,
      'limit': limit,
      'offset': offset,
    };
    if (query != null && query.trim().isNotEmpty) {
      params['q'] = query.trim();
    }
    if (artist != null && artist.trim().isNotEmpty) {
      params['artist'] = artist.trim();
    }
    final res = await ApiClient.instance.get('/api/v1/songs', query: params);
    return _parseSongs(res['items']);
  }

  static Future<List<Song>> songsByIds(List<String> ids) async {
    if (ids.isEmpty) return const [];
    final res = await ApiClient.instance.get(
      '/api/v1/songs',
      query: {'ids': ids.take(50).join(','), 'limit': ids.length},
    );
    final songs = _parseSongs(res['items']);
    final byId = {for (final song in songs) song.id: song};
    return ids.map((id) => byId[id]).whereType<Song>().toList();
  }

  static Future<Song> songDetail(String id) async {
    final res = await ApiClient.instance.get('/api/v1/songs/$id');
    final raw = res['song'];
    if (raw is! Map) {
      throw StateError('Lagu tidak ditemukan');
    }
    return Song.fromMap(Map<String, dynamic>.from(raw));
  }

  static Future<List<Song>> artistSongs(String artist) async {
    final res = await ApiClient.instance
        .get('/api/v1/artists/${Uri.encodeComponent(artist)}');
    return _parseSongs(res['items']);
  }

  static List<Song> _parseSongs(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => Song.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}
