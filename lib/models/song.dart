/// Model lagu. Field-nya mengikuti data katalog aplikasi:
/// `stream_url`, `stream_url_low`, `cover_url`, `lyrics`, `credits`.
class Song {
  final String id;
  final String title;
  final String artist;
  final String? album;
  final String songUrl;
  final String? songUrlLow;
  final String coverArtUrl;
  final int durationSec;
  final bool hasLyrics;
  final String? lyrics;
  final String? localPath;
  final String? localCoverPath;
  final List<String>? credits;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    this.album,
    required this.songUrl,
    this.songUrlLow,
    required this.coverArtUrl,
    this.durationSec = 0,
    this.hasLyrics = false,
    this.lyrics,
    this.localPath,
    this.localCoverPath,
    this.credits,
  });

  bool get hasCover => coverArtUrl.trim().isNotEmpty;
  bool get isLocal => localPath != null && localPath!.isNotEmpty;

  String streamUrl({bool lowQuality = false}) {
    if (lowQuality && songUrlLow != null && songUrlLow!.isNotEmpty) {
      return songUrlLow!;
    }
    return songUrl;
  }

  factory Song.fromMap(Map<String, dynamic> map) {
    return Song(
      id: '${map['id']}',
      title: (map['title'] as String?)?.trim().isNotEmpty == true
          ? map['title'] as String
          : 'Unknown Title',
      artist: (map['artist'] as String?)?.trim().isNotEmpty == true
          ? map['artist'] as String
          : 'Unknown Artist',
      album: map['album'] as String?,
      songUrl: (map['stream_url'] ?? map['song_url'] ?? '') as String,
      songUrlLow: map['stream_url_low'] as String?,
      coverArtUrl: (map['cover_url'] ?? map['cover_art_url'] ?? '') as String,
      durationSec: (map['duration_sec'] as num?)?.toInt() ?? 0,
      hasLyrics: map['has_lyrics'] == true,
      lyrics: map['lyrics'] as String?,
      localPath: map['localPath'] as String?,
      localCoverPath: map['localCoverPath'] as String?,
      credits: map['credits'] is List
          ? (map['credits'] as List).map((e) => '$e').toList()
          : null,
    );
  }

  /// Dipakai untuk cache lagu offline (SharedPreferences).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'stream_url': songUrl,
      'stream_url_low': songUrlLow,
      'cover_url': coverArtUrl,
      'duration_sec': durationSec,
      'has_lyrics': hasLyrics,
      'lyrics': lyrics,
      'localPath': localPath,
      'localCoverPath': localCoverPath,
      'credits': credits,
    };
  }

  Song copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? songUrl,
    String? songUrlLow,
    String? coverArtUrl,
    int? durationSec,
    bool? hasLyrics,
    String? lyrics,
    String? localPath,
    String? localCoverPath,
    List<String>? credits,
  }) {
    return Song(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      songUrl: songUrl ?? this.songUrl,
      songUrlLow: songUrlLow ?? this.songUrlLow,
      coverArtUrl: coverArtUrl ?? this.coverArtUrl,
      durationSec: durationSec ?? this.durationSec,
      hasLyrics: hasLyrics ?? this.hasLyrics,
      lyrics: lyrics ?? this.lyrics,
      localPath: localPath ?? this.localPath,
      localCoverPath: localCoverPath ?? this.localCoverPath,
      credits: credits ?? this.credits,
    );
  }
}
